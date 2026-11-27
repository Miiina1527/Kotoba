enum VisualProblemKind {
  inputSize,
  unsupportedFile,
  noPages,
  pageCount,
  pageSize,
  totalPagesSize,
  duplicatePages,
  texSize,
  texNoReferences,
  texReferenceCount,
  texUnsafeReference,
  texMissingImage,
  texOutsideFolder,
  texImageSize,
  texTotalSize,
  texPackageSize,
  regionOutsidePage,
  regionTooSmall,
  invalidContour,
  contourArea,
  contourOutsidePage,
  noContour,
  invalidRegionLink,
  pdfNoPages,
  pdfPageCount,
  pdfInvalidDimensions,
  pdfRender,
  archiveFileCount,
  archiveUnsafePath,
  archivePageSize,
  archiveTotalSize,
  archiveExtract,
  invalidImage,
  imagePixelLimit,
  imageDecode,
  imageFormat,
  lassoPixelLimit,
  lassoFileLimit,
  lassoDecode,
  lassoDimensions,
  pdfTextGeometry,
  pdfTextInvalid,
  pdfTextLine,
  pdfTextCoordinates,
  storedContour,
  storedContourPoint,
}

abstract interface class VisualProblem {
  VisualProblemKind get kind;
  String? get value;
}

class VisualFormatException extends FormatException implements VisualProblem {
  const VisualFormatException(this.kind, super.message, {this.value});
  @override
  final VisualProblemKind kind;
  @override
  final String? value;
}

class VisualArgumentError extends ArgumentError implements VisualProblem {
  VisualArgumentError(this.kind, super.message, {this.value});
  @override
  final VisualProblemKind kind;
  @override
  final String? value;
}

class VisualStateError extends StateError implements VisualProblem {
  VisualStateError(this.kind, super.message, {this.value});
  @override
  final VisualProblemKind kind;
  @override
  final String? value;
}

class VisualCleanupError extends StateError {
  VisualCleanupError(this.originalError, this.cleanupError)
    : super(
        'No se pudo registrar el archivo ($originalError) y fallo la limpieza local '
        '($cleanupError). Contacta soporte antes de volver a importar.',
      );
  final Object originalError;
  final Object cleanupError;
}
