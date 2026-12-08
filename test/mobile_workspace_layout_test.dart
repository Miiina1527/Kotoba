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

void main() {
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
    final id = await ProjectRepository(database).create(
      name: 'Tablet',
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
    });
  }
}
