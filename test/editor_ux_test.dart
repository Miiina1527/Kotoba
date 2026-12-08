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
import 'package:kotoba/features/resources/data/glossary_repository.dart';
import 'package:kotoba/features/resources/data/translation_memory_repository.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('el documento vacío permite pegar texto y limpiar filtros', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final projectId = await ProjectRepository(database).create(
      name: 'Primer proyecto',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: projectId),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Un segmento es'), findsOneWidget);
    await tester.tap(find.text('Pegar texto'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Hello world');
    await tester.tap(find.widgetWithText(FilledButton, 'Añadir'));
    await tester.pumpAndSettle();
    expect(find.text('Hello world'), findsOneWidget);

    await tester.tap(find.byTooltip('Buscar en el documento'));
    await tester.pumpAndSettle();
    final search = find.byWidgetPredicate(
      (widget) =>
          widget is TextField &&
          widget.decoration?.hintText == 'Buscar en el documento',
    );
    await tester.enterText(search, 'no existe');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mobile-status-all')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revisado').last);
    await tester.pumpAndSettle();
    expect(find.text('No hay segmentos para estos filtros.'), findsOneWidget);
    await tester.tap(find.text('Limpiar filtros'));
    await tester.pumpAndSettle();
    expect(find.text('Hello world'), findsOneWidget);
    expect(tester.widget<TextField>(search).controller!.text, isEmpty);
    expect(find.byKey(const ValueKey('mobile-status-all')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('el aviso XLIFF resume riesgos y conserva los detalles', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final projectId = await ProjectRepository(
      database,
    ).create(name: 'XLIFF', sourceLanguage: 'en', targetLanguage: 'es');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: projectId),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mobile-editor-actions')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Importar XLIFF protegido'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Conserva una copia'), findsOneWidget);
    expect(find.textContaining('Solo se admiten XLIFF'), findsNothing);
    await tester.tap(find.text('Ver detalles'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Solo se admiten XLIFF'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('limpiar filtros también restablece la página del documento', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final projectId = await ProjectRepository(database).create(
      name: 'Páginas',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(database).addSegments(document.id, ['Página uno', 'Página dos']);
    await database.customStatement(
      'UPDATE segments SET metadata = ? WHERE source_text = ?',
      ['{"page":"1"}', 'Página uno'],
    );
    await database.customStatement(
      'UPDATE segments SET metadata = ? WHERE source_text = ?',
      ['{"page":"2"}', 'Página dos'],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProjectWorkspacePage(projectId: projectId),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.folder_open_outlined),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Todas las páginas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Página 2').last);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.edit_note_outlined),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Página uno'), findsNothing);
    expect(find.text('Página dos'), findsOneWidget);
    await tester.tap(find.byTooltip('Buscar en el documento'));
    await tester.pumpAndSettle();
    final search = find.byWidgetPredicate(
      (widget) =>
          widget is TextField &&
          widget.decoration?.hintText == 'Buscar en el documento',
    );
    await tester.enterText(search, 'no existe');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Limpiar filtros'));
    await tester.pumpAndSettle();
    expect(find.text('Página uno'), findsOneWidget);
    await tester.drag(find.byType(SegmentEditorCard).first, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.text('Página dos'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('la vista compacta se adapta a un teléfono estrecho', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final projectId = await ProjectRepository(
      database,
    ).create(name: 'Móvil', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(database).addSegments(document.id, ['Hello world']);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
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
    await tester.tap(find.byKey(const ValueKey('mobile-editor-actions')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cambiar a vista compacta'));
    await tester.pumpAndSettle();
    expect(find.text('Hello world'), findsOneWidget);
    expect(find.text('Confirmar'), findsOneWidget);
    final field = find.byWidgetPredicate(
      (widget) =>
          widget is TextField && widget.decoration?.labelText == 'Traducción',
    );
    await tester.enterText(field, 'Hola mundo');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(
      (await database.select(database.segments).getSingle()).draftText,
      'Hola mundo',
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('sugerencias muestran traducción y recurso de origen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final projectId = await ProjectRepository(
      database,
    ).create(name: 'UX de prueba', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(database).addSegments(document.id, ['Hello world']);

    final glossaries = GlossaryRepository(database);
    final glossaryId = await glossaries.create(
      name: 'Glosario de prueba',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await glossaries.addEntry(
      glossaryId: glossaryId,
      source: 'Hello',
      preferredTarget: 'Saludo',
    );
    await glossaries.addEntry(
      glossaryId: glossaryId,
      source: 'Hello',
      preferredTarget: 'Saludito',
    );
    await glossaries.addEntry(
      glossaryId: glossaryId,
      source: 'Hello world',
      preferredTarget: 'Traducción combinada',
    );
    await glossaries.addEntry(
      glossaryId: glossaryId,
      source: 'world',
      preferredTarget: 'mundo',
    );
    await glossaries.linkToProject(
      projectId,
      glossaryId,
      enabled: true,
      priority: 0,
    );

    final memories = TranslationMemoryRepository(database);
    final memoryId = await memories.create(
      name: 'Memoria de prueba',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    await memories.importEntries(memoryId, [
      const TranslationMemoryImportRow(
        source: 'Hello world',
        target: 'Hola mundo',
      ),
    ]);
    await memories.linkToProject(
      projectId,
      memoryId,
      enabled: true,
      priority: 0,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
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

    expect(find.text('Saludo'), findsOneWidget);
    expect(find.textContaining('Glosario de prueba'), findsWidgets);
    expect(find.text('Hola mundo'), findsOneWidget);
    expect(find.textContaining('Memoria de prueba'), findsWidgets);
    expect(find.byTooltip('Más acciones del segmento'), findsWidgets);
    expect(find.text('Ver todas las sugerencias'), findsOneWidget);
    expect(find.text('mundo'), findsNothing);
    await tester.tap(find.text('Ver todas las sugerencias'));
    await tester.pumpAndSettle();
    expect(find.text('mundo'), findsOneWidget);
    expect(find.text('Mostrar menos sugerencias'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Confirmar y siguiente avanza solo tras una confirmación', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final projectId = await ProjectRepository(database).create(
      name: 'Flujo de traducción',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final doc = await database.select(database.documents).getSingle();
    await SegmentRepository(
      database,
    ).addSegments(doc.id, ['First source', 'Second source']);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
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
    await tester.tap(find.byTooltip('Modo de enfoque'));
    await tester.pumpAndSettle();
    expect(find.text('Confirmar y siguiente'), findsOneWidget);

    final field = find.byWidgetPredicate(
      (widget) =>
          widget is TextField && widget.decoration?.labelText == 'Traducción',
    );
    await tester.enterText(field, 'Primera traducción');
    await tester.pump();
    expect(find.text('Cambios pendientes'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 550));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirmar y siguiente'));
    await tester.pumpAndSettle();

    final segments = await database.select(database.segments).get();
    final first = segments.firstWhere(
      (item) => item.sourceText == 'First source',
    );
    expect(first.status, 'translated');
    expect(first.draftText, 'Primera traducción');
    expect(
      tester
          .widget<SegmentEditorCard>(find.byType(SegmentEditorCard))
          .segment
          .sourceText,
      'Second source',
    );
    expect(tester.takeException(), isNull);
  });
}
