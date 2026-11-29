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
import 'package:kotoba/features/visual/presentation/visual_context_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';
import 'package:kotoba/l10n/generated/app_localizations_en.dart';
import 'package:pdfrx/pdfrx.dart';

void main() {
  setUpAll(() async {
    Pdfrx.cacheDirectoryPath = Directory.systemTemp.path;
    await pdfrxFlutterInitialize();
  });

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
