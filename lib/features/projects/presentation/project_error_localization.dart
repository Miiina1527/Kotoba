import '../../../l10n/generated/app_localizations.dart';
import '../data/project_problem.dart';

String localizeProjectError(AppLocalizations strings, Object error) {
  if (error is! ProjectArgumentError) return '$error';
  return switch (error.kind) {
    ProjectProblemKind.projectName => strings.projectNameRequired,
    ProjectProblemKind.languagesRequired => strings.projectLanguagesRequired,
    ProjectProblemKind.languagesMustDiffer =>
      strings.projectLanguagesMustDiffer,
    ProjectProblemKind.emptyName => strings.projectEmptyName,
    ProjectProblemKind.documentTitle => strings.documentTitleRequired,
    ProjectProblemKind.memoryPairs => strings.projectMemoryPairs,
  };
}
