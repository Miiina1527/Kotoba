import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/presentation/segment_import_dialog.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/resources/data/translation_memory_repository.dart';
import 'package:kotoba/features/resources/presentation/resource_manager_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

final class _TextFile extends PlatformFile {
  _TextFile(this.name, String text)
    : bytes = Uint8List.fromList(utf8.encode(text));
  _TextFile.raw(this.name, this.bytes);
  @override
  final String name;
  @override
  String? get path => null;
  final Uint8List bytes;
  @override
  Future<int?> length() async => bytes.length;
  @override
  Future<Uint8List> readAsBytes() async => bytes;
  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Picker extends FilePickerPlatform {
  _Picker(this.responses);
  final List<List<PlatformFile>> responses;
  final titles = <String?>[];
  @override
  Future<List<PlatformFile>> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    titles.add(dialogTitle);
    return responses.removeAt(0);
  }
}

void main() {
  testWidgets('avisa en inglés si un XLIFF no tiene unidades utilizables', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final previous = FilePickerPlatform.instance;
    FilePickerPlatform.instance = _Picker([
      [
        _TextFile(
          'empty.xlf',
          '<xliff version="1.2"><file><body/></file></xliff>',
        ),
      ],
    ]);
    addTearDown(() => FilePickerPlatform.instance = previous);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SegmentImportDialog(
            onImport: (rows, {required provenance, template}) async => '',
          ),
        ),
      ),
    );
    await tester.tap(
      find.text('Choose a TXT, CSV, TSV, XLSX, XLS or XLIFF file'),
    );
    await tester.pumpAndSettle();
    expect(
      find.textContaining('The XLIFF file contains no usable bilingual units.'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('avisa en inglés si el CSV excede el límite de columnas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final previous = FilePickerPlatform.instance;
    FilePickerPlatform.instance = _Picker([
      [_TextFile('test.csv', List.filled(129, 'x').join(','))],
    ]);
    addTearDown(() => FilePickerPlatform.instance = previous);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SegmentImportDialog(
            onImport: (rows, {required provenance, template}) async => '',
          ),
        ),
      ),
    );
    await tester.tap(
      find.text('Choose a TXT, CSV, TSV, XLSX, XLS or XLIFF file'),
    );
    await tester.pumpAndSettle();
    expect(
      find.textContaining('The file exceeds the limit of 128 columns.'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  for (final language in ['es', 'en']) {
    for (final xliff in [false, true]) {
      testWidgets('avisa al importar ${xliff ? 'XLIFF' : 'CSV'} en $language', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1200, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final previous = FilePickerPlatform.instance;
        FilePickerPlatform.instance = _Picker([
          [
            if (xliff)
              _TextFile('test.xlf', '''
<xliff version="1.2" source-language="en" target-language="fr">
<file><body><trans-unit id="1"><source>hello</source><target>bonjour</target></trans-unit></body></file>
</xliff>
''')
            else
              _TextFile('test.csv', 'source,translation\nhello,"hola'),
          ],
        ]);
        addTearDown(() => FilePickerPlatform.instance = previous);
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(language),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SegmentImportDialog(
                sourceLanguage: 'en',
                targetLanguage: 'es',
                onImport: (rows, {required provenance, template}) async => '',
              ),
            ),
          ),
        );
        await tester.tap(
          find.text(
            language == 'es'
                ? 'Elegir archivo TXT, CSV, TSV, XLSX, XLS o XLIFF'
                : 'Choose a TXT, CSV, TSV, XLSX, XLS or XLIFF file',
          ),
        );
        await tester.pumpAndSettle();
        if (xliff) {
          expect(
            find.textContaining(
              language == 'es'
                  ? 'idioma destino XLIFF (fr) no coincide'
                  : 'XLIFF target language (fr) does not match',
            ),
            findsOneWidget,
          );
          expect(
            find.textContaining(
              language == 'es'
                  ? 'etiquetas inline no se importan'
                  : 'inline tags are not imported',
            ),
            findsOneWidget,
          );
        } else {
          expect(
            find.textContaining(
              language == 'es'
                  ? 'Hay una comilla sin cerrar'
                  : 'A quote was not closed',
            ),
            findsOneWidget,
          );
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
      });
    }
  }

  testWidgets('avisa en inglés sobre pérdida de tags al importar TMX', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final previous = FilePickerPlatform.instance;
    final picker = _Picker([
      [
        _TextFile('memory.tmx', '''
<tmx version="1.4"><header srclang="en"/><body><tu>
<tuv xml:lang="en"><seg>Hello <ph>&lt;b&gt;</ph></seg></tuv>
<tuv xml:lang="es"><seg>Hola <ph>&lt;b&gt;</ph></seg></tuv>
</tu></body></tmx>
'''),
      ],
    ]);
    FilePickerPlatform.instance = picker;
    addTearDown(() => FilePickerPlatform.instance = previous);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final project = await ProjectRepository(
      db,
    ).create(name: 'Test', sourceLanguage: 'en', targetLanguage: 'es');
    final repo = TranslationMemoryRepository(db);
    final id = await repo.create(
      name: 'Test memory',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ResourceManagerDialog(
              projectId: project,
              sourceLanguage: 'en',
              targetLanguage: 'es',
              embedded: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Memories'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Test memory'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Import'));
    await tester.pumpAndSettle();
    expect(picker.titles, ['Import translation resource']);
    expect(find.text('Confirm import'), findsOneWidget);
    expect(find.textContaining('inline tags were detected'), findsOneWidget);
    expect(find.textContaining('not retained or protected'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await repo.entries(id), isEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('importa dos TXT revisados desde la memoria del proyecto', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final previous = FilePickerPlatform.instance;
    final picker = _Picker([
      [_TextFile('en.txt', 'Hello\nBye')],
      [_TextFile('es.txt', 'Hola\nAdiós')],
    ]);
    FilePickerPlatform.instance = picker;
    addTearDown(() => FilePickerPlatform.instance = previous);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final project = await ProjectRepository(
      db,
    ).create(name: 'Proyecto', sourceLanguage: 'en', targetLanguage: 'es');
    final repository = TranslationMemoryRepository(db);
    final id = await repository.create(
      name: 'Memoria de prueba',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ResourceManagerDialog(
              projectId: project,
              sourceLanguage: 'en',
              targetLanguage: 'es',
              embedded: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Memorias'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Memoria de prueba'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Alinear documentos TXT/DOCX/PDF'));
    for (
      var i = 0;
      i < 80 && find.text('Alinear documentos').evaluate().isEmpty;
      i++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(picker.titles, [
      'Selecciona el documento original (en)',
      'Selecciona el documento traducido (es)',
    ]);
    await tester.tap(find.text('Par 1 revisado'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Par 2 revisado'));
    await tester.tap(find.text('Par 2 revisado'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Importar pares revisados'));
    await tester.pumpAndSettle();
    final entries = await repository.entries(id);
    expect(entries.map((e) => (e.sourceText, e.targetText)), [
      ('Bye', 'Adiós'),
      ('Hello', 'Hola'),
    ]);
    await repository.linkToProject(project, id, enabled: true, priority: 0);
    final matches = await tester.runAsync(
      () => repository.search(projectId: project, sourceText: 'Hello'),
    );
    expect(matches!.first.targetText, 'Hola');
    expect(find.textContaining('Se agregaron 2 pares nuevos'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('avisa antes de alinear DOCX y cancelar no guarda', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final old = FilePickerPlatform.instance;
    final xml = utf8.encode(
      '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:p><w:r><w:t>Hello</w:t></w:r></w:p></w:body></w:document>',
    );
    final bytes = Uint8List.fromList(
      ZipEncoder().encode(
        Archive()..addFile(ArchiveFile('word/document.xml', xml.length, xml)),
      ),
    );
    FilePickerPlatform.instance = _Picker([
      [_TextFile.raw('original.docx', bytes)],
      [_TextFile('translated.txt', 'Hola')],
      [_TextFile.raw('original.docx', bytes)],
      [_TextFile('translated.txt', 'Hola')],
    ]);
    addTearDown(() => FilePickerPlatform.instance = old);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final project = await ProjectRepository(
      db,
    ).create(name: 'Proyecto', sourceLanguage: 'en', targetLanguage: 'es');
    final repo = TranslationMemoryRepository(db);
    final id = await repo.create(
      name: 'Memoria',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ResourceManagerDialog(
              projectId: project,
              sourceLanguage: 'en',
              targetLanguage: 'es',
              embedded: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Memorias'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Memoria'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Alinear documentos TXT/DOCX/PDF'));
    await tester.pump();
    for (
      var i = 0;
      i < 80 && find.text('Limitaciones de extracción').evaluate().isEmpty;
      i++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('Limitaciones de extracción'), findsOneWidget);
    expect(find.textContaining('cuadros de texto'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(await repo.entries(id), isEmpty);
    await tester.tap(find.text('Alinear documentos TXT/DOCX/PDF'));
    await tester.pump();
    for (
      var i = 0;
      i < 80 && find.text('Limitaciones de extracción').evaluate().isEmpty;
      i++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revisar alineación'));
    await tester.pumpAndSettle();
    expect(find.text('Hello'), findsOneWidget);
    expect(find.text('Hola'), findsOneWidget);
    await tester.tap(find.text('Par 1 revisado'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Importar pares revisados'));
    await tester.pumpAndSettle();
    final entry = (await repo.entries(id)).single;
    expect((entry.sourceText, entry.targetText), ('Hello', 'Hola'));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });
}
