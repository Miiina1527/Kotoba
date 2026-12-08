import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kotoba/app/kotoba_app.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/presentation/segment_editor_card.dart';
import 'package:kotoba/features/editor/presentation/project_workspace_page.dart';
import 'package:kotoba/features/editorial/data/editorial_repository.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/projects/presentation/create_project_dialog.dart';
import 'package:kotoba/features/resources/data/glossary_repository.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('muestra la biblioteca de Kotoba', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          projectsProvider.overrideWith((ref) => Stream.value(<Project>[])),
        ],
        child: const KotobaApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Kotoba'), findsOneWidget);
    expect(find.text('Tu espacio de traducción'), findsOneWidget);
    expect(find.text('Todavía no hay proyectos.'), findsOneWidget);
    await tester.tap(find.text('Crear mi primer proyecto'));
    await tester.pumpAndSettle();
    expect(find.text('Proyecto en blanco'), findsOneWidget);
    expect(find.text('Desde PDF o archivos visuales'), findsOneWidget);
    expect(find.text('Desde memoria de traducción'), findsOneWidget);
  });

  testWidgets(
    'biblioteca vertical ofrece una sola creación con tres opciones',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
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
      expect(find.byTooltip('Nuevo proyecto'), findsOneWidget);
      await tester.tap(find.byTooltip('Nuevo proyecto'));
      await tester.pumpAndSettle();
      expect(find.text('Proyecto en blanco'), findsOneWidget);
      expect(find.text('Desde PDF o archivos visuales'), findsOneWidget);
      expect(find.text('Desde memoria de traducción'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('biblioteca accesible con texto ampliado y enlace en Acerca de', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          projectsProvider.overrideWith((ref) => Stream.value(<Project>[])),
        ],
        child: const KotobaApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Crear mi primer proyecto'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byTooltip('Acerca de'));
    await tester.pumpAndSettle();
    expect(find.text('Mi portafolio'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tarjetas de proyectos admiten texto ampliado', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await ProjectRepository(database).create(
      name: 'Proyecto para probar un título largo',
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: const KotobaApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Proyecto para probar un título largo'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets(
    'el selector de idioma añade idiomas personalizados de forma explícita',
    (tester) async {
      String? selectedSourceLanguage;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: FilledButton(
                onPressed: () {
                  showDialog<String>(
                    context: context,
                    builder: (_) => CreateProjectDialog(
                      onCreate:
                          ({
                            required name,
                            required sourceLanguage,
                            required targetLanguage,
                            description,
                          }) async {
                            selectedSourceLanguage = sourceLanguage;
                            return 'project-id';
                          },
                    ),
                  );
                },
                child: const Text('Abrir'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('source-language')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('language-search')),
        '沖縄語',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Añadir idioma personalizado'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('custom-language-input')),
        '沖縄語',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Añadir'));
      await tester.pumpAndSettle();
      expect(find.text('沖縄語'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Crear'));
      await tester.pumpAndSettle();

      expect(selectedSourceLanguage, '沖縄語');
    },
  );

  testWidgets('editor y contexto caben en celular vertical', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final id = await ProjectRepository(
      database,
    ).create(name: 'Capítulo', sourceLanguage: 'ja', targetLanguage: 'es');
    final document = await database.select(database.documents).getSingle();
    await SegmentRepository(
      database,
    ).addSegments(document.id, ['Texto original']);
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
    await tester.tap(find.byTooltip('Cambiar a vista compacta'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Cambiar a tarjetas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contexto y utilidades'));
    await tester.pumpAndSettle();
    final layoutError = tester.takeException();
    if (layoutError != null) debugPrint(layoutError.toString());
    expect(layoutError, isNull);
    await tester.tap(find.text('Editor + contexto'));
    await tester.pumpAndSettle();
    expect(find.text('Editor bilingüe'), findsOneWidget);
    expect(find.text('Aún no hay páginas visuales.'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('workspace muestra los paneles de escritorio sin overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = KotobaDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final projectId = await ProjectRepository(database).create(
      name: 'Proyecto de prueba',
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    final documentId =
        (await database.select(database.documents).getSingle()).id;
    await SegmentRepository(
      database,
    ).addSegments(documentId, ['彼女のSNSを見た', 'Prueba']);
    final glossary = GlossaryRepository(database);
    final glossaryId = await glossary.create(
      name: 'Prueba',
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    await glossary.addEntry(
      glossaryId: glossaryId,
      source: 'SNS',
      preferredTarget: 'red social',
    );
    await glossary.linkToProject(
      projectId,
      glossaryId,
      enabled: true,
      priority: 0,
    );
    final editorial = EditorialRepository(database);
    final collectionId = await editorial.createCollection(
      name: 'Personajes',
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    await editorial.linkCollection(projectId, collectionId, priority: 0);
    final characterId = await editorial.addCharacter(
      collectionId: collectionId,
      name: 'Mika',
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
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      await glossary.matchingEntries(projectId, '彼女のSNSを見た'),
      hasLength(1),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      tester
          .widget<SegmentEditorCard>(find.byType(SegmentEditorCard).first)
          .showSuggestions,
      isTrue,
    );
    expect(find.text('Documentos'), findsOneWidget);
    expect(find.text('Editor bilingüe'), findsOneWidget);
    expect(find.text('Contexto visual'), findsOneWidget);
    await tester.tap(find.byTooltip('Dividir paneles'));
    await tester.pumpAndSettle();
    expect(find.text('Paneles divididos'), findsOneWidget);
    expect(find.text('Propuestas · segmento #1'), findsOneWidget);
    expect(find.text('Notas · segmento #1'), findsOneWidget);
    await tester.tap(find.byTooltip('Acoplar en pestañas'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Modo de enfoque'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      tester
          .widget<SegmentEditorCard>(find.byType(SegmentEditorCard))
          .segment
          .sourceText,
      '彼女のSNSを見た',
    );
    expect(
      tester
          .widget<SegmentEditorCard>(find.byType(SegmentEditorCard))
          .showSuggestions,
      isTrue,
    );
    await tester.tap(find.byTooltip('Mostrar todos los segmentos'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Propuestas ·'), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.tap(find.textContaining('Propuestas ·').first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField &&
            widget.decoration?.labelText == 'Nueva propuesta',
      ),
      'Traducción alternativa',
    );
    await tester.tap(find.byTooltip('Guardar propuesta'));
    await tester.pumpAndSettle();
    expect(find.text('Traducción alternativa'), findsOneWidget);
    expect(find.byTooltip('Aplicar propuesta'), findsOneWidget);

    await tester.tap(find.textContaining('Notas ·').first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField && widget.decoration?.labelText == 'Nueva nota',
      ),
      'Nota editorial inline',
    );
    await tester.tap(find.byTooltip('Guardar nota'));
    await tester.pumpAndSettle();
    expect(find.text('Nota editorial inline'), findsOneWidget);

    await tester.tap(find.textContaining('Personajes ·').first);
    await tester.pumpAndSettle();
    final characterChip = find.widgetWithText(FilterChip, 'Mika');
    expect(characterChip, findsOneWidget);
    await tester.tap(characterChip);
    await tester.pumpAndSettle();
    final characterLinks = await (database.select(
      database.segmentCharacters,
    )..where((item) => item.characterId.equals(characterId))).get();
    expect(characterLinks, hasLength(1));
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Más acciones del segmento').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ignorar segmento').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Todos los estados'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ignorados').last);
    await tester.pumpAndSettle();
    expect(find.text('彼女のSNSを見た'), findsOneWidget);
    await tester.tap(find.byTooltip('Más acciones del segmento').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Restaurar segmento').last);
    await tester.pumpAndSettle();
    final firstSegment = await (database.select(
      database.segments,
    )..where((segment) => segment.sourceText.equals('彼女のSNSを見た'))).getSingle();
    expect(firstSegment.isActive, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
