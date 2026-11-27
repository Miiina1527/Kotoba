import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import 'project_problem.dart';

class ProjectRepository {
  ProjectRepository(this.db);

  final KotobaDatabase db;
  static const _uuid = Uuid();

  Stream<List<Project>> watchAll() {
    final query = db.select(db.projects)
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);
    return query.watch();
  }

  Stream<Project?> watchOne(String projectId) {
    final query = db.select(db.projects)..where((t) => t.id.equals(projectId));
    return query.watchSingleOrNull();
  }

  Future<String> create({
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
    String? description,
    String initialDocumentTitle = 'Documento 1',
  }) async {
    final trimmedName = name.trim();
    final source = sourceLanguage.trim();
    final target = targetLanguage.trim();
    if (trimmedName.isEmpty) {
      throw ProjectArgumentError(
        ProjectProblemKind.projectName,
        'Escribe un nombre para el proyecto.',
      );
    }
    if (source.isEmpty || target.isEmpty) {
      throw ProjectArgumentError(
        ProjectProblemKind.languagesRequired,
        'Escribe los idiomas de origen y destino.',
      );
    }
    if (source.toLowerCase() == target.toLowerCase()) {
      throw ProjectArgumentError(
        ProjectProblemKind.languagesMustDiffer,
        'Los idiomas de origen y destino deben diferir.',
      );
    }

    final id = _uuid.v4();
    final documentId = _uuid.v4();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      await db
          .into(db.projects)
          .insert(
            ProjectsCompanion.insert(
              id: id,
              name: trimmedName,
              sourceLanguage: source,
              targetLanguage: target,
              description: Value(description?.trim()),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db
          .into(db.documents)
          .insert(
            DocumentsCompanion.insert(
              id: documentId,
              projectId: id,
              title: initialDocumentTitle,
              position: 0,
              createdAt: now,
              updatedAt: now,
            ),
          );
    });
    return id;
  }

  Future<void> rename(String projectId, String nextName) async {
    final value = nextName.trim();
    if (value.isEmpty) {
      throw ProjectArgumentError(
        ProjectProblemKind.emptyName,
        'El nombre no puede estar vacio.',
      );
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (db.update(db.projects)..where((t) => t.id.equals(projectId))).write(
      ProjectsCompanion(name: Value(value), updatedAt: Value(now)),
    );
  }

  /// Accion destructiva: la interfaz debe solicitar confirmacion explicita.
  Future<void> delete(String projectId) async {
    await (db.delete(db.projects)..where((t) => t.id.equals(projectId))).go();
  }
}
