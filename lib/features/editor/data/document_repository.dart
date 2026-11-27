import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import '../../projects/data/project_problem.dart';

class DocumentRepository {
  DocumentRepository(this.db);

  final KotobaDatabase db;
  static const _uuid = Uuid();

  Stream<List<Document>> watchByProject(String projectId) {
    final query = db.select(db.documents)
      ..where((t) => t.projectId.equals(projectId))
      ..orderBy([(t) => OrderingTerm.asc(t.position)]);
    return query.watch();
  }

  Future<String> create({
    required String projectId,
    required String title,
  }) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ProjectArgumentError(
        ProjectProblemKind.documentTitle,
        'Escribe un titulo.',
      );
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = _uuid.v4();
    await db.transaction(() async {
      final maxPosition = db.documents.position.max();
      final row =
          await (db.selectOnly(db.documents)
                ..addColumns([maxPosition])
                ..where(db.documents.projectId.equals(projectId)))
              .getSingle();
      final position = (row.read(maxPosition) ?? -1) + 1;
      await db
          .into(db.documents)
          .insert(
            DocumentsCompanion.insert(
              id: id,
              projectId: projectId,
              title: trimmed,
              position: position,
              createdAt: now,
              updatedAt: now,
            ),
          );
      await (db.update(db.projects)..where((p) => p.id.equals(projectId)))
          .write(ProjectsCompanion(updatedAt: Value(now)));
    });
    return id;
  }

  Future<void> rename(String documentId, String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ProjectArgumentError(
        ProjectProblemKind.documentTitle,
        'Escribe un titulo.',
      );
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      final document = await (db.select(
        db.documents,
      )..where((item) => item.id.equals(documentId))).getSingle();
      await (db.update(
        db.documents,
      )..where((item) => item.id.equals(documentId))).write(
        DocumentsCompanion(title: Value(trimmed), updatedAt: Value(now)),
      );
      await (db.update(db.projects)
            ..where((project) => project.id.equals(document.projectId)))
          .write(ProjectsCompanion(updatedAt: Value(now)));
    });
  }
}
