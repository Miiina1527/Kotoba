import 'dart:io';

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:winrt_ocr_flutter/winrt_ocr_flutter.dart';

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
    : _androidRecognizer = Platform.isAndroid
          ? TextRecognizer(script: _scriptForLanguage(sourceLanguage))
          : null;

  final TextRecognizer? _androidRecognizer;

  static bool get isSupported => Platform.isAndroid || Platform.isWindows;

  Future<List<VisualOcrText>> recognize(String imagePath) async {
    if (Platform.isWindows) {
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
