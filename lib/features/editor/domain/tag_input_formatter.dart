import 'package:flutter/services.dart';

class TagInputFormatter extends TextInputFormatter {
  static final _tags = RegExp(r'\[\[KOTOBA:\d+(?::end)?\]\]');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final oldText = oldValue.text;
    final newText = newValue.text;
    var start = 0;
    while (start < oldText.length &&
        start < newText.length &&
        oldText.codeUnitAt(start) == newText.codeUnitAt(start)) {
      start++;
    }
    var oldEnd = oldText.length;
    var newEnd = newText.length;
    while (oldEnd > start &&
        newEnd > start &&
        oldText.codeUnitAt(oldEnd - 1) == newText.codeUnitAt(newEnd - 1)) {
      oldEnd--;
      newEnd--;
    }
    for (final tag in _tags.allMatches(oldText)) {
      final startInside = start > tag.start && start < tag.end;
      final endInside = oldEnd > tag.start && oldEnd < tag.end;
      if (startInside || endInside) return oldValue;
    }
    return newValue;
  }
}
