import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:excel_community/excel_community.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/domain/segment_file_parser.dart';
import 'package:kotoba/features/editor/domain/segment_import_model.dart';
import 'package:kotoba/features/editor/domain/segment_status.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';

void main() {
  late KotobaDatabase db;
  late ProjectRepository projects;
  late SegmentRepository segments;

  setUp(() {
    db = KotobaDatabase(NativeDatabase.memory());
    projects = ProjectRepository(db);
    segments = SegmentRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<(String, String, String)> createExample() async {
    final projectId = await projects.create(
      name: 'Novela de prueba',
      sourceLanguage: 'ja',
      targetLanguage: 'es-MX',
    );
    final docs = await (db.select(db.documents)).get();
    final documentId = docs.single.id;
    await segments.addSegments(documentId, ['こんにちは', 'またね']);
    final items = await (db.select(db.segments)).get();
    return (projectId, documentId, items.first.id);
  }

  test('crear proyecto crea su documento inicial', () async {
    final projectId = await projects.create(
      name: 'Kotoba test',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final docs = await db.select(db.documents).get();
    expect(docs, hasLength(1));
    expect(docs.single.projectId, projectId);
    expect(docs.single.title, 'Documento 1');
  });

  test('crear proyecto acepta idiomas personalizados Unicode', () async {
    final projectId = await projects.create(
      name: 'Proyecto con idioma libre',
      sourceLanguage: '沖縄語',
      targetLanguage: 'náhuatl',
    );

    final project = await (db.select(
      db.projects,
    )..where((item) => item.id.equals(projectId))).getSingle();
    expect(project.sourceLanguage, '沖縄語');
    expect(project.targetLanguage, 'náhuatl');
    await expectLater(
      projects.create(
        name: 'Idiomas iguales',
        sourceLanguage: '沖縄語',
        targetLanguage: ' 沖縄語 ',
      ),
      throwsArgumentError,
    );
  });

  test('agregar segmentos conserva orden y textos multilingues', () async {
    final example = await createExample();
    final documentId = example.$2;
    final result =
        await (db.select(db.segments)
              ..where((s) => s.documentId.equals(documentId))
              ..orderBy([(s) => OrderingTerm.asc(s.position)]))
            .get();
    expect(result.map((s) => s.sourceText).toList(), ['こんにちは', 'またね']);
    expect(
      result.map((s) => s.status),
      everyElement(SegmentStatus.pending.value),
    );
    expect(
      result.map((s) => jsonDecode(s.metadata)),
      everyElement({'importedColumns': <String>[]}),
    );
  });

  test(
    'importa metadatos editoriales y vincula personajes al segmento',
    () async {
      final example = await createExample();
      await segments.importSegments(example.$2, const [
        SegmentImportRow(
          source: '原文',
          translation: 'Traducción',
          metadata: {
            'volume': '2',
            'chapter': '5',
            'page': '12',
            'bubble': '3',
          },
          proposals: [(text: 'Alternativa', author: 'Mika')],
          notes: ['Revisar el tono'],
          character: 'Yuki',
          importedColumns: ['原文', 'Traducción', '12'],
        ),
      ], provenance: 'file:editorial.csv');

      final segment = (await db.select(db.segments).get()).last;
      final metadata = jsonDecode(segment.metadata) as Map<String, dynamic>;
      expect(metadata['page'], '12');
      expect(metadata['volume'], '2');
      expect(metadata['chapter'], '5');
      expect(metadata['bubble'], '3');
      expect(metadata['importedColumns'], ['原文', 'Traducción', '12']);

      final proposal = await (db.select(
        db.segmentProposals,
      )..where((item) => item.segmentId.equals(segment.id))).getSingle();
      expect(proposal.proposalText, 'Alternativa');
      expect(proposal.author, 'Mika');
      final note = await (db.select(
        db.projectNotes,
      )..where((item) => item.targetId.equals(segment.id))).getSingle();
      expect(note.body, 'Revisar el tono');
      final characterLink = await (db.select(
        db.segmentCharacters,
      )..where((item) => item.segmentId.equals(segment.id))).getSingle();
      final character =
          await (db.select(db.characters)
                ..where((item) => item.id.equals(characterLink.characterId)))
              .getSingle();
      expect(character.name, 'Yuki');
    },
  );

  test('importacion se puede deshacer sin borrar segmentos previos', () async {
    final example = await createExample();
    final documentId = example.$2;
    await segments.importSegments(documentId, const [
      SegmentImportRow(source: 'Texto nuevo', translation: 'New text'),
    ], provenance: 'file:sample.csv');

    final imported =
        await (db.select(db.segments)
              ..where((segment) => segment.documentId.equals(documentId))
              ..orderBy([(segment) => OrderingTerm.asc(segment.position)]))
            .get();
    expect(imported.last.sourceText, 'Texto nuevo');
    expect(imported.last.draftText, 'New text');
    expect(imported.last.provenance, 'file:sample.csv');

    expect(await segments.undoLastOperation(documentId), 'import');
    final active =
        await (db.select(db.segments)
              ..where(
                (segment) =>
                    segment.documentId.equals(documentId) &
                    segment.isActive.equals(true),
              )
              ..orderBy([(segment) => OrderingTerm.asc(segment.position)]))
            .get();
    expect(active.map((segment) => segment.sourceText), ['こんにちは', 'またね']);
  });

  test('cancelar importacion por lotes revierte toda la transaccion', () async {
    final example = await createExample();
    final before = await (db.select(
      db.segments,
    )..where((item) => item.documentId.equals(example.$2))).get();
    final operationIdsBefore =
        (await (db.select(db.segmentOperations)..where(
                  (operation) => operation.documentId.equals(example.$2),
                ))
                .get())
            .map((operation) => operation.id)
            .toSet();
    Stream<SegmentImportRow> cancelledRows() async* {
      for (var index = 0; index < 300; index++) {
        yield SegmentImportRow(source: 'Importado $index');
      }
      throw const SegmentImportCancelled();
    }

    await expectLater(
      segments.importSegmentsStream(
        example.$2,
        cancelledRows(),
        provenance: 'file:cancelled.csv',
      ),
      throwsA(isA<SegmentImportCancelled>()),
    );

    final after = await (db.select(
      db.segments,
    )..where((item) => item.documentId.equals(example.$2))).get();
    expect(after.map((item) => item.id), before.map((item) => item.id));
    final operationIdsAfter =
        (await (db.select(db.segmentOperations)..where(
                  (operation) => operation.documentId.equals(example.$2),
                ))
                .get())
            .map((operation) => operation.id)
            .toSet();
    expect(operationIdsAfter, operationIdsBefore);
  });

  test('ignorar un segmento es reversible y conserva su posicion', () async {
    final example = await createExample();
    final documentId = example.$2;
    final firstId = example.$3;

    await segments.setSegmentActive(firstId, false);
    final active =
        await (db.select(db.segments)..where(
              (item) =>
                  item.documentId.equals(documentId) &
                  item.isActive.equals(true),
            ))
            .get();
    expect(active.map((item) => item.sourceText), ['またね']);

    await segments.setSegmentActive(firstId, true);
    final restored =
        await (db.select(db.segments)
              ..where(
                (item) =>
                    item.documentId.equals(documentId) &
                    item.isActive.equals(true),
              )
              ..orderBy([(item) => OrderingTerm.asc(item.position)]))
            .get();
    expect(restored.map((item) => item.sourceText), ['こんにちは', 'またね']);
    expect(restored.map((item) => item.position), [0, 1]);
  });

  test(
    'eliminacion permanente limpia datos editoriales e invalida deshacer',
    () async {
      final example = await createExample();
      final documentId = example.$2;
      await segments.importSegments(documentId, const [
        SegmentImportRow(
          source: 'Texto para eliminar',
          translation: 'Translation',
          proposals: [(text: 'Alternative', author: 'Editor')],
          notes: ['Nota vinculada'],
        ),
      ], provenance: 'file:delete-test.csv');
      final segment =
          await (db.select(
                db.segments,
              )..where((item) => item.sourceText.equals('Texto para eliminar')))
              .getSingle();
      await segments.confirm(segment.id);
      expect(await segments.history(segment.id), hasLength(1));
      expect(
        await (db.select(
          db.segmentProposals,
        )..where((item) => item.segmentId.equals(segment.id))).get(),
        hasLength(1),
      );
      expect(
        await (db.select(
          db.projectNotes,
        )..where((item) => item.targetId.equals(segment.id))).get(),
        hasLength(1),
      );

      await segments.deleteSegmentPermanently(segment.id);

      expect(
        await (db.select(
          db.segments,
        )..where((item) => item.id.equals(segment.id))).get(),
        isEmpty,
      );
      expect(await segments.history(segment.id), isEmpty);
      expect(
        await (db.select(
          db.segmentProposals,
        )..where((item) => item.segmentId.equals(segment.id))).get(),
        isEmpty,
      );
      expect(
        await (db.select(
          db.projectNotes,
        )..where((item) => item.targetId.equals(segment.id))).get(),
        isEmpty,
      );
      final operations = await (db.select(
        db.segmentOperations,
      )..where((item) => item.documentId.equals(documentId))).get();
      expect(operations, isNotEmpty);
      expect(
        operations.every((operation) => operation.undoneAt != null),
        isTrue,
      );
      await expectLater(
        segments.undoLastOperation(documentId),
        throwsStateError,
      );
    },
  );

  test(
    'fusiona segmentos no contiguos sin alterar el orden restante',
    () async {
      final projectId = await projects.create(
        name: 'Fusión OCR',
        sourceLanguage: 'ja',
        targetLanguage: 'es',
      );
      final documentId = (await (db.select(
        db.documents,
      )..where((item) => item.projectId.equals(projectId))).getSingle()).id;
      await segments.addSegments(documentId, [
        'Primero',
        'Intermedio',
        'Último',
      ]);
      final original =
          await (db.select(db.segments)
                ..where((item) => item.documentId.equals(documentId))
                ..orderBy([(item) => OrderingTerm.asc(item.position)]))
              .get();

      await segments.mergeSegments([original.first.id, original.last.id]);

      final active =
          await (db.select(db.segments)
                ..where(
                  (item) =>
                      item.documentId.equals(documentId) &
                      item.isActive.equals(true),
                )
                ..orderBy([(item) => OrderingTerm.asc(item.position)]))
              .get();
      expect(active.map((item) => item.sourceText), [
        'Primero\nÚltimo',
        'Intermedio',
      ]);
      expect(active.first.provenance, contains('merge:'));
    },
  );

  test(
    'dividir y fusionar conserva procedencia e historial al deshacer',
    () async {
      final example = await createExample();
      final documentId = example.$2;
      final originalId = example.$3;
      final orderedSegments =
          await (db.select(db.segments)
                ..where((s) => s.documentId.equals(documentId))
                ..orderBy([(s) => OrderingTerm.asc(s.position)]))
              .get();
      final secondId = orderedSegments.last.id;
      await (db.update(
        db.segments,
      )..where((s) => s.id.equals(originalId))).write(
        const SegmentsCompanion(metadata: Value('{"page":1,"chapter":"1"}')),
      );
      await (db.update(db.segments)..where((s) => s.id.equals(secondId))).write(
        const SegmentsCompanion(metadata: Value('{"page":2,"chapter":"1"}')),
      );
      await segments.updateDraft(originalId, 'Hello');
      await segments.confirm(originalId);

      await segments.splitSegment(originalId, ['こん', 'にちは']);
      var active =
          await (db.select(db.segments)
                ..where(
                  (segment) =>
                      segment.documentId.equals(documentId) &
                      segment.isActive.equals(true),
                )
                ..orderBy([(segment) => OrderingTerm.asc(segment.position)]))
              .get();
      expect(active.map((segment) => segment.sourceText), ['こん', 'にちは', 'またね']);
      expect(active.first.provenance, 'split:$originalId');
      expect(active.take(2).map((segment) => segment.metadata), [
        '{"page":1,"chapter":"1"}',
        '{"page":1,"chapter":"1"}',
      ]);

      await segments.undoLastOperation(documentId);
      active =
          await (db.select(db.segments)
                ..where(
                  (segment) =>
                      segment.documentId.equals(documentId) &
                      segment.isActive.equals(true),
                )
                ..orderBy([(segment) => OrderingTerm.asc(segment.position)]))
              .get();
      expect(active.map((segment) => segment.sourceText), ['こんにちは', 'またね']);
      expect(await segments.history(originalId), hasLength(1));

      await segments.mergeSegments(
        active.map((segment) => segment.id).toList(),
      );
      final merged =
          await (db.select(db.segments)..where(
                (segment) =>
                    segment.documentId.equals(documentId) &
                    segment.isActive.equals(true),
              ))
              .getSingle();
      expect(merged.sourceText, 'こんにちは\nまたね');
      expect(merged.provenance, contains('merge:'));
      expect(jsonDecode(merged.metadata), {
        'page': [1, 2],
        'chapter': '1',
      });
      await segments.undoLastOperation(documentId);
      active =
          await (db.select(db.segments)
                ..where(
                  (segment) =>
                      segment.documentId.equals(documentId) &
                      segment.isActive.equals(true),
                )
                ..orderBy([(segment) => OrderingTerm.asc(segment.position)]))
              .get();
      expect(active.map((segment) => segment.sourceText), ['こんにちは', 'またね']);
      expect(await segments.history(originalId), hasLength(1));
    },
  );

  test('reversion rechaza descartar cambios hechos tras importar', () async {
    final example = await createExample();
    final documentId = example.$2;
    await segments.importSegments(documentId, const [
      SegmentImportRow(source: 'Texto importado'),
    ], provenance: 'file:sample.txt');
    final imported =
        await (db.select(db.segments)
              ..where(
                (segment) =>
                    segment.documentId.equals(documentId) &
                    segment.isActive.equals(true),
              )
              ..orderBy([(segment) => OrderingTerm.desc(segment.position)])
              ..limit(1))
            .getSingle();
    await segments.updateDraft(imported.id, 'Traduccion protegida');
    await expectLater(segments.undoLastOperation(documentId), throwsStateError);
    final stillActive = await (db.select(
      db.segments,
    )..where((segment) => segment.id.equals(imported.id))).getSingle();
    expect(stillActive.isActive, isTrue);
  });

  test(
    'parser CSV respeta comillas y multilineas y reporta filas imperfectas',
    () {
      final result = SegmentFileParser.parse(
        'scene.csv',
        'original,translation\r\n'
            '"Hola, mundo","Hola ""mundo"""\r\n'
            '"Linea uno\nlinea dos",Salut\r\n'
            'fila incompleta\r\n',
      );
      expect(result.rows[1], ['Hola, mundo', 'Hola "mundo"']);
      expect(result.rows[2], ['Linea uno\nlinea dos', 'Salut']);
      expect(result.rows[3], ['fila incompleta', '']);
      expect(result.warnings, isNotEmpty);
    },
  );

  test(
    'parser CSV en streaming preserva UTF-8 y comillas entre chunks',
    () async {
      final bytes = utf8.encode(
        'original,translation\r\n'
        '"彼女のSNS","Hola ""mundo"""\r\n'
        '"Linea uno\nlinea dos",Salut\r\n',
      );
      final chunks = bytes.map((byte) => [byte]);
      final rows = await SegmentFileParser.streamDelimited(
        Stream<List<int>>.fromIterable(chunks),
        ',',
      ).toList();

      expect(rows, [
        ['original', 'translation'],
        ['彼女のSNS', 'Hola "mundo"'],
        ['Linea uno\nlinea dos', 'Salut'],
      ]);
    },
  );

  test(
    'preview del archivo CSV conserva solo encabezado y filas de muestra',
    () async {
      final directory = await Directory.systemTemp.createTemp('kotoba_csv_');
      try {
        final file = File(
          '${directory.path}${Platform.pathSeparator}large.csv',
        );
        await file.writeAsString(
          'source,target\n'
          '${List<String>.generate(100, (index) => 'source $index,target $index').join('\n')}',
        );

        final preview = await SegmentFileParser.previewFile(
          'large.csv',
          file.path,
        );

        expect(preview.rows, hasLength(6));
        expect(preview.totalRows, 101);
        expect(preview.hasMoreRows, isTrue);
        expect(preview.rows.first, ['source', 'target']);
      } finally {
        await directory.delete(recursive: true);
      }
    },
  );

  test('parser CSV acepta más de 5000 filas para guiones extensos', () {
    final csv = List<String>.generate(
      6001,
      (index) => 'Texto $index',
    ).join('\n');

    final result = SegmentFileParser.parse('large.txt', csv);

    expect(result.rows, hasLength(6001));
    expect(result.rows.first, ['Texto 0']);
    expect(result.rows.last, ['Texto 6000']);
  });

  test(
    'parser CSV en streaming procesa 25000 filas con buffer acotado',
    () async {
      final chunks = Stream<List<int>>.fromIterable(
        List<List<int>>.generate(
          SegmentFileParser.maxRows,
          (index) => utf8.encode('source $index,target $index\n'),
        ),
      );

      final rows = await SegmentFileParser.streamDelimited(chunks, ',').length;

      expect(rows, SegmentFileParser.maxRows);
    },
  );

  test('repositorio importa 25000 filas por lotes en una operación', () async {
    final example = await createExample();
    Stream<SegmentImportRow> rows() async* {
      for (var index = 0; index < 25000; index++) {
        yield SegmentImportRow(source: 'Texto $index');
      }
    }

    await segments.importSegmentsStream(
      example.$2,
      rows(),
      provenance: 'file:performance.csv',
    );

    final imported = await (db.select(
      db.segments,
    )..where((item) => item.documentId.equals(example.$2))).get();
    expect(imported, hasLength(25002));
  });

  test('parser Excel lee hojas múltiples y más de 15 columnas', () {
    final workbook = Excel.createExcel();
    final script = workbook['Guion'];
    for (var column = 0; column < 16; column++) {
      script.updateCell(
        CellIndex.indexByColumnRow(columnIndex: column, rowIndex: 0),
        TextCellValue('Columna ${column + 1}'),
      );
      script.updateCell(
        CellIndex.indexByColumnRow(columnIndex: column, rowIndex: 1),
        TextCellValue('Dato ${column + 1}'),
      );
    }
    workbook['Otra hoja'].updateCell(
      CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
      TextCellValue('other'),
    );

    final bytes = workbook.save();
    expect(bytes, isNotNull);
    final firstSheet = SegmentFileParser.parseWorkbook('guion.xlsx', bytes!);
    expect(firstSheet.sheetNames, containsAll(['Guion', 'Otra hoja']));
    expect(firstSheet.sheetName, 'Guion');

    final scriptSheet = SegmentFileParser.parseWorkbook(
      'guion.xlsx',
      bytes,
      sheetName: 'Guion',
    );
    expect(scriptSheet.columnCount, 16);
    expect(scriptSheet.rows, hasLength(2));
    expect(scriptSheet.rows.first.last, 'Columna 16');
    expect(scriptSheet.rows.last.first, 'Dato 1');
  });

  test('parser Excel aplica el límite de columnas de importación', () {
    final workbook = Excel.createExcel();
    final sheet = workbook['Ancha'];
    sheet.updateCell(
      CellIndex.indexByColumnRow(columnIndex: 128, rowIndex: 0),
      TextCellValue('fuera de límite'),
    );

    expect(
      () => SegmentFileParser.parseWorkbook('ancha.xlsx', workbook.save()!),
      throwsFormatException,
    );
  });

  test('borrador -> confirmado -> revisado', () async {
    final id = (await createExample()).$3;
    await segments.updateDraft(id, 'Hola');
    var segment = await (db.select(
      db.segments,
    )..where((s) => s.id.equals(id))).getSingle();
    expect(segment.status, SegmentStatus.inProgress.value);
    await segments.confirm(id);
    segment = await (db.select(
      db.segments,
    )..where((s) => s.id.equals(id))).getSingle();
    expect(segment.status, SegmentStatus.translated.value);
    expect(segment.confirmedVersionId, isNotNull);
    await segments.review(id, reviewer: 'QA');
    segment = await (db.select(
      db.segments,
    )..where((s) => s.id.equals(id))).getSingle();
    expect(segment.status, SegmentStatus.reviewed.value);
    final reviews = await db.select(db.reviews).get();
    expect(reviews, hasLength(1));
    expect(reviews.single.reviewer, 'QA');
  });

  test('editar un revisado invalida su estado sin perder historial', () async {
    final id = (await createExample()).$3;
    await segments.updateDraft(id, 'Hola');
    await segments.confirm(id);
    await segments.review(id);
    await segments.updateDraft(id, 'Buenos dias');
    var segment = await (db.select(
      db.segments,
    )..where((s) => s.id.equals(id))).getSingle();
    expect(segment.status, SegmentStatus.inProgress.value);
    expect(await segments.history(id), hasLength(1));
    await segments.confirm(id);
    segment = await (db.select(
      db.segments,
    )..where((s) => s.id.equals(id))).getSingle();
    expect(segment.status, SegmentStatus.translated.value);
    final versions = await segments.history(id);
    expect(versions, hasLength(2));
    expect(versions.first.targetText, 'Buenos dias');
    expect(versions.last.targetText, 'Hola');
    expect(await db.select(db.reviews).get(), hasLength(1));
  });

  test('reconfirmar una traduccion intacta no duplica versiones', () async {
    final id = (await createExample()).$3;
    await segments.updateDraft(id, 'Hola');
    await segments.confirm(id);
    await segments.confirm(id);
    expect(await segments.history(id), hasLength(1));
  });

  test('no permite confirmar vacio ni revisar sin confirmacion', () async {
    final id = (await createExample()).$3;
    await expectLater(segments.confirm(id), throwsStateError);
    await expectLater(segments.review(id), throwsStateError);
    expect(await segments.history(id), isEmpty);
  });

  test(
    'eliminar proyecto borra sus hijos locales con claves foraneas',
    () async {
      final example = await createExample();
      final projectId = example.$1;
      final id = example.$3;
      await segments.updateDraft(id, 'Hola');
      await segments.confirm(id);
      await projects.delete(projectId);
      expect(await db.select(db.projects).get(), isEmpty);
      expect(await db.select(db.documents).get(), isEmpty);
      expect(await db.select(db.segments).get(), isEmpty);
      expect(await db.select(db.translationVersions).get(), isEmpty);
    },
  );
}
