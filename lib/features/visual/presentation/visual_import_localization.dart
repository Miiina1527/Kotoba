import '../../../l10n/generated/app_localizations.dart';
import '../data/visual_asset_repository.dart';
import '../data/visual_problem.dart';
import '../data/visual_ocr_service.dart';
import '../data/web_ocr_error.dart';
import '../../editor/presentation/segment_error_localization.dart';

String localizeVisualError(AppLocalizations strings, Object error) {
  if (error is VisualOcrUnsupportedError) return strings.visualOcrUnsupported;
  if (error is WebOcrLanguageError) {
    return strings.visualOcrLanguageUnsupported(error.language);
  }
  if (error is VisualCleanupError) {
    return strings.visualCleanupError(
      localizeVisualError(strings, error.originalError),
      localizeVisualError(strings, error.cleanupError),
    );
  }
  if (error is! VisualProblem) return localizeSegmentError(strings, error);
  final value = error.value ?? '';
  return switch (error.kind) {
    VisualProblemKind.inputSize => strings.visualInputSize,
    VisualProblemKind.unsupportedFile => strings.visualUnsupportedFile,
    VisualProblemKind.noPages => strings.visualImportNoPages,
    VisualProblemKind.pageCount => strings.visualPageCountLimit,
    VisualProblemKind.pageSize => strings.visualPageSizeLimit(value),
    VisualProblemKind.totalPagesSize => strings.visualTotalPagesLimit,
    VisualProblemKind.duplicatePages => strings.visualDuplicatePages,
    VisualProblemKind.texSize => strings.visualTexSizeLimit,
    VisualProblemKind.texNoReferences => strings.visualTexNoReferences,
    VisualProblemKind.texReferenceCount => strings.visualTexReferenceCount,
    VisualProblemKind.texUnsafeReference => strings.visualTexUnsafeReference(
      value,
    ),
    VisualProblemKind.texMissingImage => strings.visualTexMissingImage(value),
    VisualProblemKind.texOutsideFolder => strings.visualTexOutsideFolder(value),
    VisualProblemKind.texImageSize => strings.visualTexImageSize(value),
    VisualProblemKind.texTotalSize => strings.visualTexTotalSize,
    VisualProblemKind.texPackageSize => strings.visualTexPackageSize,
    VisualProblemKind.regionOutsidePage => strings.visualRegionOutsidePage,
    VisualProblemKind.regionTooSmall => strings.visualRegionTooSmall,
    VisualProblemKind.invalidContour => strings.visualInvalidContour,
    VisualProblemKind.contourArea => strings.visualContourArea,
    VisualProblemKind.contourOutsidePage => strings.visualContourOutsidePage,
    VisualProblemKind.noContour => strings.visualNoContour,
    VisualProblemKind.invalidRegionLink => strings.visualInvalidRegionLink,
    VisualProblemKind.pdfNoPages => strings.visualPdfNoPages,
    VisualProblemKind.pdfPageCount => strings.visualPdfPageCount,
    VisualProblemKind.pdfInvalidDimensions =>
      strings.visualPdfInvalidDimensions(value),
    VisualProblemKind.pdfRender => strings.visualPdfRenderError(value),
    VisualProblemKind.archiveFileCount => strings.visualArchiveFileCount,
    VisualProblemKind.archiveUnsafePath => strings.visualArchiveUnsafePath(
      value,
    ),
    VisualProblemKind.archivePageSize => strings.visualArchivePageSize(value),
    VisualProblemKind.archiveTotalSize => strings.visualArchiveTotalSize,
    VisualProblemKind.archiveExtract => strings.visualArchiveExtract(value),
    VisualProblemKind.invalidImage => strings.visualInvalidImage(value),
    VisualProblemKind.imagePixelLimit => strings.visualImagePixelLimit(value),
    VisualProblemKind.imageDecode => strings.visualImageDecode(value),
    VisualProblemKind.imageFormat => strings.visualImageFormat(value),
    VisualProblemKind.lassoPixelLimit => strings.visualLassoPixelLimit,
    VisualProblemKind.lassoFileLimit => strings.visualLassoFileLimit,
    VisualProblemKind.lassoDecode => strings.visualLassoDecode,
    VisualProblemKind.lassoDimensions => strings.visualLassoDimensions,
    VisualProblemKind.pdfTextGeometry => strings.visualPdfTextGeometry,
    VisualProblemKind.pdfTextInvalid => strings.visualPdfTextInvalid,
    VisualProblemKind.pdfTextLine => strings.visualPdfTextLine,
    VisualProblemKind.pdfTextCoordinates => strings.visualPdfTextCoordinates,
    VisualProblemKind.storedContour => strings.visualStoredContour,
    VisualProblemKind.storedContourPoint => strings.visualStoredContourPoint,
  };
}

String localizeVisualImportPhase(
  AppLocalizations strings,
  VisualImportPhase phase,
) => switch (phase) {
  VisualImportPhase.extractingImages => strings.visualExtractingImages,
  VisualImportPhase.extractingPages => strings.visualExtractingPages,
  VisualImportPhase.validatingPages => strings.visualValidatingPages,
  VisualImportPhase.savingPages => strings.visualSavingPages,
  VisualImportPhase.extractingPdf => strings.visualExtractingPdf,
};
