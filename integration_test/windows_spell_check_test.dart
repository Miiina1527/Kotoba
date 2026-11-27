import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kotoba/features/editor/domain/target_spell_check.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Windows native spell-check channel checks UTF-16 text', (
    tester,
  ) async {
    expect(Platform.isWindows, isTrue);
    final errors = <Object?>[];
    final service = WindowsSpellCheckService(onError: errors.add);
    final result = await service.fetchSpellCheckSuggestions(
      const Locale('en', 'US'),
      '😀 This is a mispelled word.',
    );
    expect(
      result,
      isNotNull,
      reason: 'English (US) Windows dictionary required: $errors',
    );
    expect(
      result,
      contains(
        isA<SuggestionSpan>()
            .having(
              (span) => span.range,
              'range',
              const TextRange(start: 13, end: 22),
            )
            .having(
              (span) => span.suggestions,
              'suggestions',
              contains('misspelled'),
            ),
      ),
    );
    expect(errors.last, isNull);
    final unsupported = await service.fetchSpellCheckSuggestions(
      const Locale('zz', 'ZZ'),
      'test',
    );
    expect(unsupported, isNull);
    expect(
      errors.last,
      isA<PlatformException>().having(
        (error) => error.code,
        'code',
        'unsupported',
      ),
    );
  });

  testWidgets('Windows text field underlines native spelling results', (
    tester,
  ) async {
    final service = TargetSpellCheckService(
      const Locale('en', 'US'),
      delegate: WindowsSpellCheckService(
        onError: (message) {
          if (message != null) fail('$message');
        },
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TextField(
            spellCheckConfiguration: SpellCheckConfiguration(
              spellCheckService: service,
            ),
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'mispelled');
    await tester.pump(const Duration(seconds: 2));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      final editable = tester.state<EditableTextState>(
        find.byType(EditableText),
      );
      if (editable.spellCheckResults?.suggestionSpans.isNotEmpty == true) break;
    }
    final editable = tester.state<EditableTextState>(find.byType(EditableText));
    expect(editable.spellCheckResults?.suggestionSpans, isNotEmpty);
    expect(
      editable.spellCheckResults!.suggestionSpans.single.range,
      const TextRange(start: 0, end: 9),
    );
  });
}
