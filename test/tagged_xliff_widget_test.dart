import 'dart:convert';

import 'package:drift/native.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/data/tagged_xliff_repository.dart';
import 'package:kotoba/features/editor/presentation/project_workspace_page.dart';
import 'package:kotoba/features/editor/presentation/segment_editor_card.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';
import 'package:xml/xml.dart';

const xliff = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0" srcLang="en" trgLang="es">
<file id="f"><unit id="u"><originalData><data id="d">%s</data></originalData>
<segment><source>Hello <ph id="x" dataRef="d"/></source></segment></unit></file></xliff>
''';

final class _File extends PlatformFile {
  _File([String contents = xliff])
    : bytes = Uint8List.fromList(utf8.encode(contents));
  @override
  String get name => 'test.xlf';
  final Uint8List bytes;
  @override
  Future<int?> length() async => bytes.length;
  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Picker extends FilePickerPlatform {
  _Picker([this.contents = xliff]);
  final String contents;
  Uint8List? saved;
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
  }) async => [_File(contents)];

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    String? dialogTitle,
    String? initialDirectory,
    Function(FilePickerStatus)? onFileSaving,
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    saved = bytes;
    return Uri.file('test.xlf');
  }
}

void main() {
  Future<void> openProtectedImport(
    WidgetTester tester, {
    required String language,
  }) async {
    final import = language == 'es' ? 'Importar' : 'Import';
    final protected = language == 'es'
        ? 'Importar XLIFF protegido'
        : 'Import protected XLIFF';
    expect(find.text(protected), findsNothing);
    await tester.tap(find.text(import).first);
    await tester.pumpAndSettle();
    expect(find.text(protected), findsOneWidget);
    await tester.tap(find.text(protected));
    await tester.pumpAndSettle();
  }

  testWidgets('avisa en inglés si se confirma una traducción vacía', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final projectId = await ProjectRepository(
      db,
    ).create(name: 'Project', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await db.select(db.documents).getSingle();
    await TaggedXliffRepository(db).importDocument(document.id, xliff);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: projectId),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(
      find.text('An empty translation cannot be confirmed.'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  for (final language in ['es', 'en']) {
    for (final accept in [false, true]) {
      testWidgets(
        'avisa sobre texto oculto en subflujos ($language, aceptar=$accept)',
        (tester) async {
          tester.view.physicalSize = const Size(1400, 1000);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          final previous = FilePickerPlatform.instance;
          FilePickerPlatform.instance = _Picker('''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="1">
<source>Save <ph id="p"><sub>Ctrl+S</sub></ph></source>
</trans-unit></body></file></xliff>
''');
          addTearDown(() => FilePickerPlatform.instance = previous);
          final db = KotobaDatabase(NativeDatabase.memory());
          addTearDown(db.close);
          final projectId = await ProjectRepository(
            db,
          ).create(name: 'Project', sourceLanguage: 'en', targetLanguage: 'es');
          await tester.pumpWidget(
            ProviderScope(
              overrides: [databaseProvider.overrideWithValue(db)],
              child: MaterialApp(
                locale: Locale(language),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: ProjectWorkspacePage(projectId: projectId),
              ),
            ),
          );
          await tester.pumpAndSettle();
          await openProtectedImport(tester, language: language);
          await tester.tap(
            find.text(language == 'es' ? 'Elegir archivo' : 'Choose file'),
          );
          await tester.pumpAndSettle();
          expect(
            find.textContaining(
              language == 'es'
                  ? 'texto traducible que Kotoba no muestra'
                  : 'translatable text that Kotoba does not display',
            ),
            findsOneWidget,
          );
          await tester.tap(
            find.text(
              accept
                  ? (language == 'es' ? 'Continuar' : 'Continue')
                  : (language == 'es' ? 'Cancelar' : 'Cancel'),
            ),
          );
          await tester.pumpAndSettle();
          expect(await db.select(db.segments).get(), hasLength(accept ? 1 : 0));
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(seconds: 1));
        },
      );
    }

    testWidgets('avisa al rechazar XLIFF segmentado en $language', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1400, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final previous = FilePickerPlatform.instance;
      FilePickerPlatform.instance = _Picker('''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="1">
<source>Hello</source><seg-source><mrk mtype="seg" mid="1">Hello</mrk></seg-source>
</trans-unit></body></file></xliff>
''');
      addTearDown(() => FilePickerPlatform.instance = previous);
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final projectId = await ProjectRepository(
        db,
      ).create(name: 'Project', sourceLanguage: 'en', targetLanguage: 'es');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            locale: Locale(language),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ProjectWorkspacePage(projectId: projectId),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await openProtectedImport(tester, language: language);
      await tester.tap(
        find.text(language == 'es' ? 'Elegir archivo' : 'Choose file'),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining(
          language == 'es'
              ? 'segmentado con seg-source aún no es compatible'
              : 'segmented with seg-source is not yet supported',
        ),
        findsOneWidget,
      );
      expect(await db.select(db.segments).get(), isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('avisa en inglés si faltan tags al confirmar y exportar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final projectId = await ProjectRepository(
      db,
    ).create(name: 'Project', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await db.select(db.documents).getSingle();
    await TaggedXliffRepository(db).importDocument(document.id, xliff);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ThemeData(platform: TargetPlatform.windows),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: projectId),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final field = find.byWidgetPredicate(
      (widget) =>
          widget is TextField && widget.decoration?.labelText == 'Translation',
    );
    await tester.enterText(field, 'Hola');
    await tester.pump();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Tags from the source text are missing.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export protected XLIFF'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Segment 1: Tags from the source text are missing.'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('importa, inserta un tag, guarda y exporta el XLIFF original', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final oldPicker = FilePickerPlatform.instance;
    final picker = _Picker();
    FilePickerPlatform.instance = picker;
    addTearDown(() => FilePickerPlatform.instance = oldPicker);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final projectId = await ProjectRepository(
      db,
    ).create(name: 'Proyecto', sourceLanguage: 'en', targetLanguage: 'es');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ThemeData(platform: TargetPlatform.windows),
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: projectId),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await openProtectedImport(tester, language: 'es');
    await tester.tap(find.text('Elegir archivo'));
    await tester.pumpAndSettle();
    expect(find.text('Exportar XLIFF protegido'), findsOneWidget);
    final field = find.byWidgetPredicate(
      (widget) =>
          widget is TextField && widget.decoration?.labelText == 'Traducción',
    );
    expect(field, findsOneWidget);
    await tester.enterText(field, 'Hola ');
    await tester.pump();
    await tester.tap(find.widgetWithText(ActionChip, '[[KOTOBA:1]]'));
    await tester.pump();
    final controller = tester.widget<TextField>(field).controller!;
    expect(controller.text, 'Hola [[KOTOBA:1]]');
    final old = controller.value;
    await tester.enterText(field, 'Hola [[KOTOBA:2]]');
    expect(controller.value.text, old.text);
    await tester.tap(find.text('Exportar XLIFF protegido'));
    await tester.pumpAndSettle();
    expect(picker.saved, isNotNull);
    final output = XmlDocument.parse(utf8.decode(picker.saved!));
    expect(output.findAllElements('target').single.innerText, 'Hola ');
    expect(
      output
          .findAllElements('target')
          .single
          .findAllElements('ph')
          .single
          .getAttribute('dataRef'),
      'd',
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  for (final compact in [false, true]) {
    testWidgets('el editor con tags cabe en celular compacto=$compact', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final id = await ProjectRepository(
        db,
      ).create(name: 'Proyecto', sourceLanguage: 'en', targetLanguage: 'es');
      final doc = await db.select(db.documents).getSingle();
      await TaggedXliffRepository(db).importDocument(doc.id, xliff);
      final segment = await db.select(db.segments).getSingle();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            locale: const Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: SegmentEditorCard(
                  projectId: id,
                  segment: segment,
                  visibleNumber: 1,
                  showSuggestions: false,
                  onFocused: () {},
                  onDraftChanged: (_) {},
                  isSelected: false,
                  onSelected: (_) {},
                  onActiveChanged: (_, _) async {},
                  onDelete: (_) async {},
                  compact: compact,
                  taggedXliff: true,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.widgetWithText(ActionChip, '[[KOTOBA:1]]'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }
}
