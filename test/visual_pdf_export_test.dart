import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/visual/data/visual_asset_repository.dart';
import 'package:kotoba/features/visual/domain/document_layout.dart';
import 'package:kotoba/features/visual/presentation/visual_context_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';
import 'package:kotoba/l10n/generated/app_localizations_en.dart';
import 'package:pdfrx/pdfrx.dart';

void main() {
  setUpAll(() async {
    Pdfrx.cacheDirectoryPath = Directory.systemTemp.path;
    await pdfrxFlutterInitialize();
  });

  testWidgets('regiones PDF estrechas se exportan y previsualizan', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = KotobaDatabase(NativeDatabase.memory());
    final directory = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('kotoba-pdf-region-'),
    ))!;
    addTearDown(() async {
      await db.close();
      await directory.delete(recursive: true);
    });
    final project = await ProjectRepository(
      db,
    ).create(name: 'PDF', sourceLanguage: 'en', targetLanguage: 'es');
    final document = (await db.select(db.documents).getSingle()).id;
    final repository = VisualAssetRepository(
      db,
      supportDirectory: () async => directory,
    );
    final original = image.Image(width: 1000, height: 1000);
    image.fill(original, color: image.ColorRgb8(255, 255, 255));
    final asset = (await tester.runAsync(
      () => repository.importFile(
        projectId: project,
        documentId: document,
        fileName: 'page.png',
        bytes: Uint8List.fromList(image.encodePng(original)),
      ),
    ))!.single;
    await SegmentRepository(db).importSegments(document, const [
      SegmentImportRow(source: 'Hello world', translation: 'Hola mundo'),
    ], provenance: 'test');
    final segment = (await db.select(db.segments).getSingle());
    final region = await repository.createRegion(
      assetId: asset.id,
      left: 0.1,
      top: 0.1,
      width: 0.2,
      height: 0.02,
      name: 'PDF 1',
    );
    await repository.setSegmentsForRegion(region, [segment.id]);
    final result = (await tester.runAsync(
      () => buildVisualPdf(
        repository: repository,
        assets: [asset],
        direction: TextDirection.ltr,
        strings: AppLocalizationsEn(),
        report: (_) {},
      ),
    ))!;
    expect(result.regions, 1);
    expect(result.overflows, 0);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          visualAssetRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: VisualContextDialog(
              projectId: project,
              documentId: document,
              segments: [segment],
              embedded: true,
              compactControls: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Visual options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Overlay translations'));
    await tester.pumpAndSettle();
    final overlay = find.byWidgetPredicate(
      (widget) =>
          widget is CustomPaint &&
          widget.painter?.runtimeType.toString() == '_TranslationPainter',
    );
    for (
      var attempt = 0;
      attempt < 30 && overlay.evaluate().isEmpty;
      attempt++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      await tester.pump(const Duration(milliseconds: 30));
    }
    expect(overlay, findsOneWidget);
    await SegmentRepository(
      db,
    ).updateDraft(segment.id, List.filled(100, 'translation').join(' '));
    await tester.tap(find.byTooltip('Visual options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export visual PDF'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Prepare PDF'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    for (var attempt = 0; attempt < 50; attempt++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      await tester.pump(const Duration(milliseconds: 30));
      if (find.text('Review export').evaluate().isNotEmpty) break;
    }
    expect(
      find.text(AppLocalizationsEn().visualPdfOverflow(1)),
      findsOneWidget,
    );
    expect(
      find.text(AppLocalizationsEn().visualPdfNoTranslations),
      findsNothing,
    );
    await tester.tap(find.text('Cancel').last);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('documento usa coordenadas seguras y conserva áreas omitidas', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final db = KotobaDatabase(NativeDatabase.memory());
      final directory = await Directory.systemTemp.createTemp(
        'kotoba-document-',
      );
      try {
        final project = await ProjectRepository(
          db,
        ).create(name: 'Documento', sourceLanguage: 'en', targetLanguage: 'es');
        final document = (await db.select(db.documents).getSingle()).id;
        final repository = VisualAssetRepository(
          db,
          supportDirectory: () async => directory,
        );
        final original = image.Image(width: 500, height: 500);
        image.fill(original, color: image.ColorRgb8(255, 255, 255));
        image.fillRect(
          original,
          x1: 200,
          y1: 70,
          x2: 205,
          y2: 75,
          color: image.ColorRgb8(0, 0, 0),
        );
        image.fillRect(
          original,
          x1: 200,
          y1: 150,
          x2: 205,
          y2: 155,
          color: image.ColorRgb8(0, 0, 0),
        );
        final asset = (await repository.importFile(
          projectId: project,
          documentId: document,
          fileName: 'page.png',
          bytes: Uint8List.fromList(image.encodePng(original)),
        )).single;
        final segments = SegmentRepository(db);
        await segments.importSegments(document, [
          const SegmentImportRow(
            source: 'Hello',
            translation: 'Hola',
            metadata: {
              'page': 1,
              'ocr': {'x': 20, 'y': 40, 'width': 200, 'height': 40},
            },
          ),
          SegmentImportRow(
            source: 'Long',
            translation: List.filled(100, 'traducción').join(' '),
            metadata: const {
              'page': 1,
              'ocr': {'x': 20, 'y': 120, 'width': 200, 'height': 40},
            },
          ),
          const SegmentImportRow(
            source: 'Overlap one',
            translation: 'Primero',
            metadata: {
              'page': 1,
              'ocr': {'x': 20, 'y': 200, 'width': 200, 'height': 40},
            },
          ),
          const SegmentImportRow(
            source: 'Overlap two',
            translation: 'Segundo',
            metadata: {
              'page': 1,
              'ocr': {'x': 50, 'y': 210, 'width': 200, 'height': 40},
            },
          ),
          const SegmentImportRow(
            source: 'No position',
            translation: 'Sin posición',
            metadata: {'page': 1},
          ),
          const SegmentImportRow(
            source: 'Other page',
            translation: 'Otra página',
            metadata: {
              'page': 2,
              'ocr': {'x': 20, 'y': 40, 'width': 200, 'height': 40},
            },
          ),
        ], provenance: 'visual:pdf-text-or-ocr');
        Future<({Uint8List bytes, int overflows, int regions, int unplaced})>
        export() => buildVisualPdf(
          repository: repository,
          assets: [asset],
          direction: TextDirection.ltr,
          strings: AppLocalizationsEn(),
          report: (_) {},
          mode: VisualLayoutMode.document,
        );
        final result = await export();
        expect(result.regions, 1);
        expect(result.overflows, 1);
        expect(result.unplaced, 3);
        final pdf = await PdfDocument.openData(result.bytes);
        try {
          final rendered = (await pdf.pages.single.render())!;
          try {
            final changed = (72 * 500 + 202) * 4;
            final preserved = (152 * 500 + 202) * 4;
            expect(rendered.pixels.sublist(changed, changed + 3), [
              255,
              255,
              255,
            ]);
            expect(rendered.pixels.sublist(preserved, preserved + 3), [
              0,
              0,
              0,
            ]);
          } finally {
            rendered.dispose();
          }
        } finally {
          await pdf.dispose();
        }
        final rows = await db.select(db.segments).get();
        final manual = await repository.createRegion(
          assetId: asset.id,
          left: 0.5,
          top: 0.6,
          width: 0.4,
          height: 0.15,
        );
        await repository.setSegmentsForRegion(manual, [
          rows.firstWhere((segment) => segment.sourceText == 'No position').id,
        ]);
        final withManual = await export();
        expect(withManual.regions, 2);
        expect(withManual.overflows, 1);
        expect(withManual.unplaced, 2);
        await repository.setSegmentsForRegion(manual, []);
        final conflicting = await repository.createRegion(
          assetId: asset.id,
          left: 0.1,
          top: 0.25,
          width: 0.3,
          height: 0.1,
        );
        final noPosition = rows.firstWhere(
          (segment) => segment.sourceText == 'No position',
        );
        await repository.setSegmentsForRegion(conflicting, [noPosition.id]);
        final withConflict = await export();
        expect(withConflict.regions, 1);
        expect(withConflict.overflows, 0);
        expect(withConflict.unplaced, 4);
        await repository.deleteRegion(conflicting);
        await repository.setSegmentsForRegion(manual, [noPosition.id]);
        original.setPixelRgb(0, 0, 230, 230, 230);
        final nextPage = (await repository.importFile(
          projectId: project,
          documentId: document,
          fileName: 'page-2.png',
          bytes: Uint8List.fromList(image.encodePng(original)),
        )).singleWhere((page) => page.originalName == 'page-2.png');
        final moved = await repository.createRegion(
          assetId: nextPage.id,
          left: 0.5,
          top: 0.6,
          width: 0.4,
          height: 0.15,
        );
        await repository.setSegmentsForRegion(moved, [
          rows.firstWhere((segment) => segment.sourceText == 'Hello').id,
        ]);
        final firstPage = await export();
        expect(firstPage.regions, 1);
        final secondPage = await buildVisualPdf(
          repository: repository,
          assets: [nextPage],
          direction: TextDirection.ltr,
          strings: AppLocalizationsEn(),
          report: (_) {},
          mode: VisualLayoutMode.document,
        );
        expect(secondPage.regions, 2);
        expect(secondPage.unplaced, 0);
        original.setPixelRgb(0, 0, 220, 220, 220);
        final lastPage = (await repository.importFile(
          projectId: project,
          documentId: document,
          fileName: 'page-3.png',
          bytes: Uint8List.fromList(image.encodePng(original)),
        )).singleWhere((page) => page.originalName == 'page-3.png');
        await segments.importSegments(document, const [
          SegmentImportRow(
            source: 'Outside',
            translation: 'Fuera',
            metadata: {
              'page': 3,
              'ocr': {'x': -1, 'y': 0, 'width': 20, 'height': 20},
            },
          ),
        ], provenance: 'visual:pdf-text-or-ocr');
        final unplacedOnly = await buildVisualPdf(
          repository: repository,
          assets: [lastPage],
          direction: TextDirection.ltr,
          strings: AppLocalizationsEn(),
          report: (_) {},
          mode: VisualLayoutMode.document,
        );
        expect(unplacedOnly.regions, 0);
        expect(unplacedOnly.unplaced, 1);
      } finally {
        await db.close();
        await directory.delete(recursive: true);
      }
    });
  });

  for (final language in ['es', 'en']) {
    testWidgets('modo documento se previsualiza y exporta en $language', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 820);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final db = KotobaDatabase(NativeDatabase.memory());
      final directory = (await tester.runAsync(
        () => Directory.systemTemp.createTemp('kotoba-document-preview-'),
      ))!;
      addTearDown(() async {
        await db.close();
        await directory.delete(recursive: true);
      });
      final project = await ProjectRepository(
        db,
      ).create(name: 'Documento', sourceLanguage: 'en', targetLanguage: 'es');
      final document = (await db.select(db.documents).getSingle()).id;
      final repository = VisualAssetRepository(
        db,
        supportDirectory: () async => directory,
      );
      final original = image.Image(width: 500, height: 500);
      image.fill(original, color: image.ColorRgb8(255, 255, 255));
      await tester.runAsync(
        () => repository.importFile(
          projectId: project,
          documentId: document,
          fileName: 'page.png',
          bytes: Uint8List.fromList(image.encodePng(original)),
        ),
      );
      await SegmentRepository(db).importSegments(document, const [
        SegmentImportRow(
          source: 'Hello',
          translation: 'Hola',
          metadata: {
            'page': 1,
            'ocr': {'x': 20, 'y': 40, 'width': 200, 'height': 40},
          },
        ),
        SegmentImportRow(
          source: 'Invalid position',
          translation: 'Posición inválida',
          metadata: {
            'page': 1,
            'ocr': {'x': -1, 'y': 40, 'width': 200, 'height': 40},
          },
        ),
      ], provenance: 'visual:pdf-text-or-ocr');
      final segments = await db.select(db.segments).get();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            visualAssetRepositoryProvider.overrideWithValue(repository),
          ],
          child: MaterialApp(
            locale: Locale(language),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: VisualContextDialog(
                projectId: project,
                documentId: document,
                segments: segments,
                embedded: true,
                compactControls: true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('visual-layout-mode')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byWidgetPredicate(
          (widget) =>
              widget is CheckedPopupMenuItem<VisualLayoutMode> &&
              widget.value == VisualLayoutMode.document,
        ),
      );
      await tester.pumpAndSettle();
      for (
        var attempt = 0;
        attempt < 20 &&
            find
                .byKey(const ValueKey('document-layout-overlay'))
                .evaluate()
                .isEmpty;
        attempt++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 30)),
        );
        await tester.pump(const Duration(milliseconds: 30));
      }
      expect(
        find.byKey(const ValueKey('document-layout-overlay')),
        findsOneWidget,
      );
      expect(
        find.textContaining(
          language == 'es'
              ? '1 segmentos sin área utilizable'
              : '1 segments have no usable area',
        ),
        findsOneWidget,
      );
      await tester.tap(
        find.byTooltip(
          language == 'es' ? 'Opciones visuales' : 'Visual options',
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(
          language == 'es' ? 'Exportar PDF visual' : 'Export visual PDF',
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining(
          language == 'es'
              ? 'coordenadas del texto extraído'
              : 'extracted text coordinates',
        ),
        findsOneWidget,
      );
      await tester.tap(
        find.text(language == 'es' ? 'Preparar PDF' : 'Prepare PDF'),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(language == 'es' ? 'Continuar' : 'Continue'));
      for (var attempt = 0; attempt < 50; attempt++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 30)),
        );
        await tester.pump(const Duration(milliseconds: 30));
        if (find
            .text(language == 'es' ? 'Revisa la exportación' : 'Review export')
            .evaluate()
            .isNotEmpty) {
          break;
        }
      }
      expect(
        find.text(language == 'es' ? 'Revisa la exportación' : 'Review export'),
        findsOneWidget,
      );
      expect(
        find.textContaining(
          language == 'es'
              ? '1 segmentos sin área utilizable'
              : '1 segments have no usable area',
        ),
        findsWidgets,
      );
      await tester.tap(
        find.text(language == 'es' ? 'Cancelar' : 'Cancel').last,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('exporta páginas ordenadas y superpone regiones vinculadas', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final db = KotobaDatabase(NativeDatabase.memory());
      final directory = await Directory.systemTemp.createTemp('kotoba-pdf-');
      try {
        final project = await ProjectRepository(
          db,
        ).create(name: 'PDF', sourceLanguage: 'en', targetLanguage: 'es');
        final document = (await db.select(db.documents).getSingle()).id;
        final repository = VisualAssetRepository(
          db,
          supportDirectory: () async => directory,
        );
        final firstImage = image.Image(width: 120, height: 100);
        image.fill(firstImage, color: image.ColorRgb8(255, 255, 255));
        image.fillRect(
          firstImage,
          x1: 42,
          y1: 42,
          x2: 48,
          y2: 48,
          color: image.ColorRgb8(255, 0, 0),
        );
        for (final point in [(x: 44, y: 36), (x: 60, y: 50), (x: 76, y: 63)]) {
          image.fillRect(
            firstImage,
            x1: point.x - 1,
            y1: point.y - 1,
            x2: point.x + 1,
            y2: point.y + 1,
            color: image.ColorRgb8(0, 0, 0),
          );
        }
        final secondImage = image.Image(width: 120, height: 100);
        image.fill(secondImage, color: image.ColorRgb8(0, 0, 255));
        final page1 = image.encodePng(firstImage);
        final page2 = image.encodePng(secondImage);
        final archive = Archive()
          ..addFile(ArchiveFile('1.png', page1.length, page1))
          ..addFile(ArchiveFile('2.png', page2.length, page2));
        final assets = await repository.importFile(
          projectId: project,
          documentId: document,
          fileName: 'pages.zip',
          bytes: Uint8List.fromList(ZipEncoder().encode(archive)),
        );
        final segments = SegmentRepository(db);
        await segments.importSegments(document, const [
          SegmentImportRow(source: 'original', translation: 'Hola'),
          SegmentImportRow(source: 'sin región', translation: 'No visible'),
        ], provenance: 'test');
        final rows = await db.select(db.segments).get();
        final region = await repository.createRegion(
          assetId: assets.first.id,
          left: 0.1,
          top: 0.1,
          width: 0.8,
          height: 0.8,
          polygon: const [(x: 0.1, y: 0.1), (x: 0.9, y: 0.1), (x: 0.5, y: 0.9)],
        );
        await repository.setSegmentsForRegion(region, [rows.first.id]);
        final result = await buildVisualPdf(
          repository: repository,
          assets: assets,
          direction: TextDirection.ltr,
          strings: AppLocalizationsEn(),
          report: (_) {},
        );
        expect(result.regions, 1);
        expect(result.overflows, 0);
        final pdf = await PdfDocument.openData(result.bytes);
        try {
          expect(pdf.pages, hasLength(2));
          expect(pdf.pages.first.width, 120);
          expect(pdf.pages.first.height, 100);
          final rendered = await pdf.pages.first.render();
          expect(rendered, isNotNull);
          try {
            final offset = (45 * 120 + 45) * 4;
            final pixel = rendered!.pixels.sublist(offset, offset + 3);
            expect(pixel, isNot([0, 0, 255]));
            final backgroundOffset = (30 * 120 + 45) * 4;
            expect(
              rendered.pixels.sublist(backgroundOffset, backgroundOffset + 3),
              [255, 255, 255],
            );
          } finally {
            rendered!.dispose();
          }
          final second = await pdf.pages.last.render();
          expect(second, isNotNull);
          try {
            expect(second!.pixels.sublist(0, 3), [255, 0, 0]);
          } finally {
            second!.dispose();
          }
        } finally {
          await pdf.dispose();
        }

        final rectanglePage = image.Image(width: 120, height: 100);
        image.fill(rectanglePage, color: image.ColorRgb8(0, 0, 0));
        image.fillRect(
          rectanglePage,
          x1: 24,
          y1: 24,
          x2: 96,
          y2: 76,
          color: image.ColorRgb8(255, 255, 255),
        );
        final rectangleAsset = (await repository.importFile(
          projectId: project,
          documentId: document,
          fileName: 'rectangle.png',
          bytes: Uint8List.fromList(image.encodePng(rectanglePage)),
        )).singleWhere((asset) => asset.originalName == 'rectangle.png');
        final rectangleOverlay = await repository.createRegion(
          assetId: rectangleAsset.id,
          left: 0.16,
          top: 0.15,
          width: 0.68,
          height: 0.7,
        );
        await repository.setSegmentsForRegion(rectangleOverlay, [
          rows.first.id,
        ]);
        final rectangleResult = await buildVisualPdf(
          repository: repository,
          assets: [rectangleAsset],
          direction: TextDirection.ltr,
          strings: AppLocalizationsEn(),
          report: (_) {},
        );
        final rectanglePdf = await PdfDocument.openData(rectangleResult.bytes);
        try {
          final rendered = await rectanglePdf.pages.single.render();
          expect(rendered, isNotNull);
          try {
            final cornerOffset = (16 * 120 + 20) * 4;
            expect(rendered!.pixels.sublist(cornerOffset, cornerOffset + 3), [
              255,
              255,
              255,
            ]);
          } finally {
            rendered!.dispose();
          }
        } finally {
          await rectanglePdf.dispose();
        }

        final rectangle = await repository.createRegion(
          assetId: assets.last.id,
          left: 0.1,
          top: 0.1,
          width: 0.8,
          height: 0.8,
        );
        await segments.updateDraft(
          rows.last.id,
          List.filled(200, 'largo').join(' '),
        );
        await repository.setSegmentsForRegion(rectangle, [rows.last.id]);
        // Old OCR guides were mistakenly treated as typesetting regions.
        final autoGuide = await repository.createRegion(
          assetId: assets.last.id,
          left: 0.1,
          top: 0.1,
          width: 0.2,
          height: 0.2,
          name: 'OCR 77',
        );
        await repository.setSegmentsForRegion(autoGuide, [rows.first.id]);
        final overflowing = await buildVisualPdf(
          repository: repository,
          assets: [assets.last],
          direction: TextDirection.ltr,
          strings: AppLocalizationsEn(),
          report: (_) {},
        );
        expect(overflowing.regions, 0);
        expect(overflowing.overflows, 1);
        final untouched = await File(
          await repository.managedPath(assets.last),
        ).readAsBytes();
        expect(untouched, orderedEquals(page2));

        final tooLarge = assets.first.copyWith(width: 30000, height: 2000);
        await expectLater(
          buildVisualPdf(
            repository: repository,
            assets: [tooLarge],
            direction: TextDirection.ltr,
            strings: AppLocalizationsEn(),
            report: (_) {},
          ),
          throwsA(
            isA<StateError>().having(
              (e) => e.message,
              'message',
              contains('20 million pixels'),
            ),
          ),
        );
        await File(await repository.managedPath(assets.first)).delete();
        await expectLater(
          buildVisualPdf(
            repository: repository,
            assets: [assets.first],
            direction: TextDirection.ltr,
            strings: AppLocalizationsEn(),
            report: (_) {},
          ),
          throwsA(isA<FileSystemException>()),
        );
      } finally {
        await db.close();
        await directory.delete(recursive: true);
      }
    });
  });

  for (final compact in [false, true]) {
    for (final language in ['es', 'en']) {
      testWidgets(
        'exportación permite cancelar en visor ${compact ? 'compacto' : 'ancho'} ($language)',
        (tester) async {
          tester.view.physicalSize = compact
              ? const Size(500, 900)
              : const Size(1200, 900);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          final db = KotobaDatabase(NativeDatabase.memory());
          final directory = (await tester.runAsync(
            () => Directory.systemTemp.createTemp('kotoba-pdf-ui-'),
          ))!;
          addTearDown(() async {
            await db.close();
            await directory.delete(recursive: true);
          });
          final project = await ProjectRepository(
            db,
          ).create(name: 'PDF', sourceLanguage: 'en', targetLanguage: 'es');
          final document = (await db.select(db.documents).getSingle()).id;
          final repository = VisualAssetRepository(
            db,
            supportDirectory: () async => directory,
          );
          final bytes = Uint8List.fromList(
            image.encodePng(image.Image(width: 100, height: 100)),
          );
          await tester.runAsync(
            () => repository.importFile(
              projectId: project,
              documentId: document,
              fileName: 'page.png',
              bytes: bytes,
            ),
          );
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                databaseProvider.overrideWithValue(db),
                visualAssetRepositoryProvider.overrideWithValue(repository),
              ],
              child: MaterialApp(
                locale: Locale(language),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: Scaffold(
                  body: VisualContextDialog(
                    projectId: project,
                    documentId: document,
                    segments: const [],
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          if (!compact) {
            final count = language == 'es' ? '0 regiones' : '0 regions';
            expect(find.text(count), findsNothing);
            await tester.tap(
              find.byTooltip(
                language == 'es'
                    ? 'Globos y segmentos'
                    : 'Balloons and segments',
              ),
            );
            await tester.pumpAndSettle();
            expect(find.text(count), findsOneWidget);
            await tester.tap(
              find.byTooltip(language == 'es' ? 'Ver página' : 'View page'),
            );
            await tester.pumpAndSettle();
          }
          if (compact) {
            await tester.tap(
              find.byTooltip(
                language == 'es' ? 'Opciones visuales' : 'Visual options',
              ),
            );
            await tester.pumpAndSettle();
          }
          await tester.tap(
            find.text(
              language == 'es' ? 'Exportar PDF visual' : 'Export visual PDF',
            ),
          );
          await tester.pumpAndSettle();
          if (language == 'en') {
            expect(
              find.textContaining(
                'Do not use this feature to hide confidential information.',
              ),
              findsOneWidget,
            );
          }
          await tester.tap(
            find.text(language == 'es' ? 'Preparar PDF' : 'Prepare PDF'),
          );
          await tester.pumpAndSettle();
          expect(
            find.text(language == 'es' ? 'Rango de páginas' : 'Page range'),
            findsOneWidget,
          );
          await tester.enterText(find.byType(TextFormField).first, '2');
          await tester.tap(
            find.text(language == 'es' ? 'Continuar' : 'Continue'),
          );
          await tester.pumpAndSettle();
          expect(
            find.text(
              language == 'es'
                  ? 'Introduce una página válida.'
                  : 'Enter a valid page.',
            ),
            findsOneWidget,
          );
          await tester.tap(find.text(language == 'es' ? 'Cancelar' : 'Cancel'));
          await tester.pumpAndSettle();
          expect(
            find.text(language == 'es' ? 'Rango de páginas' : 'Page range'),
            findsNothing,
          );
          expect(await db.select(db.mediaAssets).get(), hasLength(1));
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pumpAndSettle();
        },
      );
    }
  }
}
