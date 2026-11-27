import 'dart:convert';
import 'visual_problem.dart';
import 'dart:math' as math;

import 'package:pdfrx/pdfrx.dart';

import 'visual_ocr_service.dart';

List<VisualOcrText> extractPdfTextLines(
  PdfPageText text, {
  required double pageWidth,
  required double pageHeight,
  required int imageWidth,
  required int imageHeight,
  required bool coordinatesSupported,
}) {
  if (text.fullText.length != text.charRects.length) {
    throw const VisualFormatException(
      VisualProblemKind.pdfTextGeometry,
      'Las coordenadas del texto PDF son inválidas.',
    );
  }
  final lines = <VisualOcrText>[];
  for (final match in RegExp(r'[^\r\n]+').allMatches(text.fullText)) {
    final value = match.group(0)!.trim();
    if (value.isEmpty) continue;
    PdfRect? bounds;
    for (var index = match.start; index < match.end; index++) {
      final rect = text.charRects[index];
      if (rect.isEmpty ||
          !rect.left.isFinite ||
          !rect.right.isFinite ||
          !rect.top.isFinite ||
          !rect.bottom.isFinite) {
        continue;
      }
      bounds = bounds == null ? rect : bounds.merge(rect);
    }
    ({double x, double y, double width, double height})? box;
    if (coordinatesSupported && bounds != null) {
      final left = (bounds.left / pageWidth * imageWidth).clamp(
        0.0,
        imageWidth.toDouble(),
      );
      final right = (bounds.right / pageWidth * imageWidth).clamp(
        0.0,
        imageWidth.toDouble(),
      );
      final top = ((pageHeight - bounds.top) / pageHeight * imageHeight).clamp(
        0.0,
        imageHeight.toDouble(),
      );
      final bottom = ((pageHeight - bounds.bottom) / pageHeight * imageHeight)
          .clamp(0.0, imageHeight.toDouble());
      if (right > left && bottom > top) {
        box = (x: left, y: top, width: right - left, height: bottom - top);
      }
    }
    lines.add(VisualOcrText(text: value, boundingBox: box));
  }
  return lines;
}

String? encodePdfTextLines(List<VisualOcrText> lines) {
  final text = lines.map((line) => line.text).join(' ');
  final visible = text.runes
      .where((rune) => String.fromCharCode(rune).trim().isNotEmpty)
      .length;
  final replacements = text.runes
      .where((rune) => rune == 0xfffd || rune == 0)
      .length;
  if (visible < 8 || replacements > math.max(1, visible ~/ 20)) return null;
  return jsonEncode([
    for (final line in lines)
      {
        'text': line.text,
        if (line.boundingBox case final box?)
          'box': [box.x, box.y, box.width, box.height],
      },
  ]);
}

List<VisualOcrText> decodePdfTextLines(String encoded) {
  final decoded = jsonDecode(encoded);
  if (decoded is! List) {
    throw const VisualFormatException(
      VisualProblemKind.pdfTextInvalid,
      'Texto PDF inválido.',
    );
  }
  return decoded.map((item) {
    if (item is! Map ||
        item['text'] is! String ||
        (item['text'] as String).trim().isEmpty) {
      throw const VisualFormatException(
        VisualProblemKind.pdfTextLine,
        'Línea de texto PDF inválida.',
      );
    }
    final value = item['box'];
    ({double x, double y, double width, double height})? box;
    if (value != null) {
      if (value is! List || value.length != 4 || value.any((v) => v is! num)) {
        throw const VisualFormatException(
          VisualProblemKind.pdfTextCoordinates,
          'Coordenadas de texto PDF inválidas.',
        );
      }
      final numbers = value.cast<num>().map((v) => v.toDouble()).toList();
      if (numbers.any((v) => !v.isFinite) ||
          numbers[0] < 0 ||
          numbers[1] < 0 ||
          numbers[2] <= 0 ||
          numbers[3] <= 0) {
        throw const VisualFormatException(
          VisualProblemKind.pdfTextCoordinates,
          'Coordenadas de texto PDF inválidas.',
        );
      }
      box = (
        x: numbers[0],
        y: numbers[1],
        width: numbers[2],
        height: numbers[3],
      );
    }
    return VisualOcrText(text: item['text'] as String, boundingBox: box);
  }).toList();
}
