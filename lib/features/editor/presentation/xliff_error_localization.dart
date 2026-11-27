import '../../../l10n/generated/app_localizations.dart';
import '../domain/xliff_problem.dart';
import '../domain/xliff_tagged_document.dart';
import 'segment_error_localization.dart';

String localizeXliffError(AppLocalizations strings, Object error) {
  if (error is XliffSegmentFormatException) {
    return strings.xliffSegmentError(
      error.segment,
      localizeXliffError(strings, error.cause),
    );
  }
  if (error is XliffProblem) {
    final value = error.value ?? '';
    return switch (error.kind) {
      XliffProblemKind.encoding => strings.xliffEncoding,
      XliffProblemKind.version => strings.xliffVersion,
      XliffProblemKind.fileLanguages => strings.xliffFileLanguages,
      XliffProblemKind.segmentedSource => strings.xliffSegmentedSource,
      XliffProblemKind.invalidSegment => strings.xliffInvalidSegment,
      XliffProblemKind.noSegments => strings.xliffNoSegments,
      XliffProblemKind.nonTranslatable => strings.xliffNonTranslatable,
      XliffProblemKind.reservedMarker => strings.xliffReservedMarker,
      XliffProblemKind.unsupportedInline => strings.xliffUnsupportedInline(
        value,
      ),
      XliffProblemKind.canReorder => strings.xliffCanReorder,
      XliffProblemKind.markerNeedsMtype => strings.xliffMarkerNeedsMtype,
      XliffProblemKind.missingInlineId => strings.xliffMissingInlineId,
      XliffProblemKind.markerNeedsType => strings.xliffMarkerNeedsType(value),
      XliffProblemKind.isolatedCodes => strings.xliffIsolatedCodes,
      XliffProblemKind.anonymousMarkers => strings.xliffAnonymousMarkers,
      XliffProblemKind.inlineMustBeEmpty => strings.xliffInlineMustBeEmpty,
      XliffProblemKind.unsupportedSubflow => strings.xliffUnsupportedSubflow,
      XliffProblemKind.invalidItPosition => strings.xliffInvalidItPosition,
      XliffProblemKind.missingPairReference =>
        strings.xliffMissingPairReference,
      XliffProblemKind.duplicateInlineId => strings.xliffDuplicateInlineId(
        value,
      ),
      XliffProblemKind.unmatchedTarget => strings.xliffUnmatchedTarget(value),
      XliffProblemKind.duplicateTarget => strings.xliffDuplicateTarget(value),
      XliffProblemKind.unsupportedInlineNode =>
        strings.xliffUnsupportedInlineNode,
      XliffProblemKind.sizeLimit => strings.xliffSizeLimit,
      XliffProblemKind.segmentLimit => strings.xliffSegmentLimit,
      XliffProblemKind.noEditableSegments => strings.xliffNoEditableSegments,
      XliffProblemKind.projectLanguages => strings.xliffProjectLanguages,
      XliffProblemKind.documentNotEmpty => strings.xliffDocumentNotEmpty,
      XliffProblemKind.missingLink => strings.xliffMissingLink,
      XliffProblemKind.invalidLink => strings.xliffInvalidLink,
      XliffProblemKind.changedSegment => strings.xliffChangedSegment,
      XliffProblemKind.missingOriginal => strings.xliffMissingOriginal,
      XliffProblemKind.segmentMismatch => strings.xliffSegmentMismatch,
      XliffProblemKind.missingSegments => strings.xliffMissingSegments,
    };
  }
  if (error is! XliffValidationException) {
    return localizeSegmentError(strings, error);
  }
  final value = '${error.value}';
  final message = switch (error.kind) {
    XliffValidationErrorKind.protectedContent => strings.xliffProtectedTag(
      value,
    ),
    XliffValidationErrorKind.invalidMarker => strings.xliffInvalidMarker,
    XliffValidationErrorKind.identifierTooLong =>
      strings.xliffIdentifierTooLong,
    XliffValidationErrorKind.unknownTag => strings.xliffUnknownTag(value),
    XliffValidationErrorKind.incorrectClosing => strings.xliffIncorrectClosing(
      value,
    ),
    XliffValidationErrorKind.duplicateTag => strings.xliffDuplicateTag(value),
    XliffValidationErrorKind.duplicatePair => strings.xliffDuplicatePair(value),
    XliffValidationErrorKind.incorrectPairClosing =>
      strings.xliffIncorrectPairClosing(value),
    XliffValidationErrorKind.unclosedTag => strings.xliffUnclosedTag,
    XliffValidationErrorKind.missingTags => strings.xliffMissingTags,
  };
  final segment = error.segment;
  return segment == null
      ? message
      : strings.xliffSegmentError(segment, message);
}
