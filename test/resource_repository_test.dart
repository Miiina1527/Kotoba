import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editorial/data/editorial_repository.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/resources/data/glossary_repository.dart';
import 'package:kotoba/features/resources/data/translation_memory_repository.dart';

void main() {
  late KotobaDatabase db;
  late ProjectRepository projects;
  late SegmentRepository segments;
  late GlossaryRepository glossaries;
  late TranslationMemoryRepository memories;

  setUp(() {
    db = KotobaDatabase(NativeDatabase.memory());
    projects = ProjectRepository(db);
    segments = SegmentRepository(db);
    glossaries = GlossaryRepository(db);
    memories = TranslationMemoryRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<(String, String)> createProjectWithSegment(String source) async {
    final projectId = await projects.create(
      name: 'Proyecto de recursos',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final document = (await db.select(db.documents).getSingle());
    await segments.addSegments(document.id, [source]);
    final segment = await db.select(db.segments).getSingle();
    return (projectId, segment.id);
  }

  test('glosario reutilizable aplica idiomas y encuentra terminos', () async {
    final project = await createProjectWithSegment('The brave hero arrives.');
    final glossaryId = await glossaries.create(
      name: 'Narrativa EN-ES',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await glossaries.addEntry(
      glossaryId: glossaryId,
      source: 'hero',
      preferredTarget: 'heroe',
      alternatives: const ['protagonista'],
      note: 'Usar en tono epico.',
    );
    await glossaries.linkToProject(
      project.$1,
      glossaryId,
      enabled: true,
      priority: 0,
    );
    final matches = await glossaries.matchingEntries(
      project.$1,
      'The brave hero arrives.',
    );
    expect(matches.single.preferredTarget, 'heroe');
    expect(matches.single.alternatives, '["protagonista"]');
    expect(
      await glossaries.matchingEntries(project.$1, 'The heroic arrival'),
      isEmpty,
    );

    final incompatible = await glossaries.create(
      name: 'Japanese',
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    await expectLater(
      glossaries.linkToProject(
        project.$1,
        incompatible,
        enabled: true,
        priority: 1,
      ),
      throwsArgumentError,
    );
  });

  test('glosario importa pares sin duplicar equivalentes exactos', () async {
    final glossaryId = await glossaries.create(
      name: 'Terminologia',
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    final rows = [
      const GlossaryImportRow(
        source: '勇者',
        preferredTarget: 'heroe',
        alternatives: ['protagonista'],
      ),
      const GlossaryImportRow(source: '勇者', preferredTarget: 'heroe'),
      const GlossaryImportRow(source: '勇者', preferredTarget: 'campeon'),
    ];
    expect(await glossaries.importEntries(glossaryId, rows), 2);
    expect(await glossaries.entries(glossaryId), hasLength(2));
  });

  test('el glosario separa palabras latinas de caracteres CJK', () async {
    final project = await createProjectWithSegment('彼女のSNSを見た');
    final glossaryId = await glossaries.create(
      name: 'Siglas',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await glossaries.addEntry(
      glossaryId: glossaryId,
      source: 'SNS',
      preferredTarget: 'red social',
    );
    await glossaries.linkToProject(
      project.$1,
      glossaryId,
      enabled: true,
      priority: 0,
    );

    expect(
      await glossaries.matchingEntries(project.$1, '彼女のSNSを見た'),
      hasLength(1),
    );
    expect(
      await glossaries.matchingEntries(project.$1, 'Ella usa SNS diariamente'),
      hasLength(1),
    );
    expect(
      await glossaries.matchingEntries(project.$1, 'SNSbackup'),
      isEmpty,
    );
    expect(
      await glossaries.matchingEntries(project.$1, 'miSNS'),
      isEmpty,
    );
  });

  test('asigna personajes solo desde colecciones del proyecto', () async {
    final project = await createProjectWithSegment('Original');
    final editorial = EditorialRepository(db);
    final collectionId = await editorial.createCollection(
      name: 'Elenco',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await editorial.linkCollection(project.$1, collectionId, priority: 0);
    final characterId = await editorial.addCharacter(
      collectionId: collectionId,
      name: 'Mika',
    );

    await editorial.setSegmentCharacters(project.$2, [characterId]);
    final linked = await (db.select(
      db.segmentCharacters,
    )..where((item) => item.segmentId.equals(project.$2))).get();
    expect(linked.map((item) => item.characterId), [characterId]);
    await expectLater(
      editorial.setSegmentCharacters(project.$2, ['not-in-this-project']),
      throwsArgumentError,
    );
  });

  test(
    'confirmacion actualiza contribucion vigente sin perder historial ni variantes',
    () async {
      final project = await createProjectWithSegment('Hello, friend');
      final memoryId = await memories.create(
        name: 'Memoria EN-ES',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      await memories.linkToProject(
        project.$1,
        memoryId,
        enabled: true,
        priority: 0,
      );
      await segments.updateDraft(project.$2, 'Hola, amigo');
      await segments.confirm(project.$2);

      var entries = await memories.entries(memoryId);
      expect(entries, hasLength(1));
      expect(entries.single.targetText, 'Hola, amigo');
      var contributions = await db.select(db.memoryContributions).get();
      expect(contributions, hasLength(1));
      expect(contributions.single.isCurrent, isTrue);

      await segments.updateDraft(project.$2, 'Que tal, amigo');
      await segments.confirm(project.$2);
      entries = await memories.entries(memoryId);
      expect(entries, hasLength(2));
      contributions =
          await (db.select(db.memoryContributions)
                ..where((item) => item.segmentId.equals(project.$2))
                ..orderBy([(item) => OrderingTerm.asc(item.contributedAt)]))
              .get();
      expect(contributions, hasLength(2));
      expect(contributions.first.isCurrent, isFalse);
      expect(contributions.last.isCurrent, isTrue);
      expect(contributions.first.targetSnapshot, 'Hola, amigo');
      expect(contributions.last.targetSnapshot, 'Que tal, amigo');
    },
  );

  test(
    'memoria deduplica pares exactos y conserva traducciones alternativas',
    () async {
      final project = await createProjectWithSegment('Good morning');
      final memoryId = await memories.create(
        name: 'Frases',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      await memories.linkToProject(
        project.$1,
        memoryId,
        enabled: true,
        priority: 0,
      );
      expect(
        await memories.importEntries(memoryId, const [
          TranslationMemoryImportRow(
            source: ' Good   morning ',
            target: 'Buenos dias',
          ),
          TranslationMemoryImportRow(
            source: 'good morning',
            target: 'Buenos dias',
          ),
          TranslationMemoryImportRow(
            source: 'good morning',
            target: 'Buen dia',
          ),
        ]),
        2,
      );

      final matches = await memories.search(
        projectId: project.$1,
        sourceText: 'good morning',
      );
      expect(matches, hasLength(2));
      expect(matches.first.similarity, 1);
      expect(matches.map((match) => match.targetText).toSet(), {
        'Buenos dias',
        'Buen dia',
      });
    },
  );
}
