import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/editor/data/document_repository.dart';
import '../../features/editor/data/segment_repository.dart';
import '../../features/projects/data/project_repository.dart';
import '../../features/projects/data/project_backup_repository.dart';
import '../../features/resources/data/glossary_repository.dart';
import '../../features/resources/data/translation_memory_repository.dart';
import '../../features/visual/data/visual_asset_repository.dart';
import '../../features/editorial/data/editorial_repository.dart';
import '../database/kotoba_database.dart';

final databaseProvider = Provider<KotobaDatabase>((ref) {
  final database = KotobaDatabase.open();
  ref.onDispose(() {
    database.close();
  });
  return database;
});

final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  return ProjectRepository(ref.watch(databaseProvider));
});

final projectBackupRepositoryProvider = Provider<ProjectBackupRepository>((
  ref,
) {
  return ProjectBackupRepository(ref.watch(databaseProvider));
});

final documentRepositoryProvider = Provider<DocumentRepository>((ref) {
  return DocumentRepository(ref.watch(databaseProvider));
});

final segmentRepositoryProvider = Provider<SegmentRepository>((ref) {
  return SegmentRepository(ref.watch(databaseProvider));
});

final glossaryRepositoryProvider = Provider<GlossaryRepository>((ref) {
  return GlossaryRepository(ref.watch(databaseProvider));
});

final translationMemoryRepositoryProvider =
    Provider<TranslationMemoryRepository>((ref) {
      return TranslationMemoryRepository(ref.watch(databaseProvider));
    });

final visualAssetRepositoryProvider = Provider<VisualAssetRepository>((ref) {
  return VisualAssetRepository(ref.watch(databaseProvider));
});

final editorialRepositoryProvider = Provider<EditorialRepository>((ref) {
  return EditorialRepository(ref.watch(databaseProvider));
});

final projectsProvider = StreamProvider<List<Project>>((ref) {
  return ref.watch(projectRepositoryProvider).watchAll();
});

final projectProvider = StreamProvider.family<Project?, String>((ref, id) {
  return ref.watch(projectRepositoryProvider).watchOne(id);
});

final documentsProvider = StreamProvider.family<List<Document>, String>(
  (ref, projectId) =>
      ref.watch(documentRepositoryProvider).watchByProject(projectId),
);

final segmentsProvider = StreamProvider.family<List<Segment>, String>(
  (ref, documentId) =>
      ref
          .watch(segmentRepositoryProvider)
          .watchByDocument(documentId, includeInactive: true),
);

final lastSegmentOperationProvider =
    StreamProvider.family<SegmentOperation?, String>((ref, documentId) {
      final database = ref.watch(databaseProvider);
      final query = database.select(database.segmentOperations)
        ..where(
          (operation) =>
              operation.documentId.equals(documentId) &
              operation.undoneAt.isNull(),
        )
        ..orderBy([(operation) => OrderingTerm.desc(operation.createdAt)])
        ..limit(1);
      return query.watchSingleOrNull();
    });
