import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/resources/data/parallel_pdf.dart';
import 'package:kotoba/features/resources/domain/parallel_problem.dart';
import 'package:kotoba/features/resources/presentation/parallel_error_localization.dart';
import 'package:kotoba/l10n/generated/app_localizations_en.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pdf;
import 'package:pdfrx/pdfrx.dart';

void main() {
  setUpAll(() async {
    Pdfrx.cacheDirectoryPath = Directory.systemTemp.path;
    await pdfrxFlutterInitialize();
  });

  test('extrae páginas ordenadas y señala páginas sin texto', () async {
    final document = pdf.Document();
    document.addPage(
      pdf.Page(
        pageFormat: PdfPageFormat.a4,
        build: (_) =>
            pdf.Column(children: [pdf.Text('Hello'), pdf.Text('World')]),
      ),
    );
    document.addPage(pdf.Page(build: (_) => pdf.Container()));
    document.addPage(pdf.Page(build: (_) => pdf.Text('Goodbye')));
    final progress = <(int, int)>[];
    final result = await ParallelPdf.parse(
      await document.save(),
      onProgress: (page, total) => progress.add((page, total)),
    );
    expect(result.units, ['Hello', 'World', 'Goodbye']);
    expect(result.warnings.last, contains('2'));
    expect(progress, [(1, 3), (2, 3), (3, 3)]);
  });

  test('rechaza PDF sin texto y archivos inválidos', () async {
    final document = pdf.Document();
    document.addPage(pdf.Page(build: (_) => pdf.Container()));
    await expectLater(
      ParallelPdf.parse(await document.save()),
      throwsA(
        isA<ParallelFormatException>().having(
          (error) => localizeParallelError(AppLocalizationsEn(), error),
          'English message',
          'The PDF contains no selectable text. Use OCR and review the result before importing.',
        ),
      ),
    );
    await expectLater(
      ParallelPdf.parse(Uint8List(ParallelPdf.maxBytes + 1)),
      throwsFormatException,
    );
  });
}
