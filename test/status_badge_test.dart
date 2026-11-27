import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/widgets/status_badge.dart';
import 'package:kotoba/features/editor/domain/segment_status.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  test('editar un borrador vacio no crea confirmacion', () {
    expect(statusAfterEdit(newDraft: '', hasConfirmation: false), 'pending');
    expect(
      statusAfterEdit(newDraft: 'Traduccion', hasConfirmation: false),
      'in_progress',
    );
    expect(statusAfterEdit(newDraft: '', hasConfirmation: true), 'in_progress');
  });

  testWidgets('muestra la etiqueta de estado en espanol', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: StatusBadge(status: 'reviewed')),
      ),
    );
    expect(find.text('Revisado'), findsOneWidget);
  });
}
