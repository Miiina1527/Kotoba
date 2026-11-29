import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:image/image.dart' as image;

/// Determine whether source typography is a sensible starting point for the
/// translated text. This is about the dominant *writing system*, not the
/// language: e.g. English -> Spanish can inherit styling, Japanese -> Spanish
/// cannot reliably inherit a Japanese typeface.
bool usesSameWritingSystem(String source, String target) {
  final sourceScript = _dominantScript(source);
  final targetScript = _dominantScript(target);
  return sourceScript != null && sourceScript == targetScript;
}

String? _dominantScript(String text) {
  final counts = <String, int>{};
  for (final rune in text.runes) {
    String? script;
    if (rune >= 0x3040 && rune <= 0x30ff) {
      script = 'japanese';
    } else if (rune >= 0x3400 && rune <= 0x9fff) {
      script = 'han';
    } else if (rune >= 0xac00 && rune <= 0xd7af) {
      script = 'hangul';
    } else if (rune >= 0x0400 && rune <= 0x052f) {
      script = 'cyrillic';
    } else if (rune >= 0x0370 && rune <= 0x03ff) {
      script = 'greek';
    } else if (rune >= 0x0590 && rune <= 0x05ff) {
      script = 'hebrew';
    } else if (rune >= 0x0600 && rune <= 0x06ff) {
      script = 'arabic';
    } else if (rune >= 0x0900 && rune <= 0x097f) {
      script = 'devanagari';
    } else if ((rune >= 0x0041 && rune <= 0x005a) ||
        (rune >= 0x0061 && rune <= 0x007a) ||
        (rune >= 0x00c0 && rune <= 0x024f)) {
      script = 'latin';
    }
    if (script != null) counts[script] = (counts[script] ?? 0) + 1;
  }
  if (counts.isEmpty) return null;
  // Japanese naturally mixes Kanji with Hiragana/Katakana.
  if (counts.containsKey('japanese')) {
    counts['japanese'] = counts['japanese']! + (counts.remove('han') ?? 0);
  }
  final sorted = counts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return sorted.first.key;
}

Color defaultOverlayInk(Color background) =>
    background.computeLuminance() < 0.45
    ? const Color(0xfff8f8f8)
    : const Color(0xff171717);

/// Best-effort *color* sampling for flat images. Raster images do not carry a
/// font family or reliable source text style; never claim an exact font match.
/// Sampling is restricted to the middle of the region to avoid panel borders.
Color estimateSourceInk(
  image.Image bitmap, {
  required double left,
  required double top,
  required double width,
  required double height,
  required Color background,
}) {
  final x0 = ((left + width * 0.12) * bitmap.width).floor().clamp(
    0,
    bitmap.width - 1,
  );
  final x1 = ((left + width * 0.88) * bitmap.width).ceil().clamp(
    0,
    bitmap.width - 1,
  );
  final y0 = ((top + height * 0.12) * bitmap.height).floor().clamp(
    0,
    bitmap.height - 1,
  );
  final y1 = ((top + height * 0.88) * bitmap.height).ceil().clamp(
    0,
    bitmap.height - 1,
  );
  if (x1 <= x0 || y1 <= y0) return defaultOverlayInk(background);
  final stepX = math.max(1, (x1 - x0) ~/ 90);
  final stepY = math.max(1, (y1 - y0) ~/ 90);
  final backgroundArgb = background.toARGB32();
  final br = (backgroundArgb >> 16) & 0xff;
  final bg = (backgroundArgb >> 8) & 0xff;
  final bb = backgroundArgb & 0xff;
  final buckets = <int, int>{};
  for (var y = y0; y <= y1; y += stepY) {
    for (var x = x0; x <= x1; x += stepX) {
      final pixel = bitmap.getPixel(x, y);
      final r = pixel.r.round();
      final g = pixel.g.round();
      final b = pixel.b.round();
      final difference = (r - br).abs() + (g - bg).abs() + (b - bb).abs();
      if (difference < 115) continue;
      // Group neighboring antialiased colors into the same rough palette.
      final key = ((r ~/ 24) << 16) | ((g ~/ 24) << 8) | (b ~/ 24);
      buckets[key] = (buckets[key] ?? 0) + 1;
    }
  }
  if (buckets.isEmpty) return defaultOverlayInk(background);
  final sorted = buckets.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  if (sorted.first.value < 3) return defaultOverlayInk(background);
  final key = sorted.first.key;
  final r = math.min(255, ((key >> 16) & 0xff) * 24 + 12);
  final g = math.min(255, ((key >> 8) & 0xff) * 24 + 12);
  final b = math.min(255, (key & 0xff) * 24 + 12);
  final ink = Color.fromARGB(255, r, g, b);
  final contrast =
      (ink.computeLuminance() + 0.05) / (background.computeLuminance() + 0.05);
  if (contrast > 0.5 && contrast < 2.0) return defaultOverlayInk(background);
  return ink;
}
