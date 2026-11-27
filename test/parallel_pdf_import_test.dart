import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/resources/data/translation_memory_repository.dart';
import 'package:kotoba/features/resources/presentation/resource_manager_dialog.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';
import 'package:pdf/widgets.dart' as pdf;
import 'package:pdfrx/pdfrx.dart';

final class _File extends PlatformFile {
  _File(this.name, this.bytes);
  @override
  final String name;
  final Uint8List bytes;
  @override
  Future<int?> length() async => bytes.length;
  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Picker extends FilePickerPlatform {
  _Picker(this.responses);
  final List<List<PlatformFile>> responses;
  @override
  Future<List<PlatformFile>> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async => responses.removeAt(0);
}

void main() {
  setUpAll(() async {
    Pdfrx.cacheDirectoryPath = Directory.systemTemp.path;
    await pdfrxFlutterInitialize();
  });
  for (final language in ['es', 'en']) {
    testWidgets('importa PDF revisado con aviso junto a TXT ($language)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final old = FilePickerPlatform.instance;
      final document = pdf.Document();
      document.addPage(pdf.Page(build: (_) => pdf.Text('Hello')));
      FilePickerPlatform.instance = _Picker([
        [_File('original.pdf', await document.save())],
        [_File('translated.txt', Uint8List.fromList(utf8.encode('Hola')))],
      ]);
      addTearDown(() => FilePickerPlatform.instance = old);
      final db = KotobaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final project = await ProjectRepository(
        db,
      ).create(name: 'Proyecto', sourceLanguage: 'en', targetLanguage: 'es');
      final repo = TranslationMemoryRepository(db);
      final id = await repo.create(
        name: 'Memoria',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            locale: Locale(language),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: ResourceManagerDialog(
                projectId: project,
                sourceLanguage: 'en',
                targetLanguage: 'es',
                embedded: true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(language == 'es' ? 'Memorias' : 'Memories'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Memoria'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(
          language == 'es'
              ? 'Alinear documentos TXT/DOCX/PDF'
              : 'Align TXT/DOCX/PDF documents',
        ),
      );
      await tester.pump();
      for (
        var i = 0;
        i < 120 &&
            find
                .text(
                  language == 'es'
                      ? 'Limitaciones de extracción'
                      : 'Extraction limitations',
                )
                .evaluate()
                .isEmpty;
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 25)),
        );
        await tester.pump(const Duration(milliseconds: 25));
      }
      expect(
        find.text(
          language == 'es'
              ? 'Limitaciones de extracción'
              : 'Extraction limitations',
        ),
        findsOneWidget,
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining(
          language == 'es'
              ? 'texto en imágenes'
              : 'Text in images is not recognized',
        ),
        findsOneWidget,
      );
      await tester.tap(
        find.text(language == 'es' ? 'Revisar alineación' : 'Review alignment'),
      );
      await tester.pumpAndSettle();
      expect(find.text('Hello'), findsOneWidget);
      expect(find.text('Hola'), findsOneWidget);
      await tester.tap(
        find.text(language == 'es' ? 'Par 1 revisado' : 'Pair 1 reviewed'),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(
          language == 'es'
              ? 'Importar pares revisados'
              : 'Import reviewed pairs',
        ),
      );
      await tester.pumpAndSettle();
      final entry = (await repo.entries(id)).single;
      expect((entry.sourceText, entry.targetText), ('Hello', 'Hola'));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    });
  }
}
