import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/data/tagged_xliff_repository.dart';
import 'package:kotoba/features/projects/data/project_backup_repository.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:xml/xml.dart';

const xliff = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0" srcLang="en" trgLang="es">
<file id="f"><unit id="u"><notes><note>Context</note></notes>
<originalData><data id="b">&lt;b&gt;</data><data id="e">&lt;/b&gt;</data></originalData>
<segment id="s"><source>Hello <pc id="1" dataRefStart="b" dataRefEnd="e">world</pc>!</source></segment>
<segment id="s2"><source>Plain</source><target>Texto</target></segment>
</unit><unit id="locked" translate="no"><segment><source>Keep</source></segment></unit></file></xliff>
''';

void main() {
  late KotobaDatabase db;
  late String documentId;
  late TaggedXliffRepository tagged;
  late SegmentRepository segments;
  setUp(() async {
    db = KotobaDatabase(NativeDatabase.memory());
    await ProjectRepository(
      db,
    ).create(name: 'Proyecto', sourceLanguage: 'en', targetLanguage: 'es');
    documentId = (await db.select(db.documents).getSingle()).id;
    tagged = TaggedXliffRepository(db);
    segments = SegmentRepository(db);
  });
  tearDown(() => db.close());

  test(
    'importa, guarda y exporta el original con traducciones validadas',
    () async {
      expect(await tagged.importDocument(documentId, xliff), 2);
      final rows = await (db.select(
        db.segments,
      )..orderBy([(row) => OrderingTerm.asc(row.position)])).get();
      expect(rows.first.sourceText, 'Hello [[KOTOBA:1]]world[[KOTOBA:1:end]]!');
      await segments.updateDraft(rows.first.id, 'Hola mundo');
      await expectLater(segments.confirm(rows.first.id), throwsFormatException);
      await expectLater(
        tagged.exportDocument(documentId),
        throwsFormatException,
      );
      await segments.updateDraft(
        rows.first.id,
        'Hola [[KOTOBA:1]]mundo[[KOTOBA:1:end]]!',
      );
      await segments.confirm(rows.first.id);
      final result = XmlDocument.parse(await tagged.exportDocument(documentId));
      final unit = result.findAllElements('unit').first;
      expect(unit.findAllElements('note').single.innerText, 'Context');
      expect(unit.findAllElements('data'), hasLength(2));
      final target = unit.findAllElements('target').first;
      expect(target.innerText, 'Hola mundo!');
      expect(
        target.findAllElements('pc').single.getAttribute('dataRefStart'),
        'b',
      );
      expect(
        result.findAllElements('unit').last.findAllElements('target'),
        isEmpty,
      );
      expect(await db.select(db.memoryEntries).get(), isEmpty);
      expect(jsonDecode(rows.first.metadata)['xliffSegment'], 0);
    },
  );

  test(
    'impide cambios de estructura y detectar pérdida o duplicación de vínculos',
    () async {
      await tagged.importDocument(documentId, xliff);
      final rows = await db.select(db.segments).get();
      await expectLater(
        segments.addSegments(documentId, ['nuevo']),
        throwsStateError,
      );
      await expectLater(
        segments.splitSegment(rows.first.id, ['a', 'b']),
        throwsStateError,
      );
      await expectLater(
        segments.mergeSegments(rows.map((s) => s.id).toList()),
        throwsStateError,
      );
      await expectLater(
        segments.setSegmentActive(rows.first.id, false),
        throwsStateError,
      );
      await expectLater(
        segments.deleteSegmentPermanently(rows.first.id),
        throwsStateError,
      );
      await expectLater(
        segments.undoLastOperation(documentId),
        throwsStateError,
      );
      await (db.update(db.segments)..where((s) => s.id.equals(rows.last.id)))
          .write(SegmentsCompanion(metadata: Value(rows.first.metadata)));
      await expectLater(tagged.exportDocument(documentId), throwsStateError);
    },
  );

  test(
    'rechaza idiomas y archivos incompatibles sin guardar parcialmente',
    () async {
      await expectLater(
        tagged.importDocument(
          documentId,
          xliff.replaceFirst('trgLang="es"', 'trgLang="fr"'),
        ),
        throwsFormatException,
      );
      await expectLater(
        tagged.importDocument(documentId, xliff.replaceFirst('<pc ', '<sc ')),
        throwsA(anything),
      );
      expect(await db.select(db.segments).get(), isEmpty);
      expect((await db.select(db.documents).getSingle()).taggedXliff, isNull);
      await segments.addSegments(documentId, ['existente']);
      await expectLater(
        tagged.importDocument(documentId, xliff),
        throwsStateError,
      );
      expect((await db.select(db.documents).getSingle()).taggedXliff, isNull);
    },
  );

  test('respalda y restaura el XML y permite seguir exportando', () async {
    await tagged.importDocument(documentId, xliff);
    final row = (await db.select(db.segments).get()).first;
    await segments.updateDraft(
      row.id,
      'Hola [[KOTOBA:1]]mundo[[KOTOBA:1:end]]',
    );
    final directory = await Directory.systemTemp.createTemp('kotoba-tagged-');
    addTearDown(() => directory.delete(recursive: true));
    final backup = await ProjectBackupRepository(
      db,
      supportDirectory: () async => directory,
    ).createBackup();
    final restored = KotobaDatabase(NativeDatabase.memory());
    addTearDown(restored.close);
    await ProjectBackupRepository(
      restored,
      supportDirectory: () async => directory,
    ).restoreBackup(backup);
    expect(
      (await restored.select(restored.documents).getSingle()).taggedXliff,
      xliff,
    );
    final output = await TaggedXliffRepository(
      restored,
    ).exportDocument(documentId);
    expect(
      XmlDocument.parse(output).findAllElements('pc').last.innerText,
      'mundo',
    );
  });
}
