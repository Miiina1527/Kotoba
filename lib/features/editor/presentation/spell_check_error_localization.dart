import 'package:flutter/services.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../domain/target_spell_check.dart';

String localizeSpellCheckError(AppLocalizations strings, Object error) {
  if (error is MissingPluginException) return strings.spellMissingPlugin;
  if (error is WindowsSpellCheckFormatException) {
    return switch (error.problem) {
      WindowsSpellCheckFormatProblem.emptyResponse =>
        strings.spellEmptyResponse,
      WindowsSpellCheckFormatProblem.invalidResponse =>
        strings.spellInvalidResponse,
      WindowsSpellCheckFormatProblem.invalidRange => strings.spellInvalidRange,
    };
  }
  if (error is PlatformException) {
    return switch (error.code) {
      'invalid_request' => strings.spellInvalidRequest,
      'missing_input' => strings.spellMissingInput,
      'invalid_input' => strings.spellInvalidInput,
      'text_limit' => strings.spellTextLimit,
      'factory_failed' => strings.spellFactoryFailed,
      'dictionary_query_failed' => strings.spellDictionaryQuery,
      'dictionary_open_failed' => strings.spellDictionaryOpen,
      'unsupported' => strings.spellUnsupported,
      'check_failed' => strings.spellCheckFailed,
      'read_errors_failed' => strings.spellReadErrors,
      'invalid_range' => strings.spellInvalidRange,
      'too_many_errors' => strings.spellTooManyErrors,
      'suggest_failed' => strings.spellSuggestFailed,
      'read_suggestions_failed' => strings.spellReadSuggestions,
      'read_replacement_failed' => strings.spellReadReplacement,
      _ => error.message ?? error.code,
    };
  }
  return '$error';
}
