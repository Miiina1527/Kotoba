import 'dart:typed_data';

class WebOcrEngine {
  WebOcrEngine(String language);

  Future<String> recognize(Uint8List bytes) =>
      throw UnsupportedError('OCR web no disponible.');

  Future<void> close() async {}
}
