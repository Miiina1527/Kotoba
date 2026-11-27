enum SegmentProblemKind {
  taggedAdd,
  collectionCreation,
  missingVisualPage,
  importLimit,
  noSourceRows,
  ocrCoordinates,
  ocrOutsidePage,
  splitParts,
  mergeCount,
  segmentUnavailable,
  differentDocuments,
  segmentMissing,
  nothingToUndo,
  undoChanged,
  emptyTranslation,
  taggedOperation,
  confirmFirst,
  invalidMetadata,
}

abstract interface class SegmentProblem {
  SegmentProblemKind get kind;
  int? get value;
}

class SegmentArgumentError extends ArgumentError implements SegmentProblem {
  SegmentArgumentError(this.kind, super.message, {this.value});
  @override
  final SegmentProblemKind kind;
  @override
  final int? value;
}

class SegmentStateError extends StateError implements SegmentProblem {
  SegmentStateError(this.kind, super.message, {this.value});
  @override
  final SegmentProblemKind kind;
  @override
  final int? value;
}

class SegmentFormatException extends FormatException implements SegmentProblem {
  const SegmentFormatException(this.kind, super.message, {this.value});
  @override
  final SegmentProblemKind kind;
  @override
  final int? value;
}
