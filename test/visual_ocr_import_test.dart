import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/data/document_repository.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/presentation/project_workspace_page.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/visual/data/visual_asset_repository.dart';
import 'package:kotoba/features/visual/data/visual_ocr_service.dart';
import 'package:kotoba/features/visual/presentation/visual_ocr_import.dart';
import 'package:kotoba/features/visual/presentation/visual_context_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

class FakeOcr extends VisualOcrService {
  FakeOcr() : super('ja');
  int calls = 0;
  bool closed = false;

  @override
  Future<List<VisualOcrText>> recognize(String imagePath) async {
    calls++;
    return [
      const VisualOcrText(
        text: 'こんにちは',
        boundingBox: (x: 0, y: 0, width: 2, height: 2),
      ),
    ];
  }

  @override
  Future<void> close() async {
    closed = true;
  }
}

class EmptyOrFailingOcr extends VisualOcrService {
  EmptyOrFailingOcr({required this.fail}) : super('en');

  final bool fail;

  @override
  Future<List<VisualOcrText>> recognize(String imagePath) async {
    if (fail) throw StateError('Fallo del motor de prueba');
    return [];
  }
}

void main() {
  for (final useEmbedded in [true, false]) {
    for (final language in ['es', 'en']) {
      testWidgets(
        'extrae PDF mixto con texto incrustado=$useEmbedded ($language)',
        (tester) async {
          final db = KotobaDatabase(NativeDatabase.memory());
          final directory = (await tester.runAsync(
            () => Directory.systemTemp.createTemp('kotoba-mixed-pdf-test-'),
          ))!;
          addTearDown(() async {
            await db.close();
            await directory.delete(recursive: true);
          });
          final projectId = await ProjectRepository(
            db,
          ).create(name: 'PDF', sourceLanguage: 'en', targetLanguage: 'es');
          final documentId = (await db.select(db.documents).getSingle()).id;
          final visuals = VisualAssetRepository(
            db,
            supportDirectory: () async => directory,
          );
          for (var index = 0; index < 2; index++) {
            final picture = image.Image(width: 4, height: 6);
            image.fill(picture, color: image.ColorRgb8(index * 100, 0, 0));
            await tester.runAsync(
              () => visuals.importFile(
                projectId: projectId,
                documentId: documentId,
                fileName: 'page-$index.png',
                bytes: Uint8List.fromList(image.encodePng(picture)),
              ),
            );
          }
          final assets = await visuals.assetsForDocument(documentId);
          await (db.update(
            db.mediaAssets,
          )..where((row) => row.id.equals(assets.first.id))).write(
            const MediaAssetsCompanion(
              embeddedText: Value('[{"text":"Native text","box":[0,0,2,2]}]'),
            ),
          );
          final ocr = FakeOcr();
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                databaseProvider.overrideWithValue(db),
                visualAssetRepositoryProvider.overrideWithValue(visuals),
              ],
              child: MaterialApp(
                locale: Locale(language),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: Consumer(
                  builder: (context, ref, _) => Scaffold(
                    body: TextButton(
                      onPressed: () => extractVisualSegments(
                        context,
                        ref,
                        projectId: projectId,
                        documentIds: [documentId],
                        recognizerFactory: (_) => ocr,
                        ocrSupported: true,
                      ),
                      child: const Text('Extraer'),
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.tap(find.text('Extraer'));
          await tester.pumpAndSettle();
          await tester.tap(
            find.text(
              useEmbedded
                  ? (language == 'es' ? 'Usar texto del PDF' : 'Use PDF text')
                  : (language == 'es' ? 'Usar OCR' : 'Use OCR'),
            ),
          );
          await tester.pumpAndSettle();
          expect(ocr.calls, useEmbedded ? 1 : 2);
          await tester.tap(
            find.text(language == 'es' ? 'Crear segmentos' : 'Create segments'),
          );
          await tester.pumpAndSettle();
          final segments = await db.select(db.segments).get();
          expect(segments, hasLength(2));
          expect(
            segments.first.sourceText,
            useEmbedded ? 'Native text' : 'こんにちは',
          );
          // OCR keeps page/bounds metadata but does not fabricate editable
          // lettering regions from recognition boxes.
          expect(await db.select(db.segmentVisualLinks).get(), isEmpty);
          expect(await db.select(db.visualRegions).get(), isEmpty);
          expect(segments.first.metadata, contains('"ocr"'));
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(milliseconds: 1));
        },
      );
    }
  }

  testWidgets('dibuja y conserva una región de forma libre', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    final directory = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('kotoba-free-region-test-'),
    ))!;
    addTearDown(() async {
      await db.close();
      await directory.delete(recursive: true);
    });
    final projectId = await ProjectRepository(
      db,
    ).create(name: 'Tomo', sourceLanguage: 'ja', targetLanguage: 'es');
    final documentId = (await db.select(db.documents).getSingle()).id;
    final visuals = VisualAssetRepository(
      db,
      supportDirectory: () async => directory,
    );
    final bytes = Uint8List.fromList(
      image.encodePng(image.Image(width: 400, height: 600)),
    );
    await tester.runAsync(
      () => visuals.importFile(
        projectId: projectId,
        documentId: documentId,
        fileName: 'page.png',
        bytes: bytes,
      ),
    );
    await SegmentRepository(db).importSegments(documentId, const [
      SegmentImportRow(source: 'Bubble text'),
    ], provenance: 'test');
    final segments = await db.select(db.segments).get();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          visualAssetRepositoryProvider.overrideWithValue(visuals),
        ],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: VisualContextDialog(
              projectId: projectId,
              documentId: documentId,
              segments: segments,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dibujar región'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma libre'));
    await tester.pumpAndSettle();
    final imageFinder = find.byWidgetPredicate(
      (widget) => widget is Image && widget.image is FileImage,
    );
    final rect = tester.getRect(imageFinder);
    expect(rect.width, greaterThan(200));
    final gesture = await tester.startGesture(
      rect.topLeft + Offset(rect.width * .2, rect.height * .2),
    );
    await gesture.moveTo(
      rect.topLeft + Offset(rect.width * .6, rect.height * .2),
    );
    await gesture.moveTo(
      rect.topLeft + Offset(rect.width * .6, rect.height * .5),
    );
    await gesture.moveTo(
      rect.topLeft + Offset(rect.width * .2, rect.height * .5),
    );
    await gesture.up();
    await tester.pumpAndSettle();
    final regions = await db.select(db.visualRegions).get();
    expect(regions, hasLength(1));
    expect(regions.single.polygon, isNotNull);
    expect(find.text('Vincular a region 1'), findsOneWidget);
    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.tap(find.text('Guardar vinculos'));
    await tester.pumpAndSettle();
    expect(await visuals.segmentsForRegion(regions.single.id), hasLength(1));
    await tester.tap(find.byTooltip('Globos y segmentos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Editar contorno'));
    await tester.pumpAndSettle();
    final editor = tester.getRect(
      find.byKey(const ValueKey('polygon-editor-image')),
    );
    await tester.tapAt(
      editor.topLeft + Offset(editor.width * .2, editor.height * .2),
    );
    await tester.pump();
    await tester.tap(find.text('Añadir punto'));
    await tester.pump();
    await tester.tap(find.text('Guardar contorno'));
    await tester.pumpAndSettle();
    final updated = await db.select(db.visualRegions).getSingle();
    expect(updated.id, regions.single.id);
    expect(updated.polygon, isNot(regions.single.polygon));
    await tester.tap(find.text('Editar contorno'));
    await tester.pumpAndSettle();
    final secondEditor = tester.getRect(
      find.byKey(const ValueKey('polygon-editor-image')),
    );
    await tester.tapAt(
      secondEditor.topLeft +
          Offset(secondEditor.width * .2, secondEditor.height * .2),
    );
    await tester.pump();
    await tester.tap(find.text('Añadir punto'));
    await tester.pump();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(
      (await db.select(db.visualRegions).getSingle()).polygon,
      updated.polygon,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  for (final fail in [false, true]) {
    testWidgets(
      fail
          ? 'OCR informa los errores del motor en vez de atribuirlos al texto'
          : 'OCR informa cuando la página no contiene texto detectado',
      (tester) async {
        final db = KotobaDatabase(NativeDatabase.memory());
        final directory = (await tester.runAsync(
          () => Directory.systemTemp.createTemp('kotoba-ocr-result-test-'),
        ))!;
        addTearDown(() async {
          await db.close();
          await directory.delete(recursive: true);
        });
        final id = await ProjectRepository(
          db,
        ).create(name: 'Visual', sourceLanguage: 'en', targetLanguage: 'es');
        final documentId = (await db.select(db.documents).getSingle()).id;
        final visuals = VisualAssetRepository(
          db,
          supportDirectory: () async => directory,
        );
        final bytes = Uint8List.fromList(
          image.encodePng(image.Image(width: 4, height: 6)),
        );
        await tester.runAsync(
          () => visuals.importFile(
            projectId: id,
            documentId: documentId,
            fileName: 'page.png',
            bytes: bytes,
          ),
        );
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              databaseProvider.overrideWithValue(db),
              visualAssetRepositoryProvider.overrideWithValue(visuals),
            ],
            child: MaterialApp(
              locale: const Locale('es'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Consumer(
                builder: (context, ref, _) => Scaffold(
                  body: TextButton(
                    onPressed: () => extractVisualSegments(
                      context,
                      ref,
                      projectId: id,
                      documentIds: [documentId],
                      recognizerFactory: (_) => EmptyOrFailingOcr(fail: fail),
                      ocrSupported: true,
                    ),
                    child: const Text('Extraer'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('Extraer'));
        await tester.pumpAndSettle();
        if (fail) {
          expect(find.text('No se pudo completar el OCR'), findsOneWidget);
          expect(find.text('No se detectó texto'), findsNothing);
          expect(
            find.textContaining('page.png: Bad state: Fallo del motor'),
            findsOneWidget,
          );
        } else {
          expect(find.text('No se detectó texto'), findsOneWidget);
          expect(find.text('No se pudo completar el OCR'), findsNothing);
        }
        expect(await db.select(db.segments).get(), isEmpty);
        expect(await visuals.assetsForDocument(documentId), hasLength(1));
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 1));
      },
    );
  }

  testWidgets(
    'el visor compacto deja espacio a la página y muestra globos aparte',
    (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final db = KotobaDatabase(NativeDatabase.memory());
      final directory = (await tester.runAsync(
        () => Directory.systemTemp.createTemp('kotoba-viewport-test-'),
      ))!;
      addTearDown(() async {
        await db.close();
        await directory.delete(recursive: true);
      });
      final id = await ProjectRepository(
        db,
      ).create(name: 'Tomo', sourceLanguage: 'ja', targetLanguage: 'es');
      final doc = (await db.select(db.documents).getSingle()).id;
      final visuals = VisualAssetRepository(
        db,
        supportDirectory: () async => directory,
      );
      final bytes = Uint8List.fromList(
        image.encodePng(image.Image(width: 400, height: 600)),
      );
      await tester.runAsync(
        () => visuals.importFile(
          projectId: id,
          documentId: doc,
          fileName: 'page.png',
          bytes: bytes,
        ),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            visualAssetRepositoryProvider.overrideWithValue(visuals),
          ],
          child: MaterialApp(
            locale: const Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ProjectWorkspacePage(projectId: id),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.byIcon(Icons.image_outlined),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byTooltip('Globos y segmentos'), findsOneWidget);
      final pageImage = find.byWidgetPredicate(
        (widget) => widget is Image && widget.image is FileImage,
      );
      expect(pageImage, findsOneWidget);
      expect(tester.getSize(pageImage).height, greaterThan(180));
      await tester.tap(find.byTooltip('Globos y segmentos'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Ver página'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );

  testWidgets('OCR revisa y guarda solo en documentos sin segmentos', (
    tester,
  ) async {
    final db = KotobaDatabase(NativeDatabase.memory());
    final directory = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('kotoba-ocr-test-'),
    ))!;
    addTearDown(() async {
      await db.close();
      await directory.delete(recursive: true);
    });
    final id = await ProjectRepository(
      db,
    ).create(name: 'Tomo', sourceLanguage: 'ja', targetLanguage: 'es');
    final first = (await db.select(db.documents).getSingle()).id;
    final second = await DocumentRepository(
      db,
    ).create(projectId: id, title: 'Segundo');
    await SegmentRepository(db).addSegments(second, ['Existente']);
    final visuals = VisualAssetRepository(
      db,
      supportDirectory: () async => directory,
    );
    final bytes = Uint8List.fromList(
      image.encodePng(image.Image(width: 4, height: 6)),
    );
    await tester.runAsync(() async {
      for (final documentId in [first, second]) {
        await visuals.importFile(
          projectId: id,
          documentId: documentId,
          fileName: 'page.png',
          bytes: bytes,
        );
      }
    });
    final ocr = FakeOcr();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          visualAssetRepositoryProvider.overrideWithValue(visuals),
        ],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Consumer(
            builder: (context, ref, _) => Scaffold(
              body: TextButton(
                onPressed: () => extractVisualSegments(
                  context,
                  ref,
                  projectId: id,
                  documentIds: [first, second],
                  recognizerFactory: (_) => ocr,
                  ocrSupported: true,
                ),
                child: const Text('Extraer'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Extraer'));
    await tester.pumpAndSettle();
    expect(find.text('Crear segmentos'), findsOneWidget);
    expect(ocr.calls, 1);
    expect(ocr.closed, isTrue);
    await tester.tap(find.text('Crear segmentos'));
    await tester.pumpAndSettle();
    final items = await db.select(db.segments).get();
    expect(
      items
          .where((item) => item.documentId == first)
          .map((item) => item.sourceText),
      ['こんにちは'],
    );
    expect(
      items
          .where((item) => item.documentId == second)
          .map((item) => item.sourceText),
      ['Existente'],
    );
    expect(await db.select(db.segmentVisualLinks).get(), isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
