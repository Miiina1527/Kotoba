import 'package:flutter/services.dart';

/// Kotoba supports both portrait and landscape on Android phones/tablets.
/// Keep this explicit so a previous portrait lock is cleared at startup.
const List<DeviceOrientation> kotobaAndroidOrientations = [
  DeviceOrientation.portraitUp,
  DeviceOrientation.portraitDown,
  DeviceOrientation.landscapeLeft,
  DeviceOrientation.landscapeRight,
];
