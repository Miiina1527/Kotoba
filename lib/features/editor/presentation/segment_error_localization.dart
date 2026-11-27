import '../../../l10n/generated/app_localizations.dart';
import '../domain/segment_problem.dart';

String localizeSegmentError(AppLocalizations strings, Object error) {
  if (error is! SegmentProblem) return '$error';
  return switch (error.kind) {
    SegmentProblemKind.taggedAdd => strings.segmentTaggedAdd,
    SegmentProblemKind.collectionCreation => strings.segmentCollectionCreation,
    SegmentProblemKind.missingVisualPage => strings.segmentMissingVisualPage(
      error.value!,
    ),
    SegmentProblemKind.importLimit => strings.segmentImportLimit,
    SegmentProblemKind.noSourceRows => strings.segmentNoSourceRows,
    SegmentProblemKind.ocrCoordinates => strings.segmentOcrCoordinates,
    SegmentProblemKind.ocrOutsidePage => strings.segmentOcrOutsidePage,
    SegmentProblemKind.splitParts => strings.segmentSplitParts,
    SegmentProblemKind.mergeCount => strings.segmentMergeCount,
    SegmentProblemKind.segmentUnavailable => strings.segmentUnavailable,
    SegmentProblemKind.differentDocuments => strings.segmentDifferentDocuments,
    SegmentProblemKind.segmentMissing => strings.segmentMissing,
    SegmentProblemKind.nothingToUndo => strings.segmentNothingToUndo,
    SegmentProblemKind.undoChanged => strings.segmentUndoChanged,
    SegmentProblemKind.emptyTranslation => strings.segmentEmptyTranslation,
    SegmentProblemKind.taggedOperation => strings.segmentTaggedOperation,
    SegmentProblemKind.confirmFirst => strings.segmentConfirmFirst,
    SegmentProblemKind.invalidMetadata => strings.segmentInvalidMetadata,
  };
}
