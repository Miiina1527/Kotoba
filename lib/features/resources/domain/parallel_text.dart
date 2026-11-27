import 'dart:convert';
import 'dart:typed_data';
import 'parallel_problem.dart';

class ParallelText {
  static const maxBytes = 2 * 1024 * 1024;
  static const maxUnits = 5000;

  static List<String> parse(Uint8List bytes) {
    if (bytes.length > maxBytes) {
      throw const ParallelFormatException(
        ParallelProblemKind.textSize,
        'Cada archivo debe pesar como máximo 2 MB.',
      );
    }
    final text = utf8
        .decode(bytes, allowMalformed: false)
        .replaceFirst('\uFEFF', '');
    if (text.contains('\x00')) {
      throw const ParallelFormatException(
        ParallelProblemKind.invalidUtf8,
        'El archivo no parece ser texto UTF-8.',
      );
    }
    final lines = const LineSplitter()
        .convert(text)
        .where((line) => line.trim().isNotEmpty)
        .toList();
    if (lines.isEmpty) {
      throw const ParallelFormatException(
        ParallelProblemKind.noLines,
        'El archivo no contiene líneas.',
      );
    }
    if (lines.length > maxUnits) {
      throw const ParallelFormatException(
        ParallelProblemKind.lineLimit,
        'Cada archivo admite hasta 5000 líneas no vacías.',
      );
    }
    return lines;
  }
}
