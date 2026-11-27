import '../../../l10n/generated/app_localizations.dart';
import '../../editor/presentation/segment_file_error_localization.dart';
import '../../projects/data/project_problem.dart';
import '../../projects/presentation/project_error_localization.dart';
import '../data/resource_problem.dart';
import '../domain/cat_exchange.dart';

String localizeResourceError(AppLocalizations strings, Object error) {
  if (error is ProjectArgumentError) {
    return localizeProjectError(strings, error);
  }
  if (error is CatExchangeEmptyException) {
    return strings.resourceNoBilingualUnits(error.format.name.toUpperCase());
  }
  if (error is! ResourceArgumentError) {
    return localizeSegmentFileError(strings, error);
  }
  return switch (error.kind) {
    ResourceProblemKind.emptyName => strings.editorialEmptyName,
    ResourceProblemKind.memoryLanguages => strings.resourceMemoryLanguages,
    ResourceProblemKind.memoryLimit => strings.resourceMemoryLimit,
    ResourceProblemKind.noPairs => strings.resourceNoPairs,
    ResourceProblemKind.missingTerm => strings.resourceMissingTerm,
    ResourceProblemKind.noTerms => strings.resourceNoTerms,
    ResourceProblemKind.termLimit => strings.resourceTermLimit,
    ResourceProblemKind.glossaryLanguages => strings.resourceGlossaryLanguages,
  };
}
