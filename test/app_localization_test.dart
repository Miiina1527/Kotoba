import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/app/kotoba_app.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/core/widgets/import_progress.dart';
import 'package:kotoba/features/editor/presentation/create_document_dialog.dart';
import 'package:kotoba/features/editor/presentation/add_segments_dialog.dart';
import 'package:kotoba/features/editor/presentation/review_segment_dialog.dart';
import 'package:kotoba/features/editor/presentation/script_export_dialog.dart';
import 'package:kotoba/features/editor/presentation/segment_import_dialog.dart';
import 'package:kotoba/features/editorial/presentation/project_notes_dialog.dart';
import 'package:kotoba/features/editorial/data/editorial_repository.dart';
import 'package:kotoba/features/editorial/presentation/project_tools_dialog.dart';
import 'package:kotoba/features/editorial/presentation/segment_proposals_dialog.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/domain/xliff_problem.dart';
import 'package:kotoba/features/editor/presentation/xliff_error_localization.dart';
import 'package:kotoba/features/editor/presentation/segment_editor_card.dart';
import 'package:kotoba/features/editor/presentation/segment_editorial_badges.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/projects/data/project_problem.dart';
import 'package:kotoba/features/projects/presentation/project_error_localization.dart';
import 'package:kotoba/features/projects/data/backup_problem.dart';
import 'package:kotoba/features/projects/data/project_backup_repository.dart';
import 'package:kotoba/features/projects/presentation/create_project_dialog.dart';
import 'package:kotoba/features/resources/presentation/parallel_alignment_dialog.dart';
import 'package:kotoba/features/resources/presentation/resource_manager_dialog.dart';
import 'package:kotoba/features/visual/presentation/visual_ocr_review_dialog.dart';
import 'package:kotoba/features/visual/data/visual_problem.dart';
import 'package:kotoba/features/visual/data/web_ocr_error.dart';
import 'package:kotoba/features/visual/presentation/visual_import_localization.dart';
import 'package:kotoba/l10n/app_locale_store.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MissingVisualBackup extends ProjectBackupRepository {
  _MissingVisualBackup(super.db);

  @override
  Future<Uint8List> createBackup() async =>
      throw const BackupFileSystemException(
        BackupProblemKind.missingVisual,
        'Falta un archivo visual; no se puede respaldar sin perder datos.',
        'page.png',
      );
}

void main() {
  test('localiza idiomas no disponibles para OCR web', () {
    const error = WebOcrLanguageError('xx');
    expect(
      localizeVisualError(lookupAppLocalizations(const Locale('es')), error),
      contains('no admite el idioma de origen: xx'),
    );
    expect(
      localizeVisualError(lookupAppLocalizations(const Locale('en')), error),
      contains('does not support the source language: xx'),
    );
  });

  test('localiza errores de proyecto y conserva ambos errores de limpieza', () {
    final strings = lookupAppLocalizations(const Locale('en'));
    expect(
      localizeProjectError(
        strings,
        ProjectArgumentError(
          ProjectProblemKind.languagesMustDiffer,
          'original',
        ),
      ),
      'The source and target languages must differ.',
    );
    final error = VisualCleanupError(
      const VisualFormatException(
        VisualProblemKind.invalidImage,
        'original',
        value: 'page.png',
      ),
      StateError('disk locked'),
    );
    final message = localizeVisualError(strings, error);
    expect(message, contains('page.png'));
    expect(message, contains('disk locked'));
    expect(message, contains('local cleanup failed'));
  });

  test('localiza el segmento de un error XLIFF y conserva el detalle', () {
    final strings = lookupAppLocalizations(const Locale('en'));
    final message = localizeXliffError(
      strings,
      XliffSegmentFormatException(3, const FormatException('parser detail')),
    );
    expect(message, contains('3'));
    expect(message, contains('parser detail'));
    expect(message, isNot(contains('Segmento')));
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppLocaleStore.initialize();
  });
  tearDown(() => AppLocaleStore.locale.value = const Locale('es'));

  testWidgets('avisa en inglés si falta un archivo al respaldar', (
    tester,
  ) async {
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    AppLocaleStore.locale.value = const Locale('en');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          projectBackupRepositoryProvider.overrideWithValue(
            _MissingVisualBackup(db),
          ),
        ],
        child: const KotobaApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Backups'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create backup'));
    await tester.pumpAndSettle();
    expect(find.textContaining('A visual file is missing'), findsOneWidget);
    expect(find.textContaining('page.png'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('cambia biblioteca a inglés y conserva la selección', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          projectsProvider.overrideWith((ref) => Stream.value(<Project>[])),
        ],
        child: const KotobaApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Tu espacio de traducción'), findsOneWidget);
    await tester.tap(find.byTooltip('Idioma de la interfaz'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Your translation workspace'), findsOneWidget);
    expect(find.text('There are no projects yet.'), findsOneWidget);
    expect(find.byTooltip('Interface language'), findsOneWidget);
    expect(find.byTooltip('New project'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString('interface_language'),
      'en',
    );
    AppLocaleStore.locale.value = const Locale('es');
    await AppLocaleStore.initialize();
    expect(AppLocaleStore.locale.value, const Locale('en'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Interface language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();
    expect(find.text('Tu espacio de traducción'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test(
    'rechaza idiomas desconocidos en preferencias y al seleccionar',
    () async {
      await expectLater(AppLocaleStore.setLanguage('fr'), throwsArgumentError);
      SharedPreferences.setMockInitialValues({'interface_language': 'fr'});
      await expectLater(AppLocaleStore.initialize(), throwsFormatException);
    },
  );

  testWidgets('traduce los formularios básicos de proyecto y documento', (
    tester,
  ) async {
    Widget localized(Widget child) => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );

    await tester.pumpWidget(
      localized(
        CreateProjectDialog(
          onCreate:
              ({
                required name,
                required sourceLanguage,
                required targetLanguage,
                description,
              }) async => 'project',
        ),
      ),
    );
    expect(find.text('New project'), findsOneWidget);
    expect(find.text('Name *'), findsOneWidget);
    expect(find.text('Source language'), findsOneWidget);
    expect(find.text('Target language'), findsOneWidget);
    expect(find.text('Description (optional)'), findsOneWidget);
    expect(find.text('日本語 · Japanese (ja)'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('source-language')));
    await tester.pumpAndSettle();
    expect(find.text('中文 · Chinese'), findsOneWidget);
    await tester.tap(find.text('Cancel').last);
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      localized(CreateDocumentDialog(onCreate: (_) async {})),
    );
    expect(find.text('New document'), findsOneWidget);
    expect(find.text('Title'), findsOneWidget);
    expect(find.text('Create'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('traduce la revisión del texto OCR', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: VisualOcrReviewDialog(
            drafts: [
              VisualOcrDraft(
                documentId: 'doc',
                documentTitle: 'Page',
                pageIndex: 0,
                source: 'Recognized text',
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Review detected text'), findsOneWidget);
    expect(find.textContaining('1 segments detected'), findsOneWidget);
    expect(find.text('Group similar lines'), findsOneWidget);
    expect(find.text('Source text'), findsOneWidget);
    expect(find.text('Page · Page 1'), findsOneWidget);
    expect(find.text('Create segments'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('muestra el progreso en inglés', (tester) async {
    final complete = Completer<void>();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => withImportProgress(context, (report) async {
                report(const ImportProgress('Reading', 2, 5));
                await complete.future;
              }),
              child: const Text('Start'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(find.text('Preparing operation'), findsOneWidget);
    expect(find.text('2 of 5'), findsOneWidget);
    complete.complete();
    await tester.pumpAndSettle();
  });

  testWidgets('crea el documento inicial con el idioma de la interfaz', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    AppLocaleStore.locale.value = const Locale('en');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const KotobaApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('New project'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blank project'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find
          .descendant(
            of: find.byType(CreateProjectDialog),
            matching: find.byType(TextField),
          )
          .first,
      'Test',
    );
    await tester.tap(find.text('Create').last);
    await tester.pumpAndSettle();
    expect((await db.select(db.documents).getSingle()).title, 'Document 1');
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('traduce el diálogo de alineación y sus validaciones', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ParallelAlignmentDialog(
            source: ['Hello', 'World'],
            target: ['Hola'],
            sourceName: 'source.txt',
            targetName: 'target.txt',
            sourceLanguage: 'en',
            targetLanguage: 'es',
          ),
        ),
      ),
    );
    expect(find.text('Align documents'), findsOneWidget);
    expect(find.text('Reviewed pairs: 0 / 2'), findsOneWidget);
    expect(
      find.byTooltip('Join with next in Source (en)').first,
      findsOneWidget,
    );
    await tester.tap(find.text('Import reviewed pairs'));
    await tester.pump();
    expect(
      find.text('Review and mark pair 1 before importing.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Pair 1 reviewed'));
    await tester.pump();
    await tester.tap(find.text('Import reviewed pairs'));
    await tester.pump();
    expect(find.textContaining('Pair 2 is incomplete.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final compact in [false, true]) {
    testWidgets('traduce el editor compacto=$compact', (tester) async {
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final projectId = await ProjectRepository(
        db,
      ).create(name: 'Test', sourceLanguage: 'en', targetLanguage: 'es');
      final document = await db.select(db.documents).getSingle();
      await SegmentRepository(db).addSegments(document.id, ['Hello']);
      final segment = await db.select(db.segments).getSingle();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: ThemeData(platform: TargetPlatform.windows),
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: SegmentEditorCard(
                  projectId: projectId,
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
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Translation'), findsOneWidget);
      expect(find.byTooltip('Confirmation history'), findsOneWidget);
      expect(find.byTooltip('Permanently delete'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('traduce y permite descartar una propuesta inline', (
      tester,
    ) async {
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final projectId = await ProjectRepository(
        db,
      ).create(name: 'Test', sourceLanguage: 'en', targetLanguage: 'es');
      final doc = await db.select(db.documents).getSingle();
      await SegmentRepository(db).addSegments(doc.id, ['Hello']);
      final segment = await db.select(db.segments).getSingle();
      await EditorialRepository(
        db,
      ).addProposal(segmentId: segment.id, text: 'Hola');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SizedBox(
                width: 700,
                height: 400,
                child: SegmentEditorialBadges(
                  projectId: projectId,
                  segmentId: segment.id,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Suggestions ·'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Apply suggestion'), findsOneWidget);
      await tester.tap(find.byTooltip('Dismiss suggestion'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Apply suggestion'), findsNothing);
      expect(find.text('Dismissed'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    });
  }

  testWidgets('traduce gestión de glosarios y memorias', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final projectId = await ProjectRepository(
      db,
    ).create(name: 'Test', sourceLanguage: 'en', targetLanguage: 'es');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ResourceManagerDialog(
              projectId: projectId,
              sourceLanguage: 'en',
              targetLanguage: 'es',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Translation resources'), findsOneWidget);
    expect(find.text('Glossaries'), findsOneWidget);
    expect(find.text('Create your first shared glossary.'), findsOneWidget);
    await tester.tap(find.text('New glossary'));
    await tester.pumpAndSettle();
    expect(find.text('Glossary name'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Memories'));
    await tester.pumpAndSettle();
    expect(find.text('Create a memory to reuse translations.'), findsOneWidget);
    await tester.tap(find.text('New memory'));
    await tester.pumpAndSettle();
    expect(find.text('New translation memory'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('traduce diálogos de importar, exportar y revisar', (
    tester,
  ) async {
    Widget localized(Widget child) => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );
    await tester.pumpWidget(
      localized(
        SegmentImportDialog(
          onImport: (_, {required provenance, template}) async => 'id',
        ),
      ),
    );
    expect(find.text('Import segments and metadata'), findsOneWidget);
    expect(
      find.text('Choose a TXT, CSV, TSV, XLSX, XLS or XLIFF file'),
      findsOneWidget,
    );
    await tester.pumpWidget(
      localized(const ScriptExportDialog(segmentCount: 2)),
    );
    expect(find.text('2 visible segments'), findsOneWidget);
    expect(find.text('Save file'), findsOneWidget);
    await tester.pumpWidget(localized(AddSegmentsDialog(onAdd: (_) async {})));
    expect(find.text('Add source segments'), findsOneWidget);
    await tester.pumpWidget(localized(const ReviewSegmentDialog()));
    expect(find.text('Mark as reviewed'), findsOneWidget);
    expect(find.text('Reviewer (optional)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('traduce notas y propuestas editoriales', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final projectId = await ProjectRepository(
      db,
    ).create(name: 'Test', sourceLanguage: 'en', targetLanguage: 'es');
    final doc = await db.select(db.documents).getSingle();
    await SegmentRepository(db).addSegments(doc.id, ['Hello']);
    final segment = await db.select(db.segments).getSingle();
    Widget localized(Widget child) => ProviderScope(
      overrides: [databaseProvider.overrideWithValue(db)],
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
    await tester.pumpWidget(
      localized(
        SegmentProposalsDialog(
          projectId: projectId,
          segmentId: segment.id,
          segmentNumber: 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Suggestions · segment #1'), findsOneWidget);
    expect(
      find.text('There are no suggestions for this segment yet.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Suggest'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a proposal.'), findsOneWidget);
    await tester.pumpWidget(
      localized(
        ProjectNotesDialog(
          projectId: projectId,
          targetType: 'segment',
          targetId: segment.id,
          title: 'Notes',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('There are no notes in this context yet.'),
      findsOneWidget,
    );
    await tester.tap(find.text('New note'));
    await tester.pumpAndSettle();
    expect(find.text('Context note'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('traduce herramientas y colecciones narrativas', (tester) async {
    tester.view.physicalSize = const Size(1400, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final projectId = await ProjectRepository(
      db,
    ).create(name: 'Test', sourceLanguage: 'en', targetLanguage: 'es');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ProjectToolsDialog(
              projectId: projectId,
              sourceLanguage: 'en',
              targetLanguage: 'es',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Project tools'), findsOneWidget);
    expect(find.text('Translation memories'), findsOneWidget);
    await tester.tap(find.text('Narrative collections'));
    await tester.pumpAndSettle();
    expect(find.text('There are no collections yet.'), findsOneWidget);
    await tester.tap(find.text('New collection'));
    await tester.pumpAndSettle();
    expect(find.text('New narrative collection'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });
}
