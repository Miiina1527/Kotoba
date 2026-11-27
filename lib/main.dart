import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'core/device_orientation.dart';
import 'package:pdfrx/pdfrx.dart';

import 'app/kotoba_app.dart';
import 'core/widgets/kotoba_logo.dart';
import 'l10n/app_locale_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await pdfrxFlutterInitialize();
  await AppLogoStore.initialize();
  await AppLocaleStore.initialize();
  if (Platform.isAndroid) {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    if (shouldLockAndroidPhonePortrait(
      physicalSize: view.physicalSize,
      devicePixelRatio: view.devicePixelRatio,
    )) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
    }
  }
  runApp(const ProviderScope(child: KotobaApp()));
}
