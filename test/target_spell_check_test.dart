import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/domain/target_spell_check.dart';
import 'package:kotoba/features/editor/presentation/segment_editor_card.dart';
import 'package:kotoba/features/editor/presentation/spell_check_error_localization.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

class RecordingSpellCheck implements SpellCheckService {
  Locale? locale;
  String? text;

  @override
  Future<List<SuggestionSpan>?> fetchSpellCheckSuggestions(
    Locale locale,
    String text,
  ) async {
    this.locale = locale;
    this.text = text;
    return const [];
  }
}

void main() {
  for (final compact in [false, true]) {
    testWidgets(
      'muestra errores Windows y actualiza la configuración compacto=$compact',
      (tester) async {
        final db = KotobaDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final projectId = await ProjectRepository(db).create(
          name: 'Proyecto',
          sourceLanguage: 'en',
          targetLanguage: 'es-MX',
        );
        final document = await db.select(db.documents).getSingle();
        await SegmentRepository(db).addSegments(document.id, ['Original']);
        final segment = await db.select(db.segments).getSingle();
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(WindowsSpellCheckService.channel, (
          call,
        ) async {
          throw PlatformException(
            code: 'unsupported',
            message: 'Sin diccionario',
          );
        });
        addTearDown(
          () => messenger.setMockMethodCallHandler(
            WindowsSpellCheckService.channel,
            null,
          ),
        );

        Widget app(TargetPlatform platform, bool tagged) => ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            locale: const Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(platform: platform),
            home: Scaffold(
              body: SegmentEditorCard(
                projectId: projectId,
                segment: segment,
                visibleNumber: 1,
                showSuggestions: false,
                onFocused: () {},
                onDraftChanged: (_) {},
                isSelected: false,
                onSelected: (_) {},
                onActiveChanged: (_, _) async {},
                onDelete: (_) async {},
                compact: compact,
                taggedXliff: tagged,
              ),
            ),
          ),
        );
        await tester.pumpWidget(app(TargetPlatform.windows, false));
        await tester.pumpAndSettle();
        TargetSpellCheckService service() =>
            tester
                    .widget<TextField>(find.byType(TextField))
                    .spellCheckConfiguration!
                    .spellCheckService!
                as TargetSpellCheckService;
        final oldService = service();
        expect(oldService.maskTags, isFalse);
        await oldService.fetchSpellCheckSuggestions(
          const Locale('es'),
          'prueva',
        );
        await tester.pump();
        expect(
          find.text(
            'Error del corrector: No hay diccionario de Windows para el idioma de destino. Instálalo en la configuración de idioma de Windows.',
          ),
          findsOneWidget,
        );
        await tester.pumpWidget(app(TargetPlatform.windows, true));
        await tester.pumpAndSettle();
        expect(service().maskTags, isTrue);
        expect(
          find.textContaining('No hay diccionario de Windows'),
          findsNothing,
        );
        await oldService.fetchSpellCheckSuggestions(
          const Locale('es'),
          'prueva',
        );
        await tester.pump();
        expect(
          find.textContaining('No hay diccionario de Windows'),
          findsNothing,
        );
        final windowsService = service();
        await tester.pumpWidget(app(TargetPlatform.android, true));
        await tester.pumpAndSettle();
        expect(service(), isNot(same(windowsService)));
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 1));
      },
    );

    testWidgets('configura corrector Android en editor compacto=$compact', (
      tester,
    ) async {
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final projectId = await ProjectRepository(
        db,
      ).create(name: 'Proyecto', sourceLanguage: 'en', targetLanguage: 'es-MX');
      final document = await db.select(db.documents).getSingle();
      await SegmentRepository(db).addSegments(document.id, ['Original']);
      final segment = await db.select(db.segments).getSingle();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            locale: const Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(platform: TargetPlatform.android),
            home: Scaffold(
              body: SegmentEditorCard(
                projectId: projectId,
                segment: segment,
                visibleNumber: 1,
                showSuggestions: false,
                onFocused: () {},
                onDraftChanged: (_) {},
                isSelected: false,
                onSelected: (_) {},
                onActiveChanged: (_, _) async {},
                onDelete: (_) async {},
                compact: compact,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final field = tester.widget<TextField>(find.byType(TextField));
      final service = field.spellCheckConfiguration?.spellCheckService;
      expect(service, isA<TargetSpellCheckService>());
      expect(
        (service! as TargetSpellCheckService).targetLocale,
        const Locale('es', 'MX'),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    });
  }

  test('interpreta códigos de idioma y rechaza valores no compatibles', () {
    expect(targetSpellCheckLocale('es-MX'), const Locale('es', 'MX'));
    expect(
      targetSpellCheckLocale('zh_Hant_TW'),
      const Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'TW',
      ),
    );
    expect(targetSpellCheckLocale('Español'), isNull);
    expect(targetSpellCheckLocale(''), isNull);
  });

  test(
    'consulta el diccionario del destino y no el idioma de la interfaz',
    () async {
      final delegate = RecordingSpellCheck();
      final service = TargetSpellCheckService(
        const Locale('es', 'MX'),
        delegate: delegate,
      );
      expect(
        await service.fetchSpellCheckSuggestions(const Locale('en'), 'prueva'),
        isEmpty,
      );
      expect(delegate.locale, const Locale('es', 'MX'));
      expect(delegate.text, 'prueva');
    },
  );

  test('excluye marcadores CAT sin alterar posiciones UTF-16', () async {
    final delegate = RecordingSpellCheck();
    final service = TargetSpellCheckService(
      const Locale('es'),
      delegate: delegate,
      maskTags: true,
    );
    const text = '😀 [[KOTOBA:1]] prueva';
    await service.fetchSpellCheckSuggestions(const Locale('en'), text);
    expect(delegate.text!.length, text.length);
    expect(delegate.text, '😀 ${' ' * 12} prueva');
    expect(delegate.locale, const Locale('es'));
  });

  test('corrector Windows usa rangos UTF-16 y muestra errores', () async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final errors = <Object?>[];
    final service = WindowsSpellCheckService(onError: errors.add);
    messenger.setMockMethodCallHandler(WindowsSpellCheckService.channel, (
      call,
    ) async {
      expect(call.method, 'check');
      expect(call.arguments['language'], 'es-MX');
      return [
        {
          'start': 3,
          'length': 6,
          'suggestions': ['prueba'],
        },
      ];
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(
        WindowsSpellCheckService.channel,
        null,
      ),
    );
    final result = await service.fetchSpellCheckSuggestions(
      const Locale('es', 'MX'),
      '😀 prueva',
    );
    expect(result, [
      const SuggestionSpan(TextRange(start: 3, end: 9), ['prueba']),
    ]);
    expect(errors.last, isNull);
    messenger.setMockMethodCallHandler(WindowsSpellCheckService.channel, (
      call,
    ) async {
      throw PlatformException(
        code: 'unsupported',
        message: 'Diccionario no disponible',
      );
    });
    expect(
      await service.fetchSpellCheckSuggestions(
        const Locale('es', 'MX'),
        'prueva',
      ),
      isNull,
    );
    final english = lookupAppLocalizations(const Locale('en'));
    expect(
      localizeSpellCheckError(english, errors.last!),
      contains('No Windows dictionary'),
    );
    messenger.setMockMethodCallHandler(
      WindowsSpellCheckService.channel,
      (call) async => [
        {
          'start': 20,
          'length': 3,
          'suggestions': ['a'],
        },
      ],
    );
    expect(
      await service.fetchSpellCheckSuggestions(
        const Locale('es', 'MX'),
        'prueva',
      ),
      isNull,
    );
    expect(
      localizeSpellCheckError(english, errors.last!),
      contains('invalid range'),
    );
    expect(
      localizeSpellCheckError(
        english,
        PlatformException(code: 'unexpected', message: 'detail'),
      ),
      'detail',
    );
  });
}
