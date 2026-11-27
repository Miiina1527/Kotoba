import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/projects/data/project_memory_import.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/resources/data/translation_memory_repository.dart';

void main() {
  test('importa y vincula la memoria y crea segmentos traducidos', () async {
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final id = await ProjectRepository(
      db,
    ).create(name: 'Memoria', sourceLanguage: 'ja', targetLanguage: 'es');
    final phases = <ProjectMemoryImportPhase>[];
    await importProjectMemory(
      db,
      projectId: id,
      fileName: 'm.tmx',
      rows: [
        const TranslationMemoryImportRow(source: 'こんにちは', target: 'Hola'),
        const TranslationMemoryImportRow(source: 'さようなら', target: 'Adiós'),
      ],
      onProgress: phases.add,
    );
    expect(await db.select(db.translationMemories).get(), hasLength(1));
    expect(await db.select(db.projectMemories).get(), hasLength(1));
    expect(await db.select(db.memoryEntries).get(), hasLength(2));
    final segments = await db.select(db.segments).get();
    expect(segments.map((segment) => segment.sourceText), ['こんにちは', 'さようなら']);
    expect(segments.map((segment) => segment.draftText), ['Hola', 'Adiós']);
    expect(phases, [
      ProjectMemoryImportPhase.importingMemory,
      ProjectMemoryImportPhase.creatingSegments,
    ]);
  });

  test(
    'un error de importación no deja memoria ni segmentos parciales',
    () async {
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final id = await ProjectRepository(
        db,
      ).create(name: 'Memoria', sourceLanguage: 'ja', targetLanguage: 'es');
      final rows = List.generate(
        5001,
        (i) => TranslationMemoryImportRow(
          source: 'origen $i',
          target: 'destino $i',
        ),
      );
      await expectLater(
        importProjectMemory(db, projectId: id, fileName: 'm.tmx', rows: rows),
        throwsArgumentError,
      );
      expect(await db.select(db.translationMemories).get(), isEmpty);
      expect(await db.select(db.projectMemories).get(), isEmpty);
      expect(await db.select(db.segments).get(), isEmpty);
    },
  );
}
