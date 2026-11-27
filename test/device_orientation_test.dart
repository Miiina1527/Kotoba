import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/device_orientation.dart';

void main() {
  test('locks phones in portrait regardless of current orientation', () {
    expect(
      shouldLockAndroidPhonePortrait(
        physicalSize: const Size(1080, 2400),
        devicePixelRatio: 3,
      ),
      isTrue,
    );
    expect(
      shouldLockAndroidPhonePortrait(
        physicalSize: const Size(2400, 1080),
        devicePixelRatio: 3,
      ),
      isTrue,
    );
  });

  test('keeps tablets rotatable and ignores uninitialized metrics', () {
    expect(
      shouldLockAndroidPhonePortrait(
        physicalSize: const Size(1600, 2560),
        devicePixelRatio: 2,
      ),
      isFalse,
    );
    expect(
      shouldLockAndroidPhonePortrait(
        physicalSize: Size.zero,
        devicePixelRatio: 0,
      ),
      isFalse,
    );
  });
}
