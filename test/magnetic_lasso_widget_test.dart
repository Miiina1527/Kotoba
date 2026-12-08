import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/visual/data/visual_asset_repository.dart';
import 'package:kotoba/features/visual/presentation/visual_context_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  for (final compact in [false, true]) {
    testWidgets(
      'lazo magnético traza y guarda en visor ${compact ? 'compacto' : 'ancho'}',
      (tester) async {
        tester.view.physicalSize = compact
            ? const Size(500, 900)
            : const Size(1200, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final db = KotobaDatabase(NativeDatabase.memory());
        final directory = (await tester.runAsync(
          () => Directory.systemTemp.createTemp('kotoba-magnetic-ui-'),
        ))!;
        addTearDown(() async {
          await db.close();
          await directory.delete(recursive: true);
        });
        final project = await ProjectRepository(
          db,
        ).create(name: 'Lazo', sourceLanguage: 'ja', targetLanguage: 'es');
        final document = (await db.select(db.documents).getSingle()).id;
        final visuals = VisualAssetRepository(
          db,
          supportDirectory: () async => directory,
        );
        final page = image.Image(width: 400, height: 400);
        image.fill(page, color: image.ColorRgb8(255, 255, 255));
        image.fillRect(
          page,
          x1: 100,
          y1: 100,
          x2: 300,
          y2: 300,
          color: image.ColorRgb8(0, 0, 0),
        );
        final assets = await tester.runAsync(
          () => visuals.importFile(
            projectId: project,
            documentId: document,
            fileName: 'page.png',
            bytes: Uint8List.fromList(image.encodePng(page)),
          ),
        );
        final path = await visuals.managedPath(assets!.single);
        final recorder = ui.PictureRecorder();
        Canvas(recorder).drawColor(Colors.white, BlendMode.src);
        final picture = recorder.endRecording();
        final rendered = (await tester.runAsync(
          () => picture.toImage(400, 400),
        ))!;
        picture.dispose();
        tester.binding.imageCache.putIfAbsent(
          FileImage(File(path)),
          () => OneFrameImageStreamCompleter(
            SynchronousFuture(ImageInfo(image: rendered)),
          ),
        );
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              databaseProvider.overrideWithValue(db),
              visualAssetRepositoryProvider.overrideWithValue(visuals),
            ],
            child: MaterialApp(
              theme: ThemeData(platform: TargetPlatform.windows),
              locale: const Locale('es'),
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
        await tester.tap(find.byTooltip('Ampliar zoom'));
        await tester.pumpAndSettle();
        expect(find.text('125%'), findsOneWidget);
        await tester.tap(
          compact
              ? find.byTooltip('Dibujar región')
              : find.text('Dibujar región'),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Lazo magnético'));
        await tester.pump();
        for (
          var i = 0;
          i < 50 && find.text('Preparando lazo…').evaluate().isNotEmpty;
          i++
        ) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)),
          );
          await tester.pump();
        }
        expect(
          find.text('Traza cerca del borde; revisa el resultado.'),
          findsOneWidget,
        );
        final imageFinder = find.byWidgetPredicate(
          (widget) => widget is Image && widget.image is FileImage,
        );
        final rect = tester.getRect(imageFinder);
        Offset at(double x, double y) =>
            rect.topLeft + Offset(rect.width * x, rect.height * y);
        final gesture = await tester.startGesture(at(.23, .25));
        await gesture.moveTo(at(.77, .25));
        await gesture.moveTo(at(.77, .75));
        await gesture.moveTo(at(.23, .75));
        await gesture.up();
        await tester.pumpAndSettle();
        expect(find.text('125%'), findsOneWidget);
        final region = await db.select(db.visualRegions).getSingle();
        final points = jsonDecode(region.polygon!) as List<dynamic>;
        expect(points.length, greaterThan(20));
        final nearEdges = points.where((value) {
          final point = value as List<dynamic>;
          final x = (point[0] as num).toDouble();
          final y = (point[1] as num).toDouble();
          return (x - .25).abs() < .01 ||
              (x - .75).abs() < .01 ||
              (y - .25).abs() < .01 ||
              (y - .75).abs() < .01;
        }).length;
        expect(nearEdges / points.length, greaterThan(.8));
        expect(
          (points.first as List<dynamic>)[0] as double,
          inInclusiveRange(.24, .26),
        );
        expect(region.left, inInclusiveRange(.22, .26));
        expect(region.width, inInclusiveRange(.48, .56));
        await tester.tap(find.text('Lazo magnético'));
        await tester.pumpAndSettle();
        await tester.runAsync(() => File(path).delete());
        await tester.tap(find.text('Lazo magnético'));
        await tester.pump();
        for (
          var i = 0;
          i < 50 && find.text('Preparando lazo…').evaluate().isNotEmpty;
          i++
        ) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)),
          );
          await tester.pump();
        }
        expect(
          find.textContaining('No se pudo preparar el lazo magnético'),
          findsOneWidget,
        );
        expect(
          (await db.select(db.visualRegions).getSingle()).polygon,
          region.polygon,
        );
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
        tester.binding.imageCache.clear();
        tester.binding.imageCache.clearLiveImages();
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 300)),
        );
      },
    );
  }
}
