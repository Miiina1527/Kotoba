import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editorial/data/editorial_repository.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';

void main() {
  late KotobaDatabase db;
  late ProjectRepository projects;
  late SegmentRepository segments;
  late EditorialRepository editorial;

  setUp(() {
    db = KotobaDatabase(NativeDatabase.memory());
    projects = ProjectRepository(db);
    segments = SegmentRepository(db);
    editorial = EditorialRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('modulos, propuestas y notas se guardan en su contexto', () async {
    final projectId = await projects.create(
      name: 'Proyecto editorial',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final document = await db.select(db.documents).getSingle();
    await segments.addSegments(document.id, ['A brave hero.']);
    final segment = await db.select(db.segments).getSingle();

    await editorial.setModuleEnabled(projectId, 'proposals', false);
    expect(await editorial.isModuleEnabled(projectId, 'proposals'), isFalse);
    expect(
      () => editorial.setModuleEnabled(projectId, 'unknown', true),
      throwsArgumentError,
    );

    await editorial.addProposal(
      segmentId: segment.id,
      text: 'Un héroe valiente.',
      author: 'Editora',
    );
    final proposal = await db.select(db.segmentProposals).getSingle();
    await editorial.acceptProposal(proposal.id);
    final updatedSegment = await (db.select(
      db.segments,
    )..where((item) => item.id.equals(segment.id))).getSingle();
    expect(updatedSegment.draftText, 'Un héroe valiente.');
    expect(
      (await db.select(db.segmentProposals).getSingle()).state,
      'accepted',
    );

    final noteId = await editorial.saveNote(
      projectId: projectId,
      targetType: 'segment',
      targetId: segment.id,
      body: 'Mantener el tono heroico.',
    );
    expect((await db.select(db.projectNotes).getSingle()).id, noteId);
    await expectLater(
      editorial.saveNote(
        projectId: projectId,
        targetType: 'segment',
        targetId: 'missing',
        body: 'No debe guardarse.',
      ),
      throwsStateError,
    );
  });

  test(
    'colecciones narrativas conservan alias y eliminan notas relacionadas',
    () async {
      final projectId = await projects.create(
        name: 'Proyecto narrativo',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final collectionId = await editorial.createCollection(
        name: 'Elenco',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      await editorial.linkCollection(projectId, collectionId, priority: 0);
      final characterId = await editorial.addCharacter(
        collectionId: collectionId,
        name: 'Ari',
        aliases: const ['La viajera'],
      );
      await editorial.addAlias(characterId, 'Capitana');
      final aliases = await editorial.aliasesForCharacter(characterId);
      expect(aliases.map((item) => item.alias), ['Capitana', 'La viajera']);
      await editorial.deleteAlias(aliases.first.id);
      expect(
        (await editorial.aliasesForCharacter(
          characterId,
        )).map((item) => item.alias),
        ['La viajera'],
      );

      await editorial.saveNote(
        projectId: projectId,
        targetType: 'collection',
        targetId: collectionId,
        body: 'Nota de colección.',
      );
      await editorial.saveNote(
        projectId: projectId,
        targetType: 'character',
        targetId: characterId,
        body: 'Nota del personaje.',
      );

      await editorial.deleteCollection(collectionId);
      expect(await db.select(db.narrativeCollections).get(), isEmpty);
      expect(await db.select(db.characters).get(), isEmpty);
      expect(await db.select(db.projectNotes).get(), isEmpty);
      expect(await editorial.collectionsForProject(projectId), isEmpty);
    },
  );
}
