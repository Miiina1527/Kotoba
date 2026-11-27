import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:kotoba/features/visual/presentation/visual_polygon_editor.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('edita puntos, conserva cambios al fallar y guarda', (
    tester,
  ) async {
    final directory = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('kotoba-polygon-'),
    ))!;
    final file = File('${directory.path}${Platform.pathSeparator}page.png');
    await tester.runAsync(
      () => file.writeAsBytes(
        image.encodePng(image.Image(width: 400, height: 400)),
      ),
    );
    addTearDown(() => directory.delete(recursive: true));
    List<Offset>? saved;
    var attempts = 0;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showDialog<bool>(
                context: context,
                barrierDismissible: false,
                builder: (_) => VisualPolygonEditor(
                  imagePath: file.path,
                  imageWidth: 400,
                  imageHeight: 400,
                  points: const [
                    Offset(.2, .2),
                    Offset(.8, .2),
                    Offset(.5, .8),
                  ],
                  onSave: (points) async {
                    attempts++;
                    if (attempts == 1) throw StateError('fallo de prueba');
                    saved = points;
                  },
                ),
              ),
              child: const Text('Abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    final canvas = find.byKey(const ValueKey('polygon-editor-image'));
    final rect = tester.getRect(canvas);
    final first = rect.topLeft + Offset(rect.width * .2, rect.height * .2);
    await tester.tapAt(first);
    await tester.pump();
    expect(find.text('Punto 1 de 3'), findsOneWidget);
    await tester.tap(find.text('Añadir punto'));
    await tester.pump();
    expect(find.text('Punto 2 de 4'), findsOneWidget);
    await tester.tap(find.text('Eliminar punto'));
    await tester.pump();
    final gesture = await tester.startGesture(first);
    await gesture.moveBy(Offset(rect.width * .1, rect.height * .05));
    await gesture.moveBy(Offset(rect.width * .05, rect.height * .05));
    await gesture.up();
    await tester.pump();
    await tester.tap(find.text('Guardar contorno'));
    await tester.pumpAndSettle();
    expect(find.textContaining('fallo de prueba'), findsOneWidget);
    expect(find.text('Editar contorno'), findsOneWidget);
    await tester.tap(find.text('Guardar contorno'));
    await tester.pumpAndSettle();
    expect(find.text('Editar contorno'), findsNothing);
    expect(saved, hasLength(3));
    expect(saved!.first.dx, greaterThan(.3));
    expect(saved!.first.dy, greaterThan(.25));
  });
}
