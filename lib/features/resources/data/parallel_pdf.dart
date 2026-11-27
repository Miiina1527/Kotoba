import 'dart:convert';
import 'dart:typed_data';

import 'package:pdfrx/pdfrx.dart';

import '../domain/parallel_document.dart';
import '../domain/parallel_text.dart';
import '../domain/parallel_problem.dart';

class ParallelPdf {
  static const maxBytes = 16 * 1024 * 1024;
  static const maxPages = 500;
  static const maxTextCharacters = 2 * 1024 * 1024;

  static Future<ParallelDocument> parse(
    Uint8List bytes, {
    void Function(int current, int total)? onProgress,
  }) async {
    if (bytes.length > maxBytes) {
      throw const ParallelFormatException(
        ParallelProblemKind.pdfSize,
        'El PDF supera 16 MB.',
      );
    }
    final pdf = await PdfDocument.openData(bytes);
    try {
      if (pdf.pages.length > maxPages) {
        throw const ParallelFormatException(
          ParallelProblemKind.pdfPages,
          'El PDF supera 500 páginas.',
        );
      }
      final units = <String>[];
      final noText = <int>[];
      var characters = 0;
      for (var index = 0; index < pdf.pages.length; index++) {
        onProgress?.call(index + 1, pdf.pages.length);
        final page = await pdf.pages[index].loadText();
        if (page == null) {
          throw ParallelFormatException(
            ParallelProblemKind.pdfReadPage,
            'No se pudo leer la página ${index + 1} del PDF.',
            value: index + 1,
          );
        }
        characters += page.fullText.length;
        if (characters > maxTextCharacters) {
          throw const ParallelFormatException(
            ParallelProblemKind.pdfTextSize,
            'El texto extraído del PDF supera el límite de 2 millones de caracteres.',
          );
        }
        final lines = const LineSplitter()
            .convert(page.fullText)
            .where((line) => line.trim().isNotEmpty)
            .toList();
        if (lines.isEmpty) noText.add(index + 1);
        if (lines.any(
          (line) => line.contains('\uFFFD') || line.contains('\x00'),
        )) {
          throw ParallelFormatException(
            ParallelProblemKind.pdfInvalidCharacters,
            'El texto de la página ${index + 1} contiene caracteres inválidos; revísalo o usa OCR antes de importar.',
            value: index + 1,
          );
        }
        units.addAll(lines);
        if (units.length > ParallelText.maxUnits) {
          throw const ParallelFormatException(
            ParallelProblemKind.pdfLineLimit,
            'El PDF supera 5000 líneas de texto.',
          );
        }
      }
      if (units.isEmpty) {
        throw const ParallelFormatException(
          ParallelProblemKind.pdfNoText,
          'El PDF no contiene texto seleccionable. Usa OCR y revisa el resultado antes de importarlo.',
        );
      }
      return ParallelDocument(
        units: units,
        issues: [
          const ParallelWarning(ParallelWarningKind.pdfLimitations),
          if (noText.isNotEmpty)
            ParallelWarning(ParallelWarningKind.pdfMissingText, pages: noText),
        ],
      );
    } finally {
      await pdf.dispose();
    }
  }
}
