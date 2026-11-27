import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import 'editorial_problem.dart';
import '../../editor/domain/segment_status.dart';

const kotobaModules = {
  'glossary': 'Glosarios',
  'memory': 'Memorias de traduccion',
  'visual': 'Contexto visual',
  'narrative': 'Colecciones y personajes',
  'notes': 'Notas contextuales',
  'proposals': 'Propuestas editoriales',
};

class EditorialRepository {
  EditorialRepository(this.db);

  final KotobaDatabase db;
  static const _uuid = Uuid();

  Future<bool> isModuleEnabled(String projectId, String moduleKey) async {
    if (!kotobaModules.containsKey(moduleKey)) {
      throw EditorialArgumentError(
        EditorialProblemKind.unknownModule,
        'Modulo desconocido: $moduleKey',
        value: moduleKey,
      );
    }
    final module =
        await (db.select(db.projectModules)..where(
              (item) =>
                  item.projectId.equals(projectId) &
                  item.moduleKey.equals(moduleKey),
            ))
            .getSingleOrNull();
    return module?.enabled ?? true;
  }

  Future<Map<String, bool>> moduleSettings(String projectId) async {
    final rows = await (db.select(
      db.projectModules,
    )..where((item) => item.projectId.equals(projectId))).get();
    return _moduleSettingsFromRows(rows);
  }

  Stream<Map<String, bool>> watchModuleSettings(String projectId) =>
      (db.select(db.projectModules)
            ..where((item) => item.projectId.equals(projectId)))
          .watch()
          .map(_moduleSettingsFromRows);

  Map<String, bool> _moduleSettingsFromRows(List<ProjectModule> rows) {
    return {
      for (final entry in kotobaModules.keys)
        entry:
            rows.where((row) => row.moduleKey == entry).firstOrNull?.enabled ??
            true,
    };
  }

  Future<void> setModuleEnabled(
    String projectId,
    String moduleKey,
    bool enabled,
  ) async {
    if (!kotobaModules.containsKey(moduleKey)) {
      throw EditorialArgumentError(
        EditorialProblemKind.unknownModule,
        'Modulo desconocido: $moduleKey',
        value: moduleKey,
      );
    }
    await db
        .into(db.projectModules)
        .insertOnConflictUpdate(
          ProjectModulesCompanion.insert(
            projectId: projectId,
            moduleKey: moduleKey,
            enabled: Value(enabled),
          ),
        );
  }

  Stream<List<ProjectNote>> watchNotes(
    String projectId,
    String targetType,
    String targetId,
  ) =>
      (db.select(db.projectNotes)
            ..where(
              (note) =>
                  note.projectId.equals(projectId) &
                  note.targetType.equals(targetType) &
                  note.targetId.equals(targetId),
            )
            ..orderBy([(note) => OrderingTerm.desc(note.updatedAt)]))
          .watch();

  Future<String> saveNote({
    String? id,
    required String projectId,
    required String targetType,
    required String targetId,
    required String body,
  }) async {
    final text = body.trim();
    if (text.isEmpty) {
      throw EditorialArgumentError(
        EditorialProblemKind.emptyNote,
        'La nota no puede estar vacia.',
      );
    }
    await _validateNoteTarget(projectId, targetType, targetId);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    if (id == null) {
      final noteId = _uuid.v4();
      await db
          .into(db.projectNotes)
          .insert(
            ProjectNotesCompanion.insert(
              id: noteId,
              projectId: projectId,
              targetType: targetType,
              targetId: targetId,
              body: text,
              createdAt: now,
              updatedAt: now,
            ),
          );
      return noteId;
    }
    final current =
        await (db.select(db.projectNotes)..where(
              (note) => note.id.equals(id) & note.projectId.equals(projectId),
            ))
            .getSingleOrNull();
    if (current == null ||
        current.targetType != targetType ||
        current.targetId != targetId) {
      throw EditorialStateError(
        EditorialProblemKind.noteContext,
        'La nota ya no existe en este contexto.',
      );
    }
    await (db.update(db.projectNotes)..where((note) => note.id.equals(id)))
        .write(ProjectNotesCompanion(body: Value(text), updatedAt: Value(now)));
    return id;
  }

  Future<void> deleteNote(String projectId, String noteId) async {
    await (db.delete(db.projectNotes)..where(
          (note) => note.projectId.equals(projectId) & note.id.equals(noteId),
        ))
        .go();
  }

  Future<void> _validateNoteTarget(
    String projectId,
    String targetType,
    String targetId,
  ) async {
    final exists = switch (targetType) {
      'project' =>
        targetId == projectId &&
            await (db.select(db.projects)
                      ..where((item) => item.id.equals(projectId)))
                    .getSingleOrNull() !=
                null,
      'document' =>
        await (db.select(db.documents)..where(
                  (item) =>
                      item.id.equals(targetId) &
                      item.projectId.equals(projectId),
                ))
                .getSingleOrNull() !=
            null,
      'segment' =>
        await (db.select(db.segments).join([
                  innerJoin(
                    db.documents,
                    db.documents.id.equalsExp(db.segments.documentId),
                  ),
                ])..where(
                  db.segments.id.equals(targetId) &
                      db.documents.projectId.equals(projectId),
                ))
                .getSingleOrNull() !=
            null,
      'character' => await _characterBelongsToProject(targetId, projectId),
      'collection' =>
        await (db.select(db.projectNarrativeCollections)..where(
                  (item) =>
                      item.projectId.equals(projectId) &
                      item.collectionId.equals(targetId),
                ))
                .getSingleOrNull() !=
            null,
      _ => throw EditorialArgumentError(
        EditorialProblemKind.unknownNoteType,
        'Tipo de nota desconocido: $targetType',
        value: targetType,
      ),
    };
    if (!exists) {
      throw EditorialStateError(
        EditorialProblemKind.noteTargetMissing,
        'El elemento de esta nota ya no existe.',
      );
    }
  }

  Future<bool> _characterBelongsToProject(
    String characterId,
    String projectId,
  ) async {
    final row =
        await (db.select(db.characters).join([
              innerJoin(
                db.projectNarrativeCollections,
                db.projectNarrativeCollections.collectionId.equalsExp(
                  db.characters.collectionId,
                ),
              ),
            ])..where(
              db.characters.id.equals(characterId) &
                  db.projectNarrativeCollections.projectId.equals(projectId),
            ))
            .getSingleOrNull();
    return row != null;
  }

  Stream<List<SegmentProposal>> watchProposals(String segmentId) =>
      (db.select(db.segmentProposals)
            ..where((proposal) => proposal.segmentId.equals(segmentId))
            ..orderBy([(proposal) => OrderingTerm.desc(proposal.createdAt)]))
          .watch();

  Future<List<Character>> charactersForProject(String projectId) async {
    final rows = await (db.select(db.characters).join(
      [
        innerJoin(
          db.projectNarrativeCollections,
          db.projectNarrativeCollections.collectionId.equalsExp(
            db.characters.collectionId,
          ),
        ),
      ],
    )..where(db.projectNarrativeCollections.projectId.equals(projectId))).get();
    final characters = rows.map((row) => row.readTable(db.characters)).toList();
    final unique = {
      for (final character in characters) character.id: character,
    };
    return unique.values.toList()
      ..sort((left, right) => left.name.compareTo(right.name));
  }

  Stream<List<Character>> watchSegmentCharacters(String segmentId) =>
      (db.select(db.characters).join([
        innerJoin(
          db.segmentCharacters,
          db.segmentCharacters.characterId.equalsExp(db.characters.id),
        ),
      ])..where(db.segmentCharacters.segmentId.equals(segmentId))).watch().map(
        (rows) => rows.map((row) => row.readTable(db.characters)).toList(),
      );

  Future<void> setSegmentCharacters(
    String segmentId,
    List<String> characterIds,
  ) async {
    final segment =
        await (db.select(db.segments)..where(
              (item) => item.id.equals(segmentId) & item.isActive.equals(true),
            ))
            .getSingleOrNull();
    if (segment == null) {
      throw EditorialStateError(
        EditorialProblemKind.segmentMissing,
        'El segmento ya no existe o esta ignorado.',
      );
    }
    final document = await (db.select(
      db.documents,
    )..where((item) => item.id.equals(segment.documentId))).getSingle();
    final allowedCollections = (await collectionsForProject(
      document.projectId,
    )).map((link) => link.collectionId).toSet();
    final uniqueIds = characterIds.toSet().toList();
    for (final characterId in uniqueIds) {
      final character = await (db.select(
        db.characters,
      )..where((item) => item.id.equals(characterId))).getSingleOrNull();
      if (character == null ||
          !allowedCollections.contains(character.collectionId)) {
        throw EditorialArgumentError(
          EditorialProblemKind.characterNotLinked,
          'Vincula solo personajes de colecciones del proyecto.',
        );
      }
    }
    await db.transaction(() async {
      await (db.delete(
        db.segmentCharacters,
      )..where((item) => item.segmentId.equals(segmentId))).go();
      for (final characterId in uniqueIds) {
        await db
            .into(db.segmentCharacters)
            .insert(
              SegmentCharactersCompanion.insert(
                segmentId: segmentId,
                characterId: characterId,
              ),
            );
      }
      await _touchProjectForDocument(
        segment.documentId,
        DateTime.now().toUtc().millisecondsSinceEpoch,
      );
    });
  }

  Future<void> addProposal({
    required String segmentId,
    required String text,
    String? author,
  }) async {
    final cleanText = text.trim();
    if (cleanText.isEmpty) {
      throw EditorialArgumentError(
        EditorialProblemKind.emptyProposal,
        'Escribe una propuesta.',
      );
    }
    final segment =
        await (db.select(db.segments)..where(
              (item) => item.id.equals(segmentId) & item.isActive.equals(true),
            ))
            .getSingle();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db
        .into(db.segmentProposals)
        .insert(
          SegmentProposalsCompanion.insert(
            id: _uuid.v4(),
            segmentId: segmentId,
            proposalText: cleanText,
            author: Value(_cleanOptional(author)),
            createdAt: now,
          ),
        );
    await _touchProjectForDocument(segment.documentId, now);
  }

  Future<void> acceptProposal(String proposalId) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      final proposal = await (db.select(
        db.segmentProposals,
      )..where((item) => item.id.equals(proposalId))).getSingle();
      if (proposal.state == 'accepted') return;
      final segment =
          await (db.select(db.segments)..where(
                (item) =>
                    item.id.equals(proposal.segmentId) &
                    item.isActive.equals(true),
              ))
              .getSingle();
      final status = statusAfterEdit(
        newDraft: proposal.proposalText,
        hasConfirmation: segment.confirmedVersionId != null,
      );
      await (db.update(
        db.segments,
      )..where((item) => item.id.equals(segment.id))).write(
        SegmentsCompanion(
          draftText: Value(proposal.proposalText),
          status: Value(status),
          updatedAt: Value(now),
        ),
      );
      await (db.update(
        db.segmentProposals,
      )..where((item) => item.id.equals(proposalId))).write(
        SegmentProposalsCompanion(
          state: const Value('accepted'),
          acceptedAt: Value(now),
        ),
      );
      await _touchProjectForDocument(segment.documentId, now);
    });
  }

  Future<void> dismissProposal(String proposalId) async {
    await (db.update(db.segmentProposals)
          ..where((item) => item.id.equals(proposalId)))
        .write(const SegmentProposalsCompanion(state: Value('dismissed')));
  }

  Stream<List<NarrativeCollection>> watchCollections() => (db.select(
    db.narrativeCollections,
  )..orderBy([(item) => OrderingTerm.asc(item.name)])).watch();

  Future<String> createCollection({
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
  }) async {
    final value = name.trim();
    if (value.isEmpty) {
      throw EditorialArgumentError(
        EditorialProblemKind.emptyCollection,
        'Escribe un nombre de coleccion.',
      );
    }
    final id = _uuid.v4();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db
        .into(db.narrativeCollections)
        .insert(
          NarrativeCollectionsCompanion.insert(
            id: id,
            name: value,
            sourceLanguage: sourceLanguage,
            targetLanguage: targetLanguage,
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> linkCollection(
    String projectId,
    String collectionId, {
    required int priority,
  }) async {
    final project = await (db.select(
      db.projects,
    )..where((item) => item.id.equals(projectId))).getSingle();
    final collection = await (db.select(
      db.narrativeCollections,
    )..where((item) => item.id.equals(collectionId))).getSingle();
    if (project.sourceLanguage.toLowerCase() !=
            collection.sourceLanguage.toLowerCase() ||
        project.targetLanguage.toLowerCase() !=
            collection.targetLanguage.toLowerCase()) {
      throw EditorialArgumentError(
        EditorialProblemKind.collectionLanguages,
        'Los idiomas de la coleccion no coinciden con el proyecto.',
      );
    }
    await db
        .into(db.projectNarrativeCollections)
        .insertOnConflictUpdate(
          ProjectNarrativeCollectionsCompanion.insert(
            projectId: projectId,
            collectionId: collectionId,
            priority: priority,
          ),
        );
  }

  Future<List<ProjectNarrativeCollection>> collectionsForProject(
    String projectId,
  ) =>
      (db.select(db.projectNarrativeCollections)
            ..where((item) => item.projectId.equals(projectId))
            ..orderBy([(item) => OrderingTerm.asc(item.priority)]))
          .get();

  Future<void> unlinkCollection(String projectId, String collectionId) async {
    await (db.delete(db.projectNarrativeCollections)..where(
          (item) =>
              item.projectId.equals(projectId) &
              item.collectionId.equals(collectionId),
        ))
        .go();
  }

  Future<List<Character>> charactersForCollection(String collectionId) =>
      (db.select(db.characters)
            ..where((item) => item.collectionId.equals(collectionId))
            ..orderBy([(item) => OrderingTerm.asc(item.name)]))
          .get();

  Future<List<CharacterAliase>> aliasesForCharacter(String characterId) =>
      (db.select(db.characterAliases)
            ..where((item) => item.characterId.equals(characterId))
            ..orderBy([(item) => OrderingTerm.asc(item.alias)]))
          .get();

  Future<List<CharacterRelation>> relationsForCollection(String collectionId) =>
      (db.select(db.characterRelations)
            ..where((item) => item.collectionId.equals(collectionId))
            ..orderBy([(item) => OrderingTerm.asc(item.createdAt)]))
          .get();

  Future<String> addCharacter({
    required String collectionId,
    required String name,
    String? description,
    List<String> aliases = const [],
  }) async {
    final value = name.trim();
    if (value.isEmpty) {
      throw EditorialArgumentError(
        EditorialProblemKind.emptyName,
        'Escribe un nombre.',
      );
    }
    final id = _uuid.v4();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db.transaction(() async {
      await db
          .into(db.characters)
          .insert(
            CharactersCompanion.insert(
              id: id,
              collectionId: collectionId,
              name: value,
              description: Value(_cleanOptional(description)),
              createdAt: now,
              updatedAt: now,
            ),
          );
      for (final alias
          in aliases
              .map((item) => item.trim())
              .where((item) => item.isNotEmpty)
              .toSet()) {
        await db
            .into(db.characterAliases)
            .insert(
              CharacterAliasesCompanion.insert(
                id: _uuid.v4(),
                characterId: id,
                alias: alias,
                createdAt: now,
              ),
            );
      }
    });
    return id;
  }

  Future<void> addAlias(String characterId, String alias) async {
    final value = alias.trim();
    if (value.isEmpty) {
      throw EditorialArgumentError(
        EditorialProblemKind.emptyAlias,
        'Escribe el alias.',
      );
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await db
        .into(db.characterAliases)
        .insert(
          CharacterAliasesCompanion.insert(
            id: _uuid.v4(),
            characterId: characterId,
            alias: value,
            createdAt: now,
          ),
        );
  }

  Future<void> deleteAlias(String aliasId) async {
    await (db.delete(
      db.characterAliases,
    )..where((item) => item.id.equals(aliasId))).go();
  }

  Future<void> deleteCharacter(String characterId) async {
    await db.transaction(() async {
      await (db.delete(db.projectNotes)..where(
            (note) =>
                note.targetType.equals('character') &
                note.targetId.equals(characterId),
          ))
          .go();
      await (db.delete(
        db.characters,
      )..where((item) => item.id.equals(characterId))).go();
    });
  }

  Future<void> addRelation({
    required String collectionId,
    required String fromCharacterId,
    required String toCharacterId,
    required String relationType,
    String? note,
  }) async {
    if (fromCharacterId == toCharacterId) {
      throw EditorialArgumentError(
        EditorialProblemKind.sameCharacter,
        'Una relacion necesita dos personajes distintos.',
      );
    }
    final from = await (db.select(
      db.characters,
    )..where((item) => item.id.equals(fromCharacterId))).getSingle();
    final to = await (db.select(
      db.characters,
    )..where((item) => item.id.equals(toCharacterId))).getSingle();
    final type = relationType.trim();
    if (from.collectionId != collectionId ||
        to.collectionId != collectionId ||
        type.isEmpty) {
      throw EditorialArgumentError(
        EditorialProblemKind.invalidRelation,
        'Selecciona dos personajes y un tipo de relacion.',
      );
    }
    await db
        .into(db.characterRelations)
        .insert(
          CharacterRelationsCompanion.insert(
            id: _uuid.v4(),
            collectionId: collectionId,
            fromCharacterId: fromCharacterId,
            toCharacterId: toCharacterId,
            relationType: type,
            note: Value(_cleanOptional(note)),
            createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> deleteRelation(String relationId) async {
    await (db.delete(
      db.characterRelations,
    )..where((item) => item.id.equals(relationId))).go();
  }

  Future<void> deleteCollection(String collectionId) async {
    await db.transaction(() async {
      final characters = await (db.select(
        db.characters,
      )..where((item) => item.collectionId.equals(collectionId))).get();
      await (db.delete(db.projectNotes)..where(
            (note) =>
                note.targetType.equals('collection') &
                    note.targetId.equals(collectionId) |
                (note.targetType.equals('character') &
                    note.targetId.isIn(characters.map((item) => item.id))),
          ))
          .go();
      await (db.delete(
        db.narrativeCollections,
      )..where((item) => item.id.equals(collectionId))).go();
    });
  }

  Future<void> _touchProjectForDocument(String documentId, int now) async {
    final document = await (db.select(
      db.documents,
    )..where((item) => item.id.equals(documentId))).getSingle();
    await (db.update(db.projects)
          ..where((item) => item.id.equals(document.projectId)))
        .write(ProjectsCompanion(updatedAt: Value(now)));
  }

  static String? _cleanOptional(String? value) {
    final text = value?.trim();
    return text == null || text.isEmpty ? null : text;
  }
}
