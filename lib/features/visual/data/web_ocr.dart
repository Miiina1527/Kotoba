import 'dart:js_interop';
import 'dart:typed_data';

import 'web_ocr_error.dart';

@JS('kotobaOcrSupports')
external JSBoolean _supports(JSString language);

@JS('kotobaOcrStart')
external JSPromise<JSString> _start(JSString language);

@JS('kotobaOcrRecognize')
external JSPromise<JSString> _recognize(JSString id, JSUint8Array bytes);

@JS('kotobaOcrClose')
external JSPromise<JSAny?> _close(JSString id);

class WebOcrEngine {
  WebOcrEngine(this.language);

  final String language;
  JSString? _worker;

  Future<String> recognize(Uint8List bytes) async {
    if (!_supports(language.toJS).toDart) throw WebOcrLanguageError(language);
    final id = _worker ??= await _start(language.toJS).toDart;
    return (await _recognize(id, bytes.toJS).toDart).toDart;
  }

  Future<void> close() async {
    final worker = _worker;
    if (worker != null) await _close(worker).toDart;
  }
}
