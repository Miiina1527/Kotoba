import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import '../domain/segment_status.dart';
import '../domain/xliff_problem.dart';
import '../domain/xliff_tagged_document.dart';

class TaggedXliffRepository {
  TaggedXliffRepository(this.db);

  final KotobaDatabase db;
  static const maxBytes = 8 * 1024 * 1024;
  static const maxSegments = 5000;
  static const _uuid = Uuid();

  Future<int> importDocument(String documentId, String xml) async {
    if (utf8.encode(xml).length > maxBytes) {
      throw const XliffFormatException(
        XliffProblemKind.sizeLimit,
        'El XLIFF supera 8 MB.',
      );
    }
    final parsed = XliffTaggedDocument.parse(xml);
    if (parsed.segments.length > maxSegments) {
      throw const XliffFormatException(
        XliffProblemKind.segmentLimit,
        'El XLIFF supera 5000 segmentos.',
      );
    }
    final editable = [
      for (var index = 0; index < parsed.segments.length; index++)
        if (parsed.segments[index].translatable &&
            parsed.segments[index].source.trim().isNotEmpty)
          (index, parsed.segments[index]),
    ];
    if (editable.isEmpty) {
      throw const XliffFormatException(
        XliffProblemKind.noEditableSegments,
        'No hay segmentos traducibles con texto.',
      );
    }
    return db.transaction(() async {
      final document = await (db.select(
        db.documents,
      )..where((row) => row.id.equals(documentId))).getSingle();
      final project = await (db.select(
        db.projects,
      )..where((row) => row.id.equals(document.projectId))).getSingle();
      bool matches(String? actual, String expected) =>
          actual != null &&
          actual.replaceAll('_', '-').toLowerCase() ==
              expected.replaceAll('_', '-').toLowerCase();
      if (!matches(parsed.sourceLanguage, project.sourceLanguage) ||
          !matches(parsed.targetLanguage, project.targetLanguage)) {
        throw const XliffFormatException(
          XliffProblemKind.projectLanguages,
          'Los idiomas srcLang y trgLang del XLIFF deben coincidir con el proyecto.',
        );
      }
      final existing = await (db.select(
        db.segments,
      )..where((row) => row.documentId.equals(documentId))).get();
      if (existing.isNotEmpty || document.taggedXliff != null) {
        throw XliffStateError(
          XliffProblemKind.documentNotEmpty,
          'Importa el XLIFF en un documento vacío.',
        );
      }
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      await db.batch((batch) {
        batch.insertAll(db.segments, [
          for (var position = 0; position < editable.length; position++)
            SegmentsCompanion.insert(
              id: _uuid.v4(),
              documentId: documentId,
              position: position,
              sourceText: editable[position].$2.source,
              draftText: Value(editable[position].$2.target),
              status: Value(
                editable[position].$2.target.trim().isEmpty
                    ? SegmentStatus.pending.value
                    : SegmentStatus.inProgress.value,
              ),
              metadata: Value(
                jsonEncode({'xliffSegment': editable[position].$1}),
              ),
              provenance: const Value('tagged-xliff'),
              createdAt: now,
              updatedAt: now,
            ),
        ]);
      });
      await (db.update(
        db.documents,
      )..where((row) => row.id.equals(documentId))).write(
        DocumentsCompanion(taggedXliff: Value(xml), updatedAt: Value(now)),
      );
      await (db.update(db.projects)
            ..where((row) => row.id.equals(document.projectId)))
          .write(ProjectsCompanion(updatedAt: Value(now)));
      return editable.length;
    });
  }

  static int segmentIndex(Segment segment) {
    final metadata = jsonDecode(segment.metadata);
    if (metadata is! Map || metadata['xliffSegment'] is! int) {
      throw XliffStateError(
        XliffProblemKind.missingLink,
        'Falta el vínculo del segmento con el XLIFF original.',
      );
    }
    return metadata['xliffSegment'] as int;
  }

  static XliffTaggedSegment linkedSegment(
    XliffTaggedDocument document,
    Segment segment,
  ) {
    final index = segmentIndex(segment);
    if (index < 0 || index >= document.segments.length) {
      throw XliffStateError(
        XliffProblemKind.invalidLink,
        'El vínculo del segmento XLIFF no es válido.',
      );
    }
    final source = document.segments[index];
    if (!source.translatable || source.source != segment.sourceText) {
      throw XliffStateError(
        XliffProblemKind.changedSegment,
        'El segmento ya no coincide con su XLIFF original.',
      );
    }
    return source;
  }

  Future<String> exportDocument(
    String documentId, {
    Map<String, String> drafts = const {},
  }) async {
    return db.transaction(() async {
      final document = await (db.select(
        db.documents,
      )..where((row) => row.id.equals(documentId))).getSingle();
      final xml = document.taggedXliff;
      if (xml == null) {
        throw XliffStateError(
          XliffProblemKind.missingOriginal,
          'Este documento no contiene un XLIFF original.',
        );
      }
      final parsed = XliffTaggedDocument.parse(xml);
      final segments = await (db.select(
        db.segments,
      )..where((row) => row.documentId.equals(documentId))).get();
      final expected = <int>{
        for (var i = 0; i < parsed.segments.length; i++)
          if (parsed.segments[i].translatable &&
              parsed.segments[i].source.trim().isNotEmpty)
            i,
      };
      final found = <int>{};
      final translations = <int, String>{};
      for (final segment in segments) {
        final index = segmentIndex(segment);
        final original = linkedSegment(parsed, segment);
        if (!segment.isActive ||
            !found.add(index) ||
            !expected.contains(index)) {
          throw XliffStateError(
            XliffProblemKind.segmentMismatch,
            'Los segmentos no corresponden al XLIFF original.',
          );
        }
        final draft = drafts[segment.id] ?? segment.draftText;
        if (draft.isNotEmpty || draft != original.target) {
          try {
            original.validate(draft);
          } on XliffValidationException catch (error) {
            throw error.forSegment(segment.position + 1);
          } on FormatException catch (error) {
            throw XliffSegmentFormatException(segment.position + 1, error);
          }
        }
        if (draft != original.target) {
          translations[index] = draft;
        }
      }
      if (found.length != expected.length) {
        throw XliffStateError(
          XliffProblemKind.missingSegments,
          'Faltan segmentos del XLIFF; no se puede exportar.',
        );
      }
      return parsed.export(translations);
    });
  }
}
