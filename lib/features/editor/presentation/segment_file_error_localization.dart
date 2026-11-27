import '../../../l10n/generated/app_localizations.dart';
import '../domain/segment_file_problem.dart';
import '../../resources/domain/cat_exchange.dart';
import 'segment_error_localization.dart';

String localizeSegmentFileError(AppLocalizations strings, Object error) {
  if (error is CatExchangeEmptyException) {
    return strings.resourceNoBilingualUnits(error.format.name.toUpperCase());
  }
  if (error is! SegmentFileException) {
    return localizeSegmentError(strings, error);
  }
  final value = '${error.value}';
  return switch (error.kind) {
    SegmentFileProblemKind.fileRows => strings.segmentFileRows(value),
    SegmentFileProblemKind.fileColumns => strings.segmentFileColumns(value),
    SegmentFileProblemKind.fileUnits => strings.segmentFileUnits(value),
    SegmentFileProblemKind.unsupportedSpreadsheet =>
      strings.segmentUnsupportedSpreadsheet(value),
    SegmentFileProblemKind.noSheets => strings.segmentNoSheets,
    SegmentFileProblemKind.missingSheet => strings.segmentMissingSheet(value),
    SegmentFileProblemKind.sheetRows => strings.segmentSheetRows(value),
    SegmentFileProblemKind.sheetColumns => strings.segmentSheetColumns(value),
  };
}
