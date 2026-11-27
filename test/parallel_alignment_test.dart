import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/resources/data/translation_memory_repository.dart';
import 'package:kotoba/features/resources/domain/parallel_text.dart';
import 'package:kotoba/features/resources/presentation/parallel_alignment_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  test('lee líneas UTF-8 y rechaza entrada inválida o excesiva', () {
    expect(
      ParallelText.parse(
        Uint8List.fromList(utf8.encode('\uFEFFHola\r\n\n世界\n')),
      ),
      ['Hola', '世界'],
    );
    expect(
      () => ParallelText.parse(Uint8List.fromList([0xff])),
      throwsFormatException,
    );
    expect(
      () => ParallelText.parse(Uint8List.fromList(utf8.encode(' \n'))),
      throwsFormatException,
    );
    expect(
      () => ParallelText.parse(Uint8List(ParallelText.maxBytes + 1)),
      throwsFormatException,
    );
    expect(
      () => ParallelText.parse(
        Uint8List.fromList(utf8.encode(List.filled(5001, 'a').join('\n'))),
      ),
      throwsFormatException,
    );
  });

  testWidgets(
    'alineación requiere revisar y persiste solo los pares confirmados',
    (tester) async {
      tester.view.physicalSize = const Size(1000, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final repo = TranslationMemoryRepository(db);
      final memory = await repo.create(
        name: 'Prueba',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      List<TranslationMemoryImportRow>? result;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  result = await showDialog<List<TranslationMemoryImportRow>>(
                    context: context,
                    builder: (_) => const ParallelAlignmentDialog(
                      source: ['Hello', 'world', 'Bye'],
                      target: ['Hola mundo', 'Adiós'],
                      sourceName: 'source.txt',
                      targetName: 'target.txt',
                      sourceLanguage: 'en',
                      targetLanguage: 'es',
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
      await tester.tap(find.text('Importar pares revisados'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Revisa y marca el par 1'), findsOneWidget);
      await tester.tap(
        find.byTooltip('Unir con siguiente en Original (en)').first,
      );
      await tester.pumpAndSettle();
      expect(find.text('Hello world'), findsOneWidget);
      await tester.tap(find.text('Par 1 revisado'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Par 2 revisado'));
      await tester.tap(find.text('Par 2 revisado'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Importar pares revisados'));
      await tester.pumpAndSettle();
      expect(result, hasLength(2));
      expect(result!.first.source, 'Hello world');
      expect(result!.first.target, 'Hola mundo');
      expect(await repo.importEntries(memory, result!), 2);
      expect(await repo.importEntries(memory, result!), 0);
      expect(await repo.entries(memory), hasLength(2));
    },
  );

  testWidgets('un par incompleto no se importa y cancelar descarta cambios', (
    tester,
  ) async {
    List<TranslationMemoryImportRow>? result;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                result = await showDialog<List<TranslationMemoryImportRow>>(
                  context: context,
                  builder: (_) => const ParallelAlignmentDialog(
                    source: ['One', 'Two'],
                    target: ['Uno'],
                    sourceName: 'en.txt',
                    targetName: 'es.txt',
                    sourceLanguage: 'en',
                    targetLanguage: 'es',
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
    await tester.tap(find.text('Par 1 revisado'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Importar pares revisados'));
    await tester.pumpAndSettle();
    expect(find.textContaining('par 2 está incompleto'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(result, isNull);
  });
}
