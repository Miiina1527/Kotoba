import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:kotoba/features/visual/domain/visual_text_appearance.dart';

void main() {
  test('only inherits source appearance for the same writing system', () {
    expect(usesSameWritingSystem('Hello!', '¡Hola!'), isTrue);
    expect(usesSameWritingSystem('Привет', 'Здравствуйте'), isTrue);
    expect(usesSameWritingSystem('こんにちは', 'Hola'), isFalse);
    expect(usesSameWritingSystem('שלום', 'Hello'), isFalse);
    expect(usesSameWritingSystem('123', '456'), isFalse);
  });

  test('samples non-background blue ink from a same-script image', () {
    final bitmap = image.Image(width: 80, height: 80);
    image.fill(bitmap, color: image.ColorRgb8(255, 255, 255));
    image.fillRect(
      bitmap,
      x1: 24,
      y1: 24,
      x2: 56,
      y2: 56,
      color: image.ColorRgb8(35, 84, 210),
    );
    final color = estimateSourceInk(
      bitmap,
      left: 0,
      top: 0,
      width: 1,
      height: 1,
      background: Colors.white,
    );
    final argb = color.toARGB32();
    final red = (argb >> 16) & 0xff;
    final blue = argb & 0xff;
    expect(blue, greaterThan(red + 55));
  });

  test('chooses contrasting fallback on light and dark backgrounds', () {
    final light = defaultOverlayInk(Colors.white).computeLuminance();
    final dark = defaultOverlayInk(Colors.black).computeLuminance();
    expect(light, lessThan(0.1));
    expect(dark, greaterThan(0.8));
  });
}
