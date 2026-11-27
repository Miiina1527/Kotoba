import '../../../core/database/kotoba_database.dart';
import '../../editor/data/segment_repository.dart';
import '../../resources/data/translation_memory_repository.dart';
import 'project_problem.dart';

enum ProjectMemoryImportPhase { importingMemory, creatingSegments }

Future<void> importProjectMemory(
  KotobaDatabase db, {
  required String projectId,
  required String fileName,
  required List<TranslationMemoryImportRow> rows,
  void Function(ProjectMemoryImportPhase phase)? onProgress,
}) async {
  if (rows.isEmpty ||
      rows.any(
        (row) => row.source.trim().isEmpty || row.target.trim().isEmpty,
      )) {
    throw ProjectArgumentError(
      ProjectProblemKind.memoryPairs,
      'Todos los pares necesitan texto original y traducción.',
    );
  }
  await db.transaction(() async {
    final project = await (db.select(
      db.projects,
    )..where((item) => item.id.equals(projectId))).getSingle();
    final document = await (db.select(
      db.documents,
    )..where((item) => item.projectId.equals(projectId))).getSingle();
    final memory = TranslationMemoryRepository(db);
    final memoryId = await memory.create(
      name: fileName,
      sourceLanguage: project.sourceLanguage,
      targetLanguage: project.targetLanguage,
    );
    onProgress?.call(ProjectMemoryImportPhase.importingMemory);
    await memory.importEntries(memoryId, rows);
    await memory.linkToProject(projectId, memoryId, enabled: true, priority: 0);
    onProgress?.call(ProjectMemoryImportPhase.creatingSegments);
    await SegmentRepository(db).importSegments(document.id, [
      for (final row in rows)
        SegmentImportRow(
          source: row.source.trim(),
          translation: row.target.trim(),
        ),
    ], provenance: 'translation-memory:$fileName');
  });
}
