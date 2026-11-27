import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum LocaleStoreProblem { notInitialized, writeFailed }

class LocaleStoreError extends StateError {
  LocaleStoreError(this.problem, super.message);
  final LocaleStoreProblem problem;
}

class AppLocaleStore {
  AppLocaleStore._();

  static const _key = 'interface_language';
  static final ValueNotifier<Locale> locale = ValueNotifier(const Locale('es'));
  static SharedPreferences? _preferences;

  static Future<void> initialize() async {
    final preferences = await SharedPreferences.getInstance();
    final code = preferences.getString(_key);
    if (code != null && code != 'es' && code != 'en') {
      throw FormatException('Idioma de interfaz no reconocido: $code');
    }
    _preferences = preferences;
    locale.value = Locale(code ?? 'es');
  }

  static Future<void> setLanguage(String code) async {
    if (code != 'es' && code != 'en') {
      throw ArgumentError.value(code, 'code', 'Idioma no admitido.');
    }
    final preferences = _preferences;
    if (preferences == null) {
      throw LocaleStoreError(
        LocaleStoreProblem.notInitialized,
        'Preferencias no inicializadas.',
      );
    }
    if (!await preferences.setString(_key, code)) {
      throw LocaleStoreError(
        LocaleStoreProblem.writeFailed,
        'No se pudo escribir la preferencia.',
      );
    }
    locale.value = Locale(code);
  }
}
