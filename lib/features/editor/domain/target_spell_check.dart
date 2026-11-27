import 'dart:ui';

import 'package:flutter/services.dart';

Locale? targetSpellCheckLocale(String language) {
  final parts = language.trim().replaceAll('_', '-').split('-');
  if (!RegExp(r'^[A-Za-z]{2,3}$').hasMatch(parts.first)) return null;
  String? script;
  String? country;
  for (final part in parts.skip(1)) {
    if (script == null && RegExp(r'^[A-Za-z]{4}$').hasMatch(part)) {
      script = '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}';
    } else if (country == null &&
        RegExp(r'^([A-Za-z]{2}|[0-9]{3})$').hasMatch(part)) {
      country = part.toUpperCase();
    } else {
      return null;
    }
  }
  return Locale.fromSubtags(
    languageCode: parts.first.toLowerCase(),
    scriptCode: script,
    countryCode: country,
  );
}

class TargetSpellCheckService implements SpellCheckService {
  TargetSpellCheckService(
    this.targetLocale, {
    SpellCheckService? delegate,
    this.maskTags = false,
  }) : _delegate = delegate ?? DefaultSpellCheckService();

  final Locale targetLocale;
  final SpellCheckService _delegate;
  final bool maskTags;

  @override
  Future<List<SuggestionSpan>?> fetchSpellCheckSuggestions(
    Locale locale,
    String text,
  ) => _delegate.fetchSpellCheckSuggestions(
    targetLocale,
    maskTags
        ? text.replaceAllMapped(
            RegExp(r'\[\[KOTOBA:\d+(?::end)?\]\]'),
            (match) => ' ' * match[0]!.length,
          )
        : text,
  );
}

class WindowsSpellCheckService implements SpellCheckService {
  WindowsSpellCheckService({required this.onError});

  static const channel = MethodChannel('kotoba/windows_spell_check');
  final void Function(Object?) onError;

  @override
  Future<List<SuggestionSpan>?> fetchSpellCheckSuggestions(
    Locale locale,
    String text,
  ) async {
    if (text.isEmpty) return const [];
    try {
      final result = await channel.invokeListMethod<Object?>('check', {
        'language': locale.toLanguageTag(),
        'text': text,
      });
      if (result == null) {
        throw const WindowsSpellCheckFormatException(
          WindowsSpellCheckFormatProblem.emptyResponse,
        );
      }
      final spans = <SuggestionSpan>[];
      var previousEnd = 0;
      for (final item in result) {
        if (item is! Map ||
            item['start'] is! int ||
            item['length'] is! int ||
            item['suggestions'] is! List) {
          throw const WindowsSpellCheckFormatException(
            WindowsSpellCheckFormatProblem.invalidResponse,
          );
        }
        final start = item['start'] as int;
        final length = item['length'] as int;
        final suggestions = item['suggestions'] as List;
        if (start < previousEnd ||
            length <= 0 ||
            start + length > text.length ||
            suggestions.any((value) => value is! String)) {
          throw const WindowsSpellCheckFormatException(
            WindowsSpellCheckFormatProblem.invalidRange,
          );
        }
        spans.add(
          SuggestionSpan(
            TextRange(start: start, end: start + length),
            suggestions.cast<String>(),
          ),
        );
        previousEnd = start + length;
      }
      onError(null);
      return spans;
    } on PlatformException catch (error) {
      onError(error);
    } on MissingPluginException catch (error) {
      onError(error);
    } on WindowsSpellCheckFormatException catch (error) {
      onError(error);
    }

    return null;
  }
}

enum WindowsSpellCheckFormatProblem {
  emptyResponse,
  invalidResponse,
  invalidRange,
}

class WindowsSpellCheckFormatException extends FormatException {
  const WindowsSpellCheckFormatException(this.problem);
  final WindowsSpellCheckFormatProblem problem;
}
