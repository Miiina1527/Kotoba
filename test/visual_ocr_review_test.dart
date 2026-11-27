import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/visual/presentation/visual_ocr_review_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

Widget _spanishApp(Widget child) => MaterialApp(
  locale: const Locale('es'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: child,
);

void main() {
  testWidgets('agrupa líneas compatibles y permite deshacer', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      _spanishApp(
        Scaffold(
          body: VisualOcrReviewDialog(
            drafts: [
              VisualOcrDraft(
                documentId: 'doc',
                documentTitle: 'PDF',
                pageIndex: 0,
                source: 'Una línea',
                boundingBox: (x: 10, y: 10, width: 90, height: 10),
              ),
              VisualOcrDraft(
                documentId: 'doc',
                documentTitle: 'PDF',
                pageIndex: 0,
                source: 'y su continuación.',
                boundingBox: (x: 10, y: 22, width: 80, height: 10),
              ),
              VisualOcrDraft(
                documentId: 'doc',
                documentTitle: 'PDF',
                pageIndex: 0,
                source: 'Otra columna',
                boundingBox: (x: 150, y: 34, width: 80, height: 10),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('Agrupar líneas similares'));
    await tester.pump();
    expect(find.text('Una línea y su continuación.'), findsOneWidget);
    expect(find.text('Otra columna'), findsOneWidget);
    await tester.tap(find.text('Deshacer agrupación'));
    await tester.pump();
    expect(find.text('Una línea'), findsOneWidget);
    expect(find.text('y su continuación.'), findsOneWidget);
  });

  testWidgets('une líneas de una página y conserva el área visual', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    List<VisualOcrDraft>? reviewed;
    await tester.pumpWidget(
      _spanishApp(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                reviewed = await showDialog<List<VisualOcrDraft>>(
                  context: context,
                  builder: (_) => VisualOcrReviewDialog(
                    drafts: [
                      VisualOcrDraft(
                        documentId: 'doc',
                        documentTitle: 'Documento',
                        pageIndex: 0,
                        source: 'Primera línea',
                        boundingBox: (x: 10, y: 20, width: 30, height: 10),
                      ),
                      VisualOcrDraft(
                        documentId: 'doc',
                        documentTitle: 'Documento',
                        pageIndex: 0,
                        source: 'segunda línea',
                        boundingBox: (x: 5, y: 35, width: 50, height: 10),
                      ),
                      VisualOcrDraft(
                        documentId: 'doc',
                        documentTitle: 'Documento',
                        pageIndex: 1,
                        source: 'Otra página',
                      ),
                    ],
                    pageErrors: const ['Página 7: error de ejemplo'],
                  ),
                );
              },
              child: const Text('Revisar'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Revisar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('No se pudo leer 1 página(s)'));
    await tester.pumpAndSettle();
    expect(find.text('Página 7: error de ejemplo'), findsOneWidget);
    final mergeFinder = find.byWidgetPredicate(
      (widget) =>
          widget is IconButton &&
          widget.tooltip == 'Unir con el segmento anterior',
    );
    final mergeButtons = tester.widgetList<IconButton>(mergeFinder).toList();
    expect(mergeButtons[0].onPressed, isNull);
    expect(mergeButtons[1].onPressed, isNotNull);
    expect(mergeButtons[2].onPressed, isNull);
    await tester.tap(mergeFinder.at(1));
    await tester.pumpAndSettle();
    expect(find.text('Primera línea segunda línea'), findsOneWidget);
    await tester.tap(find.text('Crear segmentos'));
    await tester.pumpAndSettle();
    expect(reviewed, hasLength(2));
    expect(reviewed!.first.source, 'Primera línea segunda línea');
    expect(reviewed!.first.boundingBox, (
      x: 5.0,
      y: 20.0,
      width: 50.0,
      height: 25.0,
    ));
  });

  testWidgets('eliminar una línea no cambia el texto de las demás', (
    tester,
  ) async {
    List<VisualOcrDraft>? reviewed;
    await tester.pumpWidget(
      _spanishApp(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                reviewed = await showDialog<List<VisualOcrDraft>>(
                  context: context,
                  builder: (_) => VisualOcrReviewDialog(
                    drafts: [
                      for (final text in ['Uno', 'Dos', 'Tres'])
                        VisualOcrDraft(
                          documentId: 'doc',
                          documentTitle: 'Documento',
                          pageIndex: 0,
                          source: text,
                        ),
                    ],
                  ),
                );
              },
              child: const Text('Revisar'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Revisar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(1), 'Dos corregido');
    await tester.tap(find.byTooltip('Quitar segmento detectado').first);
    await tester.pumpAndSettle();
    expect(find.text('Dos corregido'), findsOneWidget);
    expect(find.text('Tres'), findsOneWidget);
    await tester.tap(find.text('Crear segmentos'));
    await tester.pumpAndSettle();
    expect(reviewed!.map((draft) => draft.source), ['Dos corregido', 'Tres']);
  });

  testWidgets('permite editar el OCR antes de crear segmentos', (tester) async {
    List<VisualOcrDraft>? reviewed;
    await tester.pumpWidget(
      _spanishApp(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                reviewed = await showDialog<List<VisualOcrDraft>>(
                  context: context,
                  builder: (_) => VisualOcrReviewDialog(
                    drafts: [
                      VisualOcrDraft(
                        documentId: 'document-1',
                        documentTitle: 'Capítulo 1',
                        pageIndex: 0,
                        source: 'OCR erróneo',
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Revisar'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Revisar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Texto corregido');
    await tester.tap(find.text('Crear segmentos'));
    await tester.pumpAndSettle();

    expect(reviewed, hasLength(1));
    expect(reviewed!.single.source, 'Texto corregido');
    expect(reviewed!.single.documentId, 'document-1');
  });
}
