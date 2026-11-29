import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/device_orientation.dart';

void main() {
  test('Android supports portrait and both landscape rotations', () {
    expect(kotobaAndroidOrientations, contains(DeviceOrientation.portraitUp));
    expect(kotobaAndroidOrientations, contains(DeviceOrientation.portraitDown));
    expect(
      kotobaAndroidOrientations,
      contains(DeviceOrientation.landscapeLeft),
    );
    expect(
      kotobaAndroidOrientations,
      contains(DeviceOrientation.landscapeRight),
    );
  });
}
