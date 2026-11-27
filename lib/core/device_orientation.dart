import 'dart:ui';

bool shouldLockAndroidPhonePortrait({
  required Size physicalSize,
  required double devicePixelRatio,
}) =>
    devicePixelRatio > 0 &&
    physicalSize.shortestSide > 0 &&
    physicalSize.shortestSide / devicePixelRatio < 600;
