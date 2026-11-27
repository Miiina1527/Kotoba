import '../../../l10n/generated/app_localizations.dart';
import '../domain/script_exporter.dart';
import '../domain/segment_import_model.dart';

String localizeScriptExportError(AppLocalizations strings, Object error) {
  if (error is ScriptExportException) {
    return switch (error.problem) {
      ScriptExportProblem.noContent => strings.exportNoContent,
      ScriptExportProblem.missingLanguages => strings.exportMissingLanguages,
      ScriptExportProblem.missingTemplate => strings.exportMissingTemplate,
    };
  }
  if (error is SegmentTemplateException) {
    return switch (error.problem) {
      SegmentTemplateProblem.invalid => strings.exportTemplateInvalid,
      SegmentTemplateProblem.incomplete => strings.exportTemplateIncomplete,
    };
  }
  return '$error';
}
