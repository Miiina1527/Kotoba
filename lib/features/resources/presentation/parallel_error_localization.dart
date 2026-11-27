import '../../../l10n/generated/app_localizations.dart';
import '../domain/parallel_problem.dart';
import 'resource_error_localization.dart';

String localizeParallelError(AppLocalizations strings, Object error) {
  if (error is! ParallelFormatException) {
    return localizeResourceError(strings, error);
  }
  return switch (error.kind) {
    ParallelProblemKind.textSize => strings.parallelTextSize,
    ParallelProblemKind.invalidUtf8 => strings.parallelInvalidUtf8,
    ParallelProblemKind.noLines => strings.parallelNoLines,
    ParallelProblemKind.lineLimit => strings.parallelLineLimit,
    ParallelProblemKind.unsupportedFile => strings.parallelUnsupportedFile,
    ParallelProblemKind.docxSize => strings.parallelDocxSize,
    ParallelProblemKind.docxFiles => strings.parallelDocxFiles,
    ParallelProblemKind.docxLinks => strings.parallelDocxLinks,
    ParallelProblemKind.docxXmlSize => strings.parallelDocxXmlSize,
    ParallelProblemKind.docxMainCount => strings.parallelDocxMainCount,
    ParallelProblemKind.docxMainInvalid => strings.parallelDocxMainInvalid,
    ParallelProblemKind.docxRead => strings.parallelDocxRead,
    ParallelProblemKind.docxDoctype => strings.parallelDocxDoctype,
    ParallelProblemKind.docxInvalid => strings.parallelDocxInvalid,
    ParallelProblemKind.docxBody => strings.parallelDocxBody,
    ParallelProblemKind.docxTrackedChanges =>
      strings.parallelDocxTrackedChanges,
    ParallelProblemKind.docxParagraphLimit =>
      strings.parallelDocxParagraphLimit,
    ParallelProblemKind.docxNoParagraphs => strings.parallelDocxNoParagraphs,
    ParallelProblemKind.pdfSize => strings.parallelPdfSize,
    ParallelProblemKind.pdfPages => strings.parallelPdfPages,
    ParallelProblemKind.pdfReadPage => strings.parallelPdfReadPage(
      error.value!,
    ),
    ParallelProblemKind.pdfTextSize => strings.parallelPdfTextSize,
    ParallelProblemKind.pdfInvalidCharacters =>
      strings.parallelPdfInvalidCharacters(error.value!),
    ParallelProblemKind.pdfLineLimit => strings.parallelPdfLineLimit,
    ParallelProblemKind.pdfNoText => strings.parallelPdfNoText,
  };
}
