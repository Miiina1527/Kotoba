import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/presentation/project_workspace_page.dart';
import 'package:kotoba/features/editor/presentation/segment_editor_card.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/visual/presentation/visual_context_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

class _RetrySegmentRepository extends SegmentRepository {
  _RetrySegmentRepository(super.db);

  bool fail = true;

  @override
  Future<void> updateDraft(String segmentId, String nextText) async {
    if (fail) throw StateError('save failed');
    await super.updateDraft(segmentId, nextText);
  }
}

void main() {
  testWidgets('el modal conserva etiquetas y permite reintentar un guardado', (
    tester,
  ) async {
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final id = await ProjectRepository(
      database,
    ).create(name: 'XLIFF', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(
      database,
    ).addSegments(document.id, ['Original [[KOTOBA:1]]']);
    final segment = await database.select(database.segments).getSingle();
    final repository = _RetrySegmentRepository(database);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          segmentRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: SegmentEditorCard(
                segment: segment,
                projectId: id,
                visibleNumber: 1,
                showSuggestions: false,
                onFocused: () {},
                onDraftChanged: (_) {},
                isSelected: false,
                onSelected: (_) {},
                onActiveChanged: (_, _) async {},
                onDelete: (_) async {},
                taggedXliff: true,
                editInDialog: true,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('edit-segment-${segment.id}')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Insertar tag:'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.byWidgetPredicate(
        (widget) =>
            widget is PopupMenuItem<String> && widget.value == '[[KOTOBA:1]]',
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 50));
    final field = find.byKey(const ValueKey('modal-translation-field'));
    expect(tester.widget<TextField>(field).controller!.text, '[[KOTOBA:1]]');
    await tester.tap(find.byTooltip('Cerrar').last);
    await tester.pumpAndSettle();
    expect(field, findsOneWidget);
    expect(find.textContaining('save failed'), findsWidgets);
    repository.fail = false;
    await tester.tap(find.byTooltip('Cerrar').last);
    await tester.pumpAndSettle();
    expect(field, findsNothing);
    expect(
      (await database.select(database.segments).getSingle()).draftText,
      '[[KOTOBA:1]]',
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('vista vertical muestra contexto y editor juntos', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final id = await ProjectRepository(database).create(
      name: 'Vista vertical',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(database).addSegments(document.id, ['Texto']);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: id),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(VisualContextDialog), findsOneWidget);
    expect(find.byType(SegmentEditorCard), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('teclado horizontal deja más espacio al editor', (tester) async {
    tester.view.physicalSize = const Size(820, 500);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final id = await ProjectRepository(
      database,
    ).create(name: 'Teclado', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(database).addSegments(document.id, ['Texto']);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          theme: ThemeData(platform: TargetPlatform.windows),
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: id),
        ),
      ),
    );
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 220);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(VisualContextDialog), findsOneWidget);
    expect(find.byType(SegmentEditorCard), findsOneWidget);
    final translation = find.byWidgetPredicate(
      (widget) =>
          widget is TextField && widget.decoration?.labelText == 'Traducción',
    );
    await tester.ensureVisible(translation);
    await tester.pumpAndSettle();
    await tester.enterText(translation, 'Texto traducido');
    await tester.pump();
    expect(tester.getRect(translation).bottom, lessThanOrEqualTo(280));
    expect(find.text('Texto traducido'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('barra de tablet respeta el área segura', (tester) async {
    tester.view.physicalSize = const Size(834, 1112);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(bottom: 24);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPadding);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final id = await ProjectRepository(
      database,
    ).create(name: 'Tablet', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(database).addSegments(document.id, ['Texto']);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: id),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final navigation = tester.getRect(find.byType(NavigationBar));
    final visual = tester.getRect(find.byType(VisualContextDialog));
    final editor = tester.getRect(find.byType(SegmentEditorCard));
    expect(navigation.bottom, lessThanOrEqualTo(1112 - 24));
    expect(visual.bottom, lessThanOrEqualTo(navigation.top));
    expect(editor.bottom, lessThanOrEqualTo(navigation.top));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  for (final size in [const Size(390, 820), const Size(820, 390)]) {
    testWidgets('phone editor actions remain accessible at $size', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final database = KotobaDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final id = await ProjectRepository(database).create(
        name: 'Phone layout',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final doc = await database.select(database.documents).getSingle();
      await SegmentRepository(database).addSegments(doc.id, ['First line']);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(database)],
          child: MaterialApp(
            locale: const Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ProjectWorkspacePage(projectId: id),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('mobile-editor-actions')), findsWidgets);
      await tester.tap(
        find.byKey(const ValueKey('mobile-editor-actions')).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('Pegar texto'), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  for (final configuration in [
    (size: const Size(390, 820), platform: TargetPlatform.android, modal: true),
    (size: const Size(720, 360), platform: TargetPlatform.android, modal: true),
    (
      size: const Size(1200, 800),
      platform: TargetPlatform.android,
      modal: true,
    ),
    (
      size: const Size(800, 1200),
      platform: TargetPlatform.android,
      modal: false,
    ),
    (
      size: const Size(1200, 800),
      platform: TargetPlatform.windows,
      modal: false,
    ),
  ]) {
    testWidgets('editor modal según dispositivo y orientación $configuration', (
      tester,
    ) async {
      tester.view.physicalSize = configuration.size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetViewInsets);
      final database = KotobaDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final id = await ProjectRepository(
        database,
      ).create(name: 'Modal', sourceLanguage: 'en', targetLanguage: 'es');
      final document = await database.select(database.documents).getSingle();
      await SegmentRepository(database).addSegments(document.id, ['Original']);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(database)],
          child: MaterialApp(
            theme: ThemeData(platform: configuration.platform),
            locale: const Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ProjectWorkspacePage(projectId: id),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'initial layout');
      if (configuration.size == const Size(390, 820)) {
        await tester.tap(find.byTooltip('Buscar en el documento').first);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('mobile-status-all')).first);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Pendiente').last);
        await tester.pumpAndSettle();
      }
      final translation = find
          .byWidgetPredicate(
            (widget) =>
                widget is TextField &&
                widget.decoration?.labelText == 'Traducción',
          )
          .first;
      if (configuration.modal) {
        final editButton = find.byTooltip('Traducción').first;
        await tester.ensureVisible(editButton);
        await tester.pumpAndSettle();
        await tester.tap(editButton);
      } else {
        await tester.ensureVisible(translation);
        await tester.pumpAndSettle();
        await tester.tap(translation);
      }
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'opening editor');
      final field = find.byKey(const ValueKey('modal-translation-field'));
      expect(field, configuration.modal ? findsOneWidget : findsNothing);
      if (configuration.modal) {
        if (configuration.size == const Size(390, 820)) {
          await tester.tap(find.byTooltip('GLOSARIO / MEMORIA DE TRADUCCIÓN'));
          await tester.pumpAndSettle();
          for (var attempt = 0; attempt < 20; attempt++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 20)),
            );
            await tester.pump(const Duration(milliseconds: 20));
            if (find.text('No hay resultados.').evaluate().isNotEmpty) break;
          }
          expect(find.text('No hay resultados.'), findsOneWidget);
          await tester.tap(find.byTooltip('GLOSARIO / MEMORIA DE TRADUCCIÓN'));
          await tester.pumpAndSettle();
        }
        tester.view.viewInsets = FakeViewPadding(
          bottom: configuration.size.height * 0.45,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'keyboard visible');
        await tester.enterText(field, 'Traducción guardada');
        await tester.pump(const Duration(milliseconds: 600));
        expect(field, findsOneWidget);
        expect(
          tester.getRect(field).bottom,
          lessThanOrEqualTo(configuration.size.height * 0.55),
        );
        if (configuration.size == const Size(1200, 800)) {
          tester.view.viewInsets = FakeViewPadding.zero;
          tester.view.physicalSize = const Size(800, 1200);
          await tester.pumpAndSettle();
          expect(field, findsOneWidget);
          await tester.enterText(field, 'Traducción guardada');
          await tester.pump(const Duration(milliseconds: 600));
          expect(tester.takeException(), isNull, reason: 'device rotated');
        }
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(field, findsNothing);
        final saved = await database.select(database.segments).getSingle();
        expect(saved.draftText, 'Traducción guardada');
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 500));
    });
  }
}
