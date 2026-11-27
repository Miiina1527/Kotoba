import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import 'resource_problem.dart';

class GlossaryRepository {
  GlossaryRepository(this.db);

  final KotobaDatabase db;
  static const _uuid = Uuid();

  Stream<List<Glossary>> watchAll() => (db.select(
    db.glossaries,
  )..orderBy([(item) => OrderingTerm.asc(item.name)])).watch();

  Stream<List<GlossaryEntry>> watchEntries(String glossaryId) =>
      (db.select(db.glossaryEntries)
            ..where((entry) => entry.glossaryId.equals(glossaryId))
            ..orderBy([(entry) => OrderingTerm.asc(entry.sourceTerm)]))
          .watch();

  Future<List<GlossaryEntry>> entries(String glossaryId) =>
      (db.select(db.glossaryEntries)
            ..where((entry) => entry.glossaryId.equals(glossaryId))
            ..orderBy([(entry) => OrderingTerm.asc(entry.sourceTerm)]))
          .get();

  Stream<List<Glossary>> watchForProject(String projectId) {
    final query =
        db.select(db.glossaries).join([
            innerJoin(
              db.projectGlossaries,
              db.projectGlossaries.glossaryId.equalsExp(db.glossaries.id),
            ),
          ])
          ..where(
            db.projectGlossaries.projectId.equals(projectId) &
                db.projectGlossaries.enabled.equals(true),
          )
          ..orderBy([OrderingTerm.asc(db.projectGlossaries.priority)]);
    return query.watch().map(
      (rows) => rows.map((row) => row.readTable(db.glossaries)).toList(),
    );
  }

  Future<String> create({
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ResourceArgumentError(
        ResourceProblemKind.emptyName,
        'Escribe un nombre.',
      );
    }
    final id = _uuid.v4();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db
        .into(db.glossaries)
        .insert(
          GlossariesCompanion.insert(
            id: id,
            name: trimmedName,
            sourceLanguage: sourceLanguage,
            targetLanguage: targetLanguage,
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> delete(String glossaryId) async {
    await (db.delete(
      db.glossaries,
    )..where((glossary) => glossary.id.equals(glossaryId))).go();
  }

  Future<void> addEntry({
    required String glossaryId,
    required String source,
    required String preferredTarget,
    List<String> alternatives = const [],
    String? note,
  }) async {
    final cleanSource = source.trim();
    final cleanTarget = preferredTarget.trim();
    if (cleanSource.isEmpty || cleanTarget.isEmpty) {
      throw ResourceArgumentError(
        ResourceProblemKind.missingTerm,
        'Completa el termino original y su equivalente.',
      );
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      await db
          .into(db.glossaryEntries)
          .insert(
            GlossaryEntriesCompanion.insert(
              id: _uuid.v4(),
              glossaryId: glossaryId,
              sourceTerm: cleanSource,
              preferredTarget: cleanTarget,
              alternatives: Value(
                jsonEncode(
                  alternatives
                      .map((item) => item.trim())
                      .where((item) => item.isNotEmpty)
                      .toSet()
                      .toList(),
                ),
              ),
              note: Value(_cleanOptional(note)),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await (db.update(db.glossaries)
            ..where((glossary) => glossary.id.equals(glossaryId)))
          .write(GlossariesCompanion(updatedAt: Value(now)));
    });
  }

  Future<void> deleteEntry(String entryId) async {
    await (db.delete(
      db.glossaryEntries,
    )..where((entry) => entry.id.equals(entryId))).go();
  }

  Future<int> importEntries(
    String glossaryId,
    List<GlossaryImportRow> rows,
  ) async {
    final cleanRows = rows
        .where(
          (row) =>
              row.source.trim().isNotEmpty &&
              row.preferredTarget.trim().isNotEmpty,
        )
        .toList();
    if (cleanRows.isEmpty) {
      throw ResourceArgumentError(
        ResourceProblemKind.noTerms,
        'No hay terminos originales con equivalente.',
      );
    }
    if (cleanRows.length > 5000) {
      throw ResourceArgumentError(
        ResourceProblemKind.termLimit,
        'Importa un maximo de 5000 terminos a la vez.',
      );
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    var inserted = 0;
    await db.transaction(() async {
      for (final row in cleanRows) {
        final source = row.source.trim();
        final target = row.preferredTarget.trim();
        final existing =
            await (db.select(db.glossaryEntries)
                  ..where(
                    (entry) =>
                        entry.glossaryId.equals(glossaryId) &
                        entry.sourceTerm.equals(source) &
                        entry.preferredTarget.equals(target),
                  )
                  ..limit(1))
                .getSingleOrNull();
        if (existing != null) continue;
        await db
            .into(db.glossaryEntries)
            .insert(
              GlossaryEntriesCompanion.insert(
                id: _uuid.v4(),
                glossaryId: glossaryId,
                sourceTerm: source,
                preferredTarget: target,
                alternatives: Value(
                  jsonEncode(
                    row.alternatives
                        .map((item) => item.trim())
                        .where((item) => item.isNotEmpty)
                        .toSet()
                        .toList(),
                  ),
                ),
                note: Value(_cleanOptional(row.note)),
                createdAt: now,
                updatedAt: now,
              ),
            );
        inserted++;
      }
      await (db.update(db.glossaries)
            ..where((glossary) => glossary.id.equals(glossaryId)))
          .write(GlossariesCompanion(updatedAt: Value(now)));
    });
    return inserted;
  }

  Future<void> linkToProject(
    String projectId,
    String glossaryId, {
    required bool enabled,
    required int priority,
  }) async {
    final project = await (db.select(
      db.projects,
    )..where((item) => item.id.equals(projectId))).getSingle();
    final glossary = await (db.select(
      db.glossaries,
    )..where((item) => item.id.equals(glossaryId))).getSingle();
    if (project.sourceLanguage.toLowerCase() !=
            glossary.sourceLanguage.toLowerCase() ||
        project.targetLanguage.toLowerCase() !=
            glossary.targetLanguage.toLowerCase()) {
      throw ResourceArgumentError(
        ResourceProblemKind.glossaryLanguages,
        'Los idiomas del glosario no coinciden con el proyecto.',
      );
    }
    await db
        .into(db.projectGlossaries)
        .insertOnConflictUpdate(
          ProjectGlossariesCompanion.insert(
            projectId: projectId,
            glossaryId: glossaryId,
            enabled: Value(enabled),
            priority: priority,
          ),
        );
  }

  Future<List<ProjectGlossary>> linksForProject(String projectId) =>
      (db.select(db.projectGlossaries)
            ..where((link) => link.projectId.equals(projectId))
            ..orderBy([(link) => OrderingTerm.asc(link.priority)]))
          .get();

  Future<List<GlossaryEntry>> matchingEntries(
    String projectId,
    String sourceText,
  ) async {
    if (sourceText.trim().isEmpty) return const [];
    final links = await linksForProject(projectId);
    final matches = <GlossaryEntry>[];
    for (final link in links.where((item) => item.enabled)) {
      final entries =
          await (db.select(db.glossaryEntries)
                ..where((entry) => entry.glossaryId.equals(link.glossaryId))
                ..orderBy([(entry) => OrderingTerm.asc(entry.sourceTerm)])
                ..limit(5000))
              .get();
      matches.addAll(
        entries.where((entry) => _containsTerm(sourceText, entry.sourceTerm)),
      );
    }
    return matches;
  }

  static bool _containsTerm(String text, String term) {
    final normalizedTerm = term.trim();
    if (normalizedTerm.isEmpty) return false;
    if (!RegExp('[A-Za-z]').hasMatch(normalizedTerm)) {
      return text.toLowerCase().contains(normalizedTerm.toLowerCase());
    }
    final escaped = RegExp.escape(term.trim());
    const latinWordCharacters = r'A-Za-z\u00C0-\u024F\u1E00-\u1EFF\p{M}\p{N}_';
    return RegExp(
      '(?<![$latinWordCharacters])$escaped(?![$latinWordCharacters])',
      caseSensitive: false,
      unicode: true,
    ).hasMatch(text);
  }

  static String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

class GlossaryImportRow {
  const GlossaryImportRow({
    required this.source,
    required this.preferredTarget,
    this.alternatives = const [],
    this.note,
  });

  final String source;
  final String preferredTarget;
  final List<String> alternatives;
  final String? note;
}
