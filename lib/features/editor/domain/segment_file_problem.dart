enum SegmentFileProblemKind {
  fileRows,
  fileColumns,
  fileUnits,
  unsupportedSpreadsheet,
  noSheets,
  missingSheet,
  sheetRows,
  sheetColumns,
}

class SegmentFileException extends FormatException {
  const SegmentFileException(this.kind, super.message, {this.value});
  final SegmentFileProblemKind kind;
  final Object? value;
}
