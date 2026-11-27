enum ParallelProblemKind {
  textSize,
  invalidUtf8,
  noLines,
  lineLimit,
  unsupportedFile,
  docxSize,
  docxFiles,
  docxLinks,
  docxXmlSize,
  docxMainCount,
  docxMainInvalid,
  docxRead,
  docxDoctype,
  docxInvalid,
  docxBody,
  docxTrackedChanges,
  docxParagraphLimit,
  docxNoParagraphs,
  pdfSize,
  pdfPages,
  pdfReadPage,
  pdfTextSize,
  pdfInvalidCharacters,
  pdfLineLimit,
  pdfNoText,
}

class ParallelFormatException extends FormatException {
  const ParallelFormatException(this.kind, super.message, {this.value});
  final ParallelProblemKind kind;
  final int? value;
}
