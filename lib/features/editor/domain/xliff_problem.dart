enum XliffProblemKind {
  encoding,
  version,
  fileLanguages,
  segmentedSource,
  invalidSegment,
  noSegments,
  nonTranslatable,
  reservedMarker,
  unsupportedInline,
  canReorder,
  markerNeedsMtype,
  missingInlineId,
  markerNeedsType,
  isolatedCodes,
  anonymousMarkers,
  inlineMustBeEmpty,
  unsupportedSubflow,
  invalidItPosition,
  missingPairReference,
  duplicateInlineId,
  unmatchedTarget,
  duplicateTarget,
  unsupportedInlineNode,
  sizeLimit,
  segmentLimit,
  noEditableSegments,
  projectLanguages,
  documentNotEmpty,
  missingLink,
  invalidLink,
  changedSegment,
  missingOriginal,
  segmentMismatch,
  missingSegments,
}

abstract interface class XliffProblem {
  XliffProblemKind get kind;
  String? get value;
}

class XliffFormatException extends FormatException implements XliffProblem {
  const XliffFormatException(this.kind, super.message, {this.value});

  @override
  final XliffProblemKind kind;
  @override
  final String? value;
}

class XliffStateError extends StateError implements XliffProblem {
  XliffStateError(this.kind, super.message, {this.value});

  @override
  final XliffProblemKind kind;
  @override
  final String? value;
}

class XliffSegmentFormatException extends FormatException {
  XliffSegmentFormatException(this.segment, this.cause)
    : super('Segmento $segment: $cause');

  final int segment;
  final FormatException cause;
}
