import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/resources/presentation/parallel_alignment_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('divide, inserta huecos y exige confirmar descartes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(450, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ParallelAlignmentDialog(
            source: ['One Two'],
            target: ['Uno', 'Dos'],
            sourceName: 'a.txt',
            targetName: 'b.txt',
            sourceLanguage: 'en',
            targetLanguage: 'es',
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextFormField).first, 'One\nTwo');
    await tester.pump();
    await tester.tap(
      find.byTooltip('Dividir en salto de línea en Original (en)').first,
    );
    await tester.pumpAndSettle();
    expect(find.text('One'), findsOneWidget);
    await tester.tap(find.text('Par 1 revisado'));
    await tester.pump();
    await tester.tap(find.byTooltip('Insertar espacio en Original (en)').first);
    await tester.pumpAndSettle();
    expect(find.text('Pares revisados: 0 / 3'), findsOneWidget);
    await tester.tap(
      find.byTooltip('Quitar línea o espacio en Original (en)').first,
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byTooltip('Quitar línea o espacio en Original (en)').first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Descartar línea'), findsOneWidget);
    await tester.tap(find.text('Cancelar').last);
    await tester.pumpAndSettle();
    expect(find.text('One'), findsOneWidget);
  });
}
