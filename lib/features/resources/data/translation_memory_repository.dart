import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import 'resource_problem.dart';

class TranslationMemoryMatch {
  const TranslationMemoryMatch({
    required this.id,
    required this.memoryName,
    required this.sourceText,
    required this.targetText,
    required this.similarity,
    required this.priority,
  });

  final String id;
  final String memoryName;
  final String sourceText;
  final String targetText;
  final double similarity;
  final int priority;
}

class TranslationMemoryImportRow {
  const TranslationMemoryImportRow({
    required this.source,
    required this.target,
  });

  final String source;
  final String target;
}

class TranslationMemoryRepository {
  TranslationMemoryRepository(this.db);

  final KotobaDatabase db;
  static const _uuid = Uuid();

  Stream<List<TranslationMemory>> watchAll() => (db.select(
    db.translationMemories,
  )..orderBy([(memory) => OrderingTerm.asc(memory.name)])).watch();

  Stream<List<MemoryEntry>> watchEntries(String memoryId) =>
      (db.select(db.memoryEntries)
            ..where((entry) => entry.memoryId.equals(memoryId))
            ..orderBy([(entry) => OrderingTerm.desc(entry.createdAt)]))
          .watch();

  Future<List<MemoryEntry>> entries(String memoryId) =>
      (db.select(db.memoryEntries)
            ..where((entry) => entry.memoryId.equals(memoryId))
            ..orderBy([(entry) => OrderingTerm.asc(entry.sourceText)]))
          .get();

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
        .into(db.translationMemories)
        .insert(
          TranslationMemoriesCompanion.insert(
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

  Future<void> delete(String memoryId) async {
    await (db.delete(
      db.translationMemories,
    )..where((memory) => memory.id.equals(memoryId))).go();
  }

  Future<void> linkToProject(
    String projectId,
    String memoryId, {
    required bool enabled,
    required int priority,
  }) async {
    final project = await (db.select(
      db.projects,
    )..where((item) => item.id.equals(projectId))).getSingle();
    final memory = await (db.select(
      db.translationMemories,
    )..where((item) => item.id.equals(memoryId))).getSingle();
    if (project.sourceLanguage.toLowerCase() !=
            memory.sourceLanguage.toLowerCase() ||
        project.targetLanguage.toLowerCase() !=
            memory.targetLanguage.toLowerCase()) {
      throw ResourceArgumentError(
        ResourceProblemKind.memoryLanguages,
        'Los idiomas de la memoria no coinciden con el proyecto.',
      );
    }
    await db
        .into(db.projectMemories)
        .insertOnConflictUpdate(
          ProjectMemoriesCompanion.insert(
            projectId: projectId,
            memoryId: memoryId,
            enabled: Value(enabled),
            priority: priority,
          ),
        );
  }

  Future<List<ProjectMemory>> linksForProject(String projectId) =>
      (db.select(db.projectMemories)
            ..where((link) => link.projectId.equals(projectId))
            ..orderBy([(link) => OrderingTerm.asc(link.priority)]))
          .get();

  Future<int> importEntries(
    String memoryId,
    List<TranslationMemoryImportRow> rows,
  ) async {
    if (rows.length > 5000) {
      throw ResourceArgumentError(
        ResourceProblemKind.memoryLimit,
        'Importa un maximo de 5000 equivalencias a la vez.',
      );
    }
    final cleanRows = rows
        .map(
          (row) => TranslationMemoryImportRow(
            source: row.source.trim(),
            target: row.target.trim(),
          ),
        )
        .where((row) => row.source.isNotEmpty && row.target.isNotEmpty)
        .toList();
    if (cleanRows.isEmpty) {
      throw ResourceArgumentError(
        ResourceProblemKind.noPairs,
        'No hay pares de origen y traduccion validos.',
      );
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    var inserted = 0;
    await db.transaction(() async {
      for (final row in cleanRows) {
        final normalized = normalizeSource(row.source);
        final existing = await _findExactEntry(
          memoryId,
          normalized,
          row.target,
        );
        if (existing != null) continue;
        await db
            .into(db.memoryEntries)
            .insert(
              MemoryEntriesCompanion.insert(
                id: _uuid.v4(),
                memoryId: memoryId,
                sourceText: row.source,
                normalizedSource: normalized,
                targetText: row.target,
                createdAt: now,
              ),
            );
        inserted++;
      }
      await (db.update(db.translationMemories)
            ..where((memory) => memory.id.equals(memoryId)))
          .write(TranslationMemoriesCompanion(updatedAt: Value(now)));
    });
    return inserted;
  }

  Future<List<TranslationMemoryMatch>> search({
    required String projectId,
    required String sourceText,
    int limit = 8,
  }) async {
    final source = sourceText.trim();
    if (source.isEmpty) return const [];
    final links = await linksForProject(projectId);
    final candidates = <Map<String, Object?>>[];
    for (final link in links.where((item) => item.enabled)) {
      final memory = await (db.select(
        db.translationMemories,
      )..where((item) => item.id.equals(link.memoryId))).getSingleOrNull();
      if (memory == null) continue;
      final entries =
          await (db.select(db.memoryEntries)
                ..where((entry) => entry.memoryId.equals(link.memoryId))
                ..orderBy([(entry) => OrderingTerm.desc(entry.createdAt)])
                ..limit(5000))
              .get();
      for (final entry in entries) {
        candidates.add({
          'id': entry.id,
          'memoryName': memory.name,
          'sourceText': entry.sourceText,
          'targetText': entry.targetText,
          'priority': link.priority,
        });
      }
    }
    final scored =
        await compute<Map<String, Object?>, List<Map<String, Object?>>>(
          _scoreMatches,
          {'source': source, 'candidates': candidates, 'limit': limit},
        );
    return scored
        .map(
          (match) => TranslationMemoryMatch(
            id: match['id']! as String,
            memoryName: match['memoryName']! as String,
            sourceText: match['sourceText']! as String,
            targetText: match['targetText']! as String,
            similarity: match['similarity']! as double,
            priority: match['priority']! as int,
          ),
        )
        .toList();
  }

  Future<void> contributeWithinConfirmation({
    required String projectId,
    required Segment segment,
    required String targetText,
    required int confirmedAt,
  }) async {
    final links = await linksForProject(projectId);
    for (final link in links.where((item) => item.enabled)) {
      final memory = await (db.select(
        db.translationMemories,
      )..where((item) => item.id.equals(link.memoryId))).getSingleOrNull();
      if (memory == null) continue;
      final normalized = normalizeSource(segment.sourceText);
      var entry = await _findExactEntry(memory.id, normalized, targetText);
      if (entry == null) {
        final entryId = _uuid.v4();
        await db
            .into(db.memoryEntries)
            .insert(
              MemoryEntriesCompanion.insert(
                id: entryId,
                memoryId: memory.id,
                sourceText: segment.sourceText,
                normalizedSource: normalized,
                targetText: targetText,
                createdAt: confirmedAt,
              ),
            );
        entry = await (db.select(
          db.memoryEntries,
        )..where((item) => item.id.equals(entryId))).getSingle();
      }

      await (db.update(db.memoryContributions)..where(
            (contribution) =>
                contribution.memoryId.equals(memory.id) &
                contribution.segmentId.equals(segment.id) &
                contribution.isCurrent.equals(true),
          ))
          .write(
            MemoryContributionsCompanion(
              isCurrent: const Value(false),
              supersededAt: Value(confirmedAt),
            ),
          );
      await db
          .into(db.memoryContributions)
          .insert(
            MemoryContributionsCompanion.insert(
              id: _uuid.v4(),
              memoryId: memory.id,
              segmentId: Value(segment.id),
              entryId: entry.id,
              sourceSnapshot: segment.sourceText,
              targetSnapshot: targetText,
              contributedAt: confirmedAt,
            ),
          );
      await (db.update(db.translationMemories)
            ..where((item) => item.id.equals(memory.id)))
          .write(TranslationMemoriesCompanion(updatedAt: Value(confirmedAt)));
    }
  }

  Future<MemoryEntry?> _findExactEntry(
    String memoryId,
    String normalizedSource,
    String target,
  ) {
    return (db.select(db.memoryEntries)
          ..where(
            (entry) =>
                entry.memoryId.equals(memoryId) &
                entry.normalizedSource.equals(normalizedSource) &
                entry.targetText.equals(target),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  static String normalizeSource(String source) =>
      source.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
}

List<Map<String, Object?>> _scoreMatches(Map<String, Object?> input) {
  final source = _normalizeForMatch(input['source']! as String).runes.toList();
  final candidates = input['candidates']! as List<Map<String, Object?>>;
  final requestedLimit = input['limit']! as int;
  final scored = <Map<String, Object?>>[];

  for (final candidate in candidates) {
    final candidateText = _normalizeForMatch(
      candidate['sourceText']! as String,
    ).runes.toList();
    final maximumLength = source.length > candidateText.length
        ? source.length
        : candidateText.length;
    if (maximumLength == 0) continue;
    final similarity =
        1 - _runeLevenshtein(source, candidateText) / maximumLength;
    if (similarity < 0.3) continue;
    scored.add({...candidate, 'similarity': similarity});
  }
  scored.sort((a, b) {
    final score = (b['similarity']! as double).compareTo(
      a['similarity']! as double,
    );
    return score != 0
        ? score
        : (a['priority']! as int).compareTo(b['priority']! as int);
  });
  final seen = <String>{};
  return [
    for (final candidate in scored)
      if (seen.add(
        '${candidate['sourceText']}\u0000${candidate['targetText']}',
      ))
        candidate,
  ].take(requestedLimit).toList();
}

String _normalizeForMatch(String text) =>
    text.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

int _runeLevenshtein(List<int> left, List<int> right) {
  if (left.length > right.length) return _runeLevenshtein(right, left);
  var previous = List<int>.generate(left.length + 1, (index) => index);
  for (var row = 1; row <= right.length; row++) {
    final current = List<int>.filled(left.length + 1, row);
    for (var column = 1; column <= left.length; column++) {
      final substitution =
          previous[column - 1] + (left[column - 1] == right[row - 1] ? 0 : 1);
      final insertion = current[column - 1] + 1;
      final deletion = previous[column] + 1;
      current[column] = substitution < insertion
          ? (substitution < deletion ? substitution : deletion)
          : (insertion < deletion ? insertion : deletion);
    }
    previous = current;
  }
  return previous[left.length];
}
