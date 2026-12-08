import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import '../../resources/data/translation_memory_repository.dart';
import '../domain/segment_import_model.dart';
import '../domain/segment_status.dart';
import '../domain/segment_problem.dart';
import '../domain/xliff_tagged_document.dart';
import 'tagged_xliff_repository.dart';

class SegmentImportRow {
  const SegmentImportRow({
    required this.source,
    this.translation = '',
    this.metadata = const {},
    this.proposals = const [],
    this.notes = const [],
    this.character,
    this.boundingBox,
    this.visibleBoundingBoxRegion = false,
    this.importedColumns = const [],
  });

  final String source;
  final String translation;
  final Map<String, Object?> metadata;
  final List<({String text, String? author})> proposals;
  final List<String> notes;
  final String? character;
  final ({double x, double y, double width, double height})? boundingBox;
  final bool visibleBoundingBoxRegion;
  final List<String> importedColumns;
}

class SegmentRepository {
  SegmentRepository(this.db);

  final KotobaDatabase db;
  static const _uuid = Uuid();

  Stream<List<Segment>> watchByDocument(
    String documentId, {
    bool includeInactive = false,
  }) {
    final query = db.select(db.segments)
      ..where(
        (t) =>
            t.documentId.equals(documentId) &
            (includeInactive ? const Constant(true) : t.isActive.equals(true)),
      )
      ..orderBy([(t) => OrderingTerm.asc(t.position)]);
    return query.watch();
  }

  Future<void> addSegments(String documentId, List<String> originals) async {
    await importSegments(
      documentId,
      originals.map((source) => SegmentImportRow(source: source)).toList(),
      provenance: 'paste',
    );
  }

  Future<String> importSegments(
    String documentId,
    List<SegmentImportRow> rows, {
    required String provenance,
    SegmentImportTemplate? template,
  }) => importSegmentsStream(
    documentId,
    Stream<SegmentImportRow>.fromIterable(rows),
    provenance: provenance,
    template: template,
  );

  Future<String> importSegmentsStream(
    String documentId,
    Stream<SegmentImportRow> rows, {
    required String provenance,
    SegmentImportTemplate? template,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final operationId = _uuid.v4();
    await db.transaction(() async {
      final doc = await (db.select(
        db.documents,
      )..where((t) => t.id.equals(documentId))).getSingle();
      if (doc.taggedXliff != null) {
        throw SegmentStateError(
          SegmentProblemKind.taggedAdd,
          'No se pueden agregar segmentos a un XLIFF protegido.',
        );
      }
      final project = await (db.select(
        db.projects,
      )..where((t) => t.id.equals(doc.projectId))).getSingle();
      final start = await _nextPosition(documentId);
      final visualAssets =
          await (db.select(db.mediaAssets)
                ..where((asset) => asset.documentId.equals(documentId))
                ..orderBy([(asset) => OrderingTerm.asc(asset.pageIndex)]))
              .get();
      String? defaultCollectionId;
      final characterCache = <String, String>{};
      final createdIds = <String>[];
      final createdDrafts = <String, String>{};
      final regionPosition = <String, int>{};
      final pending = <({SegmentImportRow row, String id, int index})>[];
      var importedCount = 0;

      Future<void> flushPending() async {
        if (pending.isEmpty) return;
        final records = <SegmentsCompanion>[];
        for (final item in pending) {
          final row = item.row;
          final metadata = <String, Object?>{...row.metadata};
          metadata['importedColumns'] = row.importedColumns;
          final characterName = _nonEmptyOrNull(row.character);
          if (characterName != null) metadata['character'] = characterName;
          if (row.boundingBox != null) {
            metadata['ocr'] = {
              'x': row.boundingBox!.x,
              'y': row.boundingBox!.y,
              'width': row.boundingBox!.width,
              'height': row.boundingBox!.height,
            };
          }
          records.add(
            SegmentsCompanion.insert(
              id: item.id,
              documentId: documentId,
              position: start + item.index,
              sourceText: row.source,
              draftText: Value(row.translation),
              status: Value(
                row.translation.trim().isEmpty
                    ? SegmentStatus.pending.value
                    : SegmentStatus.inProgress.value,
              ),
              metadata: Value(jsonEncode(metadata)),
              provenance: Value(provenance),
              createdAt: now,
              updatedAt: now,
            ),
          );
        }
        await db.batch((batch) => batch.insertAll(db.segments, records));

        for (final item in pending) {
          final row = item.row;
          for (final proposal in row.proposals) {
            final text = proposal.text.trim();
            if (text.isEmpty) continue;
            await db
                .into(db.segmentProposals)
                .insert(
                  SegmentProposalsCompanion.insert(
                    id: _uuid.v4(),
                    segmentId: item.id,
                    proposalText: text,
                    author: Value(_nonEmptyOrNull(proposal.author)),
                    createdAt: now,
                  ),
                );
          }
          for (final note in row.notes) {
            if (note.trim().isEmpty) continue;
            await db
                .into(db.projectNotes)
                .insert(
                  ProjectNotesCompanion.insert(
                    id: _uuid.v4(),
                    projectId: project.id,
                    targetType: 'segment',
                    targetId: item.id,
                    body: note.trim(),
                    createdAt: now,
                    updatedAt: now,
                  ),
                );
          }
          final characterName = _nonEmptyOrNull(row.character);
          if (characterName != null) {
            final collectionId = defaultCollectionId ??=
                await _projectCharacterCollection(
                  project.id,
                  project.name,
                  project.sourceLanguage,
                  project.targetLanguage,
                  createIfMissing: true,
                );
            if (collectionId == null) {
              throw SegmentStateError(
                SegmentProblemKind.collectionCreation,
                'No se pudo crear la coleccion de personajes.',
              );
            }
            final normalizedName = characterName.toLowerCase();
            final resolvedId =
                characterCache[normalizedName] ??
                await _findOrCreateCharacter(collectionId, characterName, now);
            characterCache[normalizedName] = resolvedId;
            await db
                .into(db.segmentCharacters)
                .insert(
                  SegmentCharactersCompanion.insert(
                    segmentId: item.id,
                    characterId: resolvedId,
                  ),
                );
          }
          if (row.boundingBox != null) {
            final asset = await _assetForImportedPage(
              visualAssets,
              row.metadata['page'],
            );
            if (asset == null) {
              throw SegmentStateError(
                SegmentProblemKind.missingVisualPage,
                'No se encontró una página visual para las coordenadas del segmento ${item.index + 1}.',
                value: item.index + 1,
              );
            }
            final box = _normalizeBoundingBox(row.boundingBox!, asset);
            final position = regionPosition.putIfAbsent(asset.id, () => 0);
            regionPosition[asset.id] = position + 1;
            final regionId = _uuid.v4();
            await db
                .into(db.visualRegions)
                .insert(
                  VisualRegionsCompanion.insert(
                    id: regionId,
                    assetId: asset.id,
                    name: Value(
                      '${row.visibleBoundingBoxRegion ? 'PDF' : 'OCR'} ${item.index + 1}',
                    ),
                    left: box.x,
                    top: box.y,
                    width: box.width,
                    height: box.height,
                    position: position,
                    createdAt: now,
                  ),
                );
            await db
                .into(db.segmentVisualLinks)
                .insert(
                  SegmentVisualLinksCompanion.insert(
                    segmentId: item.id,
                    regionId: regionId,
                    position: 0,
                  ),
                );
          }
        }
        pending.clear();
      }

      await for (final row in rows) {
        if (row.source.trim().isEmpty) continue;
        if (importedCount >= 25000) {
          throw SegmentArgumentError(
            SegmentProblemKind.importLimit,
            'Importa un maximo de 25000 segmentos por operacion.',
          );
        }
        final id = _uuid.v4();
        pending.add((row: row, id: id, index: importedCount));
        createdIds.add(id);
        createdDrafts[id] = row.translation;
        importedCount++;
        if (pending.length >= 250) await flushPending();
      }
      await flushPending();
      if (importedCount == 0) {
        throw SegmentArgumentError(
          SegmentProblemKind.noSourceRows,
          'Agrega al menos una fila con texto original.',
        );
      }
      if (template != null) {
        await (db.update(
          db.documents,
        )..where((document) => document.id.equals(documentId))).write(
          DocumentsCompanion(importTemplate: Value(template.encode())),
        );
      }
      await _insertOperation(
        id: operationId,
        documentId: documentId,
        kind: 'import',
        beforeState: {
          'positions': <String, int>{},
          'createdDrafts': createdDrafts,
        },
        createdSegmentIds: createdIds,
        createdAt: now,
      );
      await _touchProject(doc.projectId, now);
    });
    return operationId;
  }

  Future<String?> _projectCharacterCollection(
    String projectId,
    String projectName,
    String sourceLanguage,
    String targetLanguage, {
    required bool createIfMissing,
  }) async {
    final link =
        await (db.select(db.projectNarrativeCollections).join([
              innerJoin(
                db.narrativeCollections,
                db.narrativeCollections.id.equalsExp(
                  db.projectNarrativeCollections.collectionId,
                ),
              ),
            ])..where(
              db.projectNarrativeCollections.projectId.equals(projectId),
            ))
            .getSingleOrNull();
    if (link != null) {
      return link.readTable(db.narrativeCollections).id;
    }
    if (!createIfMissing) return null;
    final collectionId = _uuid.v4();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db
        .into(db.narrativeCollections)
        .insert(
          NarrativeCollectionsCompanion.insert(
            id: collectionId,
            name: '$projectName · Personajes',
            sourceLanguage: sourceLanguage,
            targetLanguage: targetLanguage,
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db
        .into(db.projectNarrativeCollections)
        .insert(
          ProjectNarrativeCollectionsCompanion.insert(
            projectId: projectId,
            collectionId: collectionId,
            priority: 0,
          ),
        );
    return collectionId;
  }

  Future<String> _findOrCreateCharacter(
    String collectionId,
    String name,
    int now,
  ) async {
    final existing = await (db.select(
      db.characters,
    )..where((character) => character.collectionId.equals(collectionId))).get();
    final match = existing
        .where(
          (character) => character.name.toLowerCase() == name.toLowerCase(),
        )
        .firstOrNull;
    if (match != null) return match.id;
    final id = _uuid.v4();
    await db
        .into(db.characters)
        .insert(
          CharactersCompanion.insert(
            id: id,
            collectionId: collectionId,
            name: name,
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<MediaAsset?> _assetForImportedPage(
    List<MediaAsset> assets,
    Object? pageValue,
  ) async {
    if (assets.isEmpty) return null;
    final pageText = pageValue?.toString().trim() ?? '';
    if (pageText.isEmpty && assets.length == 1) return assets.single;
    final pageNumber = int.tryParse(pageText.replaceFirst(RegExp(r'^\D+'), ''));
    if (pageNumber != null && pageNumber > 0) {
      return assets
          .where((asset) => asset.pageIndex == pageNumber - 1)
          .firstOrNull;
    }
    return assets
        .where(
          (asset) => asset.originalName.toLowerCase() == pageText.toLowerCase(),
        )
        .firstOrNull;
  }

  ({double x, double y, double width, double height}) _normalizeBoundingBox(
    ({double x, double y, double width, double height}) box,
    MediaAsset asset,
  ) {
    if (box.x < 0 ||
        box.y < 0 ||
        box.width <= 0 ||
        box.height <= 0 ||
        asset.width <= 0 ||
        asset.height <= 0) {
      throw SegmentArgumentError(
        SegmentProblemKind.ocrCoordinates,
        'Las coordenadas OCR deben tener valores positivos.',
      );
    }
    final normalized =
        box.x <= 1 && box.y <= 1 && box.width <= 1 && box.height <= 1;
    final x = normalized ? box.x : box.x / asset.width;
    final y = normalized ? box.y : box.y / asset.height;
    final width = normalized ? box.width : box.width / asset.width;
    final height = normalized ? box.height : box.height / asset.height;
    if (x + width > 1 || y + height > 1) {
      throw SegmentArgumentError(
        SegmentProblemKind.ocrOutsidePage,
        'Las coordenadas OCR exceden los límites de la página visual.',
      );
    }
    return (x: x, y: y, width: width, height: height);
  }

  Future<void> splitSegment(String segmentId, List<String> parts) async {
    final cleaned = parts.where((part) => part.trim().isNotEmpty).toList();
    if (cleaned.length < 2) {
      throw SegmentArgumentError(
        SegmentProblemKind.splitParts,
        'La division necesita al menos dos partes.',
      );
    }
    await db.transaction(() async {
      final parent =
          await (db.select(
                db.segments,
              )..where((s) => s.id.equals(segmentId) & s.isActive.equals(true)))
              .getSingle();
      await _ensureNotTaggedXliff(parent.documentId);
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      final operationId = _uuid.v4();
      final beforePositions = await _activePositions(parent.documentId);
      final startPosition = parent.position;
      final createdIds = <String>[];
      final createdDrafts = <String, String>{};
      await (db.update(db.segments)..where((s) => s.id.equals(segmentId)))
          .write(const SegmentsCompanion(isActive: Value(false)));
      for (var index = 0; index < cleaned.length; index++) {
        final id = _uuid.v4();
        createdIds.add(id);
        createdDrafts[id] = '';
        await db
            .into(db.segments)
            .insert(
              SegmentsCompanion.insert(
                id: id,
                documentId: parent.documentId,
                position: startPosition + index,
                sourceText: cleaned[index],
                provenance: Value('split:$segmentId'),
                metadata: Value(parent.metadata),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
      final previousOrder = beforePositions.keys.toList();
      final parentIndex = previousOrder.indexOf(parent.id);
      final nextOrder = [
        ...previousOrder.take(parentIndex),
        ...createdIds,
        ...previousOrder.skip(parentIndex + 1),
      ];
      await _writeActiveOrder(nextOrder);
      await _insertOperation(
        id: operationId,
        documentId: parent.documentId,
        kind: 'split',
        beforeState: {
          'positions': beforePositions,
          'createdDrafts': createdDrafts,
        },
        createdSegmentIds: createdIds,
        createdAt: now,
      );
      await _touchProjectForDocument(parent.documentId, now);
    });
  }

  Future<void> mergeSegments(List<String> segmentIds) async {
    if (segmentIds.length < 2) {
      throw SegmentArgumentError(
        SegmentProblemKind.mergeCount,
        'Selecciona al menos dos segmentos.',
      );
    }
    await db.transaction(() async {
      final parents = <Segment>[];
      for (final id in segmentIds.toSet()) {
        final parent =
            await (db.select(db.segments)
                  ..where((s) => s.id.equals(id) & s.isActive.equals(true)))
                .getSingleOrNull();
        if (parent == null) {
          throw SegmentStateError(
            SegmentProblemKind.segmentUnavailable,
            'Uno de los segmentos ya no esta disponible.',
          );
        }
        parents.add(parent);
      }
      if (parents.length < 2 ||
          parents.map((segment) => segment.documentId).toSet().length != 1) {
        throw SegmentArgumentError(
          SegmentProblemKind.differentDocuments,
          'Selecciona segmentos del mismo documento.',
        );
      }
      parents.sort((a, b) => a.position.compareTo(b.position));

      final documentId = parents.first.documentId;
      await _ensureNotTaggedXliff(documentId);
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      final beforePositions = await _activePositions(documentId);
      final mergedId = _uuid.v4();
      final parentIds = parents.map((segment) => segment.id).toList();
      final mergedDraft = parents
          .map((segment) => segment.draftText)
          .join('\n');
      for (final parent in parents) {
        await (db.update(db.segments)..where((s) => s.id.equals(parent.id)))
            .write(const SegmentsCompanion(isActive: Value(false)));
      }
      await db
          .into(db.segments)
          .insert(
            SegmentsCompanion.insert(
              id: mergedId,
              documentId: documentId,
              position: parents.first.position,
              sourceText: parents
                  .map((segment) => segment.sourceText)
                  .join('\n'),
              draftText: Value(mergedDraft),
              status: Value(
                mergedDraft.trim().isEmpty
                    ? SegmentStatus.pending.value
                    : SegmentStatus.inProgress.value,
              ),
              provenance: Value('merge:${parentIds.join(',')}'),
              metadata: Value(jsonEncode(_mergedMetadata(parents))),
              createdAt: now,
              updatedAt: now,
            ),
          );
      final previousOrder = beforePositions.keys.toList();
      final mergedOrder = previousOrder
          .where((id) => !parentIds.contains(id))
          .toList();
      mergedOrder.insert(previousOrder.indexOf(parentIds.first), mergedId);
      await _writeActiveOrder(mergedOrder);
      await _insertOperation(
        id: _uuid.v4(),
        documentId: documentId,
        kind: 'merge',
        beforeState: {
          'positions': beforePositions,
          'createdDrafts': {mergedId: mergedDraft},
        },
        createdSegmentIds: [mergedId],
        createdAt: now,
      );
      await _touchProjectForDocument(documentId, now);
    });
  }

  Future<void> setSegmentActive(String segmentId, bool isActive) async {
    await db.transaction(() async {
      final segment = await (db.select(
        db.segments,
      )..where((item) => item.id.equals(segmentId))).getSingleOrNull();
      if (segment == null) {
        throw SegmentStateError(
          SegmentProblemKind.segmentMissing,
          'El segmento ya no existe.',
        );
      }
      await _ensureNotTaggedXliff(segment.documentId);
      if (segment.isActive == isActive) return;

      if (isActive) {
        final positionOccupied =
            await (db.select(db.segments)..where(
                  (item) =>
                      item.documentId.equals(segment.documentId) &
                      item.isActive.equals(true) &
                      item.position.equals(segment.position),
                ))
                .getSingleOrNull() !=
            null;
        if (positionOccupied) {
          final following =
              await (db.select(db.segments)
                    ..where(
                      (item) =>
                          item.documentId.equals(segment.documentId) &
                          item.isActive.equals(true) &
                          item.position.isBiggerOrEqualValue(segment.position),
                    )
                    ..orderBy([(item) => OrderingTerm.desc(item.position)]))
                  .get();
          for (final item in following) {
            await (db.update(db.segments)
                  ..where((row) => row.id.equals(item.id)))
                .write(SegmentsCompanion(position: Value(item.position + 1)));
          }
        }
      }
      await (db.update(db.segments)..where((item) => item.id.equals(segmentId)))
          .write(SegmentsCompanion(isActive: Value(isActive)));
      await _touchProjectForDocument(
        segment.documentId,
        DateTime.now().toUtc().millisecondsSinceEpoch,
      );
    });
  }

  Future<void> deleteSegmentPermanently(String segmentId) async {
    await db.transaction(() async {
      final segment = await (db.select(
        db.segments,
      )..where((item) => item.id.equals(segmentId))).getSingleOrNull();
      if (segment == null) {
        throw SegmentStateError(
          SegmentProblemKind.segmentMissing,
          'El segmento ya no existe.',
        );
      }
      await _ensureNotTaggedXliff(segment.documentId);

      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      await (db.update(db.segmentOperations)..where(
            (operation) =>
                operation.documentId.equals(segment.documentId) &
                operation.undoneAt.isNull(),
          ))
          .write(SegmentOperationsCompanion(undoneAt: Value(now)));
      await (db.delete(db.projectNotes)..where(
            (note) =>
                note.targetType.equals('segment') &
                note.targetId.equals(segmentId),
          ))
          .go();
      await (db.delete(
        db.segments,
      )..where((item) => item.id.equals(segmentId))).go();
      await _touchProjectForDocument(segment.documentId, now);
    });
  }

  Future<String> undoLastOperation(String documentId) async {
    return db.transaction(() async {
      await _ensureNotTaggedXliff(documentId);
      final operation =
          await (db.select(db.segmentOperations)
                ..where(
                  (op) =>
                      op.documentId.equals(documentId) & op.undoneAt.isNull(),
                )
                ..orderBy([(op) => OrderingTerm.desc(op.createdAt)])
                ..limit(1))
              .getSingleOrNull();
      if (operation == null) {
        throw SegmentStateError(
          SegmentProblemKind.nothingToUndo,
          'No hay una importacion o edicion que se pueda revertir.',
        );
      }

      final state = jsonDecode(operation.beforeState) as Map<String, dynamic>;
      final expectedDrafts = (state['createdDrafts'] as Map<String, dynamic>)
          .cast<String, String>();
      final createdIds =
          (jsonDecode(operation.createdSegmentIds) as List<dynamic>)
              .cast<String>();
      for (final id in createdIds) {
        final segment = await (db.select(
          db.segments,
        )..where((s) => s.id.equals(id))).getSingleOrNull();
        if (segment == null) continue;
        final versions = await (db.select(
          db.translationVersions,
        )..where((version) => version.segmentId.equals(id))).get();
        if (versions.isNotEmpty || segment.draftText != expectedDrafts[id]) {
          throw SegmentStateError(
            SegmentProblemKind.undoChanged,
            'No se puede revertir: uno de los segmentos ya tiene cambios. '
            'El historial se conserva para evitar perder trabajo.',
          );
        }
        await (db.update(db.segments)..where((s) => s.id.equals(id))).write(
          const SegmentsCompanion(isActive: Value(false)),
        );
      }

      final positions = (state['positions'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, value as int),
      );
      for (final entry in positions.entries) {
        await (db.update(
          db.segments,
        )..where((s) => s.id.equals(entry.key))).write(
          SegmentsCompanion(
            isActive: const Value(true),
            position: Value(entry.value),
          ),
        );
      }
      final active =
          await (db.select(db.segments)
                ..where(
                  (s) =>
                      s.documentId.equals(documentId) & s.isActive.equals(true),
                )
                ..orderBy([(s) => OrderingTerm.asc(s.position)]))
              .get();
      final restoredOrder = positions.keys.toList()
        ..sort((a, b) => positions[a]!.compareTo(positions[b]!));
      restoredOrder.addAll(
        active
            .map((segment) => segment.id)
            .where((id) => !positions.containsKey(id)),
      );
      await _writeActiveOrder(restoredOrder);
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      await (db.update(db.segmentOperations)
            ..where((op) => op.id.equals(operation.id)))
          .write(SegmentOperationsCompanion(undoneAt: Value(now)));
      await _touchProjectForDocument(documentId, now);
      return operation.kind;
    });
  }

  /// Solo escribe el borrador. No crea confirmaciones ni revisiones.
  Future<void> updateDraft(String segmentId, String nextText) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      final current =
          await (db.select(
                db.segments,
              )..where((s) => s.id.equals(segmentId) & s.isActive.equals(true)))
              .getSingleOrNull();
      if (current == null || current.draftText == nextText) return;
      final nextStatus = statusAfterEdit(
        newDraft: nextText,
        hasConfirmation: current.confirmedVersionId != null,
      );
      await (db.update(
        db.segments,
      )..where((s) => s.id.equals(segmentId))).write(
        SegmentsCompanion(
          draftText: Value(nextText),
          status: Value(nextStatus),
          updatedAt: Value(now),
        ),
      );
      await _touchProjectForDocument(current.documentId, now);
    });
  }

  /// Una confirmacion es atomica: version + estado del segmento.
  Future<void> confirm(String segmentId) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      final segment =
          await (db.select(
                db.segments,
              )..where((s) => s.id.equals(segmentId) & s.isActive.equals(true)))
              .getSingle();
      if (segment.draftText.trim().isEmpty) {
        throw SegmentStateError(
          SegmentProblemKind.emptyTranslation,
          'No se puede confirmar una traduccion vacia.',
        );
      }
      final document = await (db.select(
        db.documents,
      )..where((item) => item.id.equals(segment.documentId))).getSingle();
      if (document.taggedXliff case final xml?) {
        final tagged = XliffTaggedDocument.parse(xml);
        TaggedXliffRepository.linkedSegment(
          tagged,
          segment,
        ).validate(segment.draftText);
      }
      if (segment.status == SegmentStatus.translated.value ||
          segment.status == SegmentStatus.reviewed.value) {
        return;
      }
      final last =
          await (db.select(db.translationVersions)
                ..where((v) => v.segmentId.equals(segmentId))
                ..orderBy([(v) => OrderingTerm.desc(v.versionNumber)])
                ..limit(1))
              .getSingleOrNull();
      final versionId = _uuid.v4();
      await db
          .into(db.translationVersions)
          .insert(
            TranslationVersionsCompanion.insert(
              id: versionId,
              segmentId: segmentId,
              versionNumber: (last?.versionNumber ?? 0) + 1,
              targetText: segment.draftText,
              confirmedAt: now,
            ),
          );
      await (db.update(
        db.segments,
      )..where((s) => s.id.equals(segmentId))).write(
        SegmentsCompanion(
          status: Value(SegmentStatus.translated.value),
          confirmedVersionId: Value(versionId),
          updatedAt: Value(now),
        ),
      );
      if (document.taggedXliff == null) {
        await TranslationMemoryRepository(db).contributeWithinConfirmation(
          projectId: document.projectId,
          segment: segment,
          targetText: segment.draftText,
          confirmedAt: now,
        );
      }
      await _touchProjectForDocument(segment.documentId, now);
    });
  }

  Future<void> _ensureNotTaggedXliff(String documentId) async {
    final document = await (db.select(
      db.documents,
    )..where((row) => row.id.equals(documentId))).getSingle();
    if (document.taggedXliff != null) {
      throw SegmentStateError(
        SegmentProblemKind.taggedOperation,
        'Esta operación no está disponible en documentos XLIFF protegidos.',
      );
    }
  }

  Future<void> review(
    String segmentId, {
    String? reviewer,
    String? note,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      final segment =
          await (db.select(
                db.segments,
              )..where((s) => s.id.equals(segmentId) & s.isActive.equals(true)))
              .getSingle();
      if (segment.status == SegmentStatus.reviewed.value) return;
      if (segment.status != SegmentStatus.translated.value ||
          segment.confirmedVersionId == null) {
        throw SegmentStateError(
          SegmentProblemKind.confirmFirst,
          'Primero debes confirmar esta traduccion.',
        );
      }
      await db
          .into(db.reviews)
          .insert(
            ReviewsCompanion.insert(
              id: _uuid.v4(),
              versionId: segment.confirmedVersionId!,
              reviewer: Value(_nonEmptyOrNull(reviewer)),
              note: Value(_nonEmptyOrNull(note)),
              reviewedAt: now,
            ),
          );
      await (db.update(
        db.segments,
      )..where((s) => s.id.equals(segmentId))).write(
        SegmentsCompanion(
          status: Value(SegmentStatus.reviewed.value),
          updatedAt: Value(now),
        ),
      );
      await _touchProjectForDocument(segment.documentId, now);
    });
  }

  Future<List<TranslationVersion>> history(String segmentId) {
    return (db.select(db.translationVersions)
          ..where((v) => v.segmentId.equals(segmentId))
          ..orderBy([(v) => OrderingTerm.desc(v.versionNumber)]))
        .get();
  }

  Future<int> _nextPosition(String documentId) async {
    final maxPosition = db.segments.position.max();
    final row =
        await (db.selectOnly(db.segments)
              ..addColumns([maxPosition])
              ..where(
                db.segments.documentId.equals(documentId) &
                    db.segments.isActive.equals(true),
              ))
            .getSingle();
    return (row.read(maxPosition) ?? -1) + 1;
  }

  Future<Map<String, int>> _activePositions(String documentId) async {
    final segments =
        await (db.select(db.segments)
              ..where(
                (s) =>
                    s.documentId.equals(documentId) & s.isActive.equals(true),
              )
              ..orderBy([(s) => OrderingTerm.asc(s.position)]))
            .get();
    return {for (final segment in segments) segment.id: segment.position};
  }

  Map<String, dynamic> _mergedMetadata(List<Segment> segments) {
    final merged = <String, dynamic>{};
    for (final segment in segments) {
      final decoded = jsonDecode(segment.metadata);
      if (decoded is! Map<String, dynamic>) {
        throw const SegmentFormatException(
          SegmentProblemKind.invalidMetadata,
          'Los metadatos de un segmento no son un objeto JSON.',
        );
      }
      for (final entry in decoded.entries) {
        if (!merged.containsKey(entry.key)) {
          merged[entry.key] = entry.value;
          continue;
        }
        final previous = merged[entry.key];
        if (entry.key == 'importedColumns' &&
            previous is List &&
            entry.value is List) {
          final incoming = entry.value as List;
          merged[entry.key] = [
            for (
              var index = 0;
              index <
                  (previous.length > incoming.length
                      ? previous.length
                      : incoming.length);
              index++
            )
              [
                if (index < previous.length) previous[index],
                if (index < incoming.length) incoming[index],
              ].where((value) => value != null).join(' | '),
          ];
          continue;
        }
        if (previous == entry.value) continue;
        final values = previous is List ? [...previous] : [previous];
        final incoming = entry.value is List
            ? entry.value as List
            : [entry.value];
        for (final value in incoming) {
          if (!values.contains(value)) values.add(value);
        }
        merged[entry.key] = values;
      }
    }
    return merged;
  }

  Future<void> _writeActiveOrder(List<String> segmentIds) async {
    for (var index = 0; index < segmentIds.length; index++) {
      await (db.update(db.segments)
            ..where((s) => s.id.equals(segmentIds[index])))
          .write(SegmentsCompanion(position: Value(index)));
    }
  }

  Future<void> _insertOperation({
    required String id,
    required String documentId,
    required String kind,
    required Map<String, dynamic> beforeState,
    required List<String> createdSegmentIds,
    required int createdAt,
  }) async {
    final lastCreatedAt = db.segmentOperations.createdAt.max();
    final previous =
        await (db.selectOnly(db.segmentOperations)
              ..addColumns([lastCreatedAt])
              ..where(db.segmentOperations.documentId.equals(documentId)))
            .getSingle();
    final previousTime = previous.read(lastCreatedAt);
    final orderedCreatedAt = previousTime != null && previousTime >= createdAt
        ? previousTime + 1
        : createdAt;
    await db
        .into(db.segmentOperations)
        .insert(
          SegmentOperationsCompanion.insert(
            id: id,
            documentId: documentId,
            kind: kind,
            beforeState: jsonEncode(beforeState),
            createdSegmentIds: jsonEncode(createdSegmentIds),
            createdAt: orderedCreatedAt,
          ),
        );
  }

  Future<void> _touchProjectForDocument(String documentId, int now) async {
    final doc = await (db.select(
      db.documents,
    )..where((d) => d.id.equals(documentId))).getSingle();
    await _touchProject(doc.projectId, now);
  }

  Future<void> _touchProject(String projectId, int now) async {
    await (db.update(db.projects)..where((p) => p.id.equals(projectId))).write(
      ProjectsCompanion(updatedAt: Value(now)),
    );
  }

  static String? _nonEmptyOrNull(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
