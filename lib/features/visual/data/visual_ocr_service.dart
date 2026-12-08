import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:winrt_ocr_flutter/winrt_ocr_flutter.dart';
import 'web_ocr_stub.dart' if (dart.library.js_interop) 'web_ocr.dart';

class VisualOcrUnsupportedError extends UnsupportedError {
  VisualOcrUnsupportedError()
    : super('El reconocimiento OCR está disponible en Windows y Android.');
}

class VisualOcrText {
  const VisualOcrText({required this.text, this.boundingBox});

  final String text;
  final ({double x, double y, double width, double height})? boundingBox;
}

class VisualOcrService {
  VisualOcrService(String sourceLanguage)
    : _webOcr = kIsWeb ? WebOcrEngine(sourceLanguage) : null,
      _androidRecognizer = !kIsWeb && Platform.isAndroid
          ? TextRecognizer(script: _scriptForLanguage(sourceLanguage))
          : null;

  final TextRecognizer? _androidRecognizer;
  final WebOcrEngine? _webOcr;

  static bool get isSupported =>
      kIsWeb || Platform.isAndroid || Platform.isWindows;

  Future<List<VisualOcrText>> recognizeBytes(Uint8List bytes) async {
    final engine = _webOcr;
    if (engine == null) throw VisualOcrUnsupportedError();
    final data = jsonDecode(await engine.recognize(bytes)) as List<dynamic>;
    return data.map((item) {
      final row = item as Map<String, dynamic>;
      return VisualOcrText(
        text: row['text'] as String,
        boundingBox: (
          x: (row['x'] as num).toDouble(),
          y: (row['y'] as num).toDouble(),
          width: (row['width'] as num).toDouble(),
          height: (row['height'] as num).toDouble(),
        ),
      );
    }).toList();
  }

  Future<List<VisualOcrText>> recognize(String imagePath) async {
    if (!kIsWeb && Platform.isWindows) {
      final text = await WinrtOcr.recognizeText(imagePath);
      return text
          .split(RegExp(r'\r?\n'))
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .map((line) => VisualOcrText(text: line))
          .toList(growable: false);
    }

    final recognizer = _androidRecognizer;
    if (recognizer == null) {
      throw VisualOcrUnsupportedError();
    }

    final result = await recognizer.processImage(
      InputImage.fromFilePath(imagePath),
    );
    return result.blocks
        .map((block) {
          final box = block.boundingBox;
          final boundingBox =
              box.left >= 0 &&
                  box.top >= 0 &&
                  box.width > 0 &&
                  box.height > 0 &&
                  box.right.isFinite &&
                  box.bottom.isFinite
              ? (x: box.left, y: box.top, width: box.width, height: box.height)
              : null;
          return VisualOcrText(
            text: block.text.trim(),
            boundingBox: boundingBox,
          );
        })
        .where((block) => block.text.isNotEmpty)
        .toList(growable: false);
  }

  Future<void> close() async {
    await _webOcr?.close();
    await _androidRecognizer?.close();
  }

  static TextRecognitionScript _scriptForLanguage(String language) {
    final normalized = language.trim().toLowerCase();
    if (normalized == 'ja' ||
        normalized.startsWith('ja-') ||
        normalized.contains('japanese') ||
        normalized.contains('日本語') ||
        normalized.contains('沖縄')) {
      return TextRecognitionScript.japanese;
    }
    if (normalized == 'zh' ||
        normalized.startsWith('zh-') ||
        normalized.contains('chinese') ||
        normalized.contains('中文')) {
      return TextRecognitionScript.chinese;
    }
    if (normalized == 'ko' ||
        normalized.startsWith('ko-') ||
        normalized.contains('korean') ||
        normalized.contains('한국어')) {
      return TextRecognitionScript.korean;
    }
    if (normalized == 'hi' || normalized.startsWith('hi-')) {
      return TextRecognitionScript.devanagiri;
    }
    return TextRecognitionScript.latin;
  }
}
