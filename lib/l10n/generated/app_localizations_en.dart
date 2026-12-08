// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get languageMenu => 'Interface language';

  @override
  String get spanish => 'Español';

  @override
  String get englishPartial => 'English';

  @override
  String get editorAndContext => 'Editor + context';

  @override
  String languageSaveError(String error) {
    return 'Could not save the language: $error';
  }

  @override
  String get newProject => 'New project';

  @override
  String get blankProject => 'Blank project';

  @override
  String get fromVisual => 'From PDF or visual files';

  @override
  String get fromMemory => 'From translation memory';

  @override
  String get blankProjectHint => 'Start with an empty document.';

  @override
  String get fromVisualHint => 'Import pages and review the extracted text.';

  @override
  String get fromMemoryHint => 'Create segments from an existing memory.';

  @override
  String get firstProject => 'Create my first project';

  @override
  String get about => 'About';

  @override
  String get logoMenu => 'Application logo';

  @override
  String get chooseLogo => 'Choose logo';

  @override
  String get resetLogo => 'Restore default logo';

  @override
  String get backupMenu => 'Backups';

  @override
  String get createBackup => 'Create backup';

  @override
  String get restoreBackup => 'Restore empty library';

  @override
  String get workspaceTitle => 'Your translation workspace';

  @override
  String get portfolio => 'My portfolio';

  @override
  String get configurePortfolio => 'Configure portfolio link';

  @override
  String get portfolioUrl => 'Your website HTTPS address';

  @override
  String get portfolioInvalidUrl => 'Enter a valid URL starting with https://.';

  @override
  String portfolioError(String error) {
    return 'Could not open or save the portfolio: $error';
  }

  @override
  String get offlineDescription =>
      'Everything is stored on this device, without an account or internet connection.';

  @override
  String get searchProjects => 'Search projects';

  @override
  String libraryError(String error) {
    return 'Could not read the library: $error';
  }

  @override
  String get noProjects => 'There are no projects yet.';

  @override
  String get noResults => 'No results found.';

  @override
  String get emptyLibraryHint =>
      'Create a blank project, start with visual files, or use a translation memory.';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String updatedAt(String date) {
    return 'Updated: $date';
  }

  @override
  String get projectCreateTitle => 'New project';

  @override
  String get projectName => 'Name *';

  @override
  String get sourceLanguage => 'Source language';

  @override
  String get targetLanguage => 'Target language';

  @override
  String get optionalDescription => 'Description (optional)';

  @override
  String get cancel => 'Cancel';

  @override
  String get creating => 'Creating...';

  @override
  String get create => 'Create';

  @override
  String get searchLanguage => 'Search language';

  @override
  String get addCustomLanguage => 'Add custom language';

  @override
  String useLanguage(String language) {
    return 'Use “$language”';
  }

  @override
  String get languageNameOrCode => 'Language name or code';

  @override
  String get add => 'Add';

  @override
  String get documentCreateTitle => 'New document';

  @override
  String get documentTitle => 'Title';

  @override
  String workspaceOpenError(String error) {
    return 'Error opening project: $error';
  }

  @override
  String get projectNotFound => 'Project not found';

  @override
  String get backToLibrary => 'Back to library';

  @override
  String get projectTools => 'Project tools';

  @override
  String get addDocument => 'Add document';

  @override
  String get createDocument => 'Create document';

  @override
  String workspaceDocumentsError(String error) {
    return 'Error loading documents: $error';
  }

  @override
  String get document => 'Document';

  @override
  String get newDocument => 'New document';

  @override
  String get documents => 'Documents';

  @override
  String get page => 'Page';

  @override
  String get allPages => 'All pages';

  @override
  String pageNumber(String number) {
    return 'Page $number';
  }

  @override
  String get editor => 'Editor';

  @override
  String get visualContextUtilities => 'Context and tools';

  @override
  String get dockPanels => 'Split panels';

  @override
  String get dockInTabs => 'Dock in tabs';

  @override
  String get splitPanels => 'Split panels';

  @override
  String get dockedPanel => 'Docked panel';

  @override
  String get proposals => 'Suggestions';

  @override
  String get notes => 'Notes';

  @override
  String get glossaryAndMemory => 'Glossary and memory';

  @override
  String workspaceSegmentsError(String error) {
    return 'Error loading segments: $error';
  }

  @override
  String get previousSegment => 'Previous segment (Alt+Up)';

  @override
  String get nextSegment => 'Next segment (Alt+Down)';

  @override
  String get searchInDocument => 'Search in document';

  @override
  String get status => 'Status';

  @override
  String get import => 'Import';

  @override
  String get pasteText => 'Paste text';

  @override
  String get exportScript => 'Export script';

  @override
  String get importProtectedXliff => 'Import protected XLIFF';

  @override
  String get exportProtectedXliff => 'Export protected XLIFF';

  @override
  String get undo => 'Undo';

  @override
  String get importFile => 'Import a file';

  @override
  String get noSegmentsForFilters => 'No segments match these filters.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get emptyDocumentHint =>
      'A segment is a piece of text you can translate and review separately.';

  @override
  String get saveDraftsDone => 'Drafts saved.';

  @override
  String saveDraftsError(String error) {
    return 'Could not save changes: $error';
  }

  @override
  String operationReverted(String operation) {
    return '“$operation” operation reverted.';
  }

  @override
  String get segmentRestored => 'Segment restored.';

  @override
  String get segmentIgnored => 'Segment ignored.';

  @override
  String get restore => 'Restore';

  @override
  String get segmentDeleted => 'Segment permanently deleted.';

  @override
  String deleteSegmentError(String error) {
    return 'Could not delete: $error';
  }

  @override
  String get segmentsMergedUndo => 'Segments merged. You can undo this.';

  @override
  String get importCompletedUndo => 'Import complete. Undo if needed.';

  @override
  String get protectedXliffSummary =>
      'An empty document and matching project languages are required. Some text may be hidden or uneditable. Compatibility with memoQ and Wordfast is not certified. Keep a copy of the original file.';

  @override
  String get showDetails => 'Show details';

  @override
  String get protectedXliffWarning =>
      'Only XLIFF 2.0 with ph, pc, mrk and sc/ec pairs within one segment, or unsegmented XLIFF 1.2 with g, x, ph, mrk, it and bpt/ept or bx/ex pairs with rid are supported. Subflows are preserved without editing inside ph, bpt, ept or it and may contain translatable text that is not shown in the editor. On confirmation or export, changed translations must retain the original content of protected or non-translatable mrk; an existing different target may be kept unchanged. Reordering restrictions are not supported. An empty document and exact project languages are required. Other codes are rejected. memoQ and Wordfast variants are not certified. The original is retained for export; keep a separate copy too.';

  @override
  String get chooseFile => 'Choose file';

  @override
  String get chooseXliff => 'Choose XLIFF 1.2 or 2.0';

  @override
  String get xliffTooLarge => 'XLIFF exceeds 8 MB.';

  @override
  String protectedXliffImported(int count) {
    return 'Imported $count protected XLIFF segments.';
  }

  @override
  String protectedXliffImportError(String error) {
    return 'Could not import XLIFF: $error';
  }

  @override
  String protectedXliffExportError(String error) {
    return 'Could not export XLIFF: $error';
  }

  @override
  String scriptExportError(String error) {
    return 'Could not export script: $error';
  }

  @override
  String get corrector => 'Spell checker';

  @override
  String spellCheckError(String error) {
    return 'Spell-check error: $error';
  }

  @override
  String get selectSegmentForProposals =>
      'Select a segment to view its suggestions.';

  @override
  String get selectSegmentForNotes => 'Select a segment to view its notes.';

  @override
  String segmentNotes(int number) {
    return 'Notes · segment #$number';
  }

  @override
  String get bilingualEditor => 'Bilingual editor';

  @override
  String confirmedSegmentCount(int translated, int total) {
    return '$translated / $total segments confirmed';
  }

  @override
  String get saveAllDrafts => 'Save all drafts (Ctrl+S)';

  @override
  String get showAllSegments => 'Show all segments';

  @override
  String get focusMode => 'Focus mode';

  @override
  String get switchToCards => 'Switch to cards';

  @override
  String get switchToCompact => 'Switch to compact view';

  @override
  String get allStatuses => 'All statuses';

  @override
  String get ignored => 'Ignored';

  @override
  String get emptyDocument => 'This document has no segments yet.';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusTranslated => 'Translated';

  @override
  String get statusReviewed => 'Reviewed';

  @override
  String operationError(String error) {
    return 'Operation error: $error';
  }

  @override
  String get detectedTextReview => 'Review detected text';

  @override
  String detectedSegmentsSummary(int count) {
    return '$count segments detected. Edit the text, join lines on the same page, or remove segments you do not want to import.';
  }

  @override
  String get groupSimilarLines => 'Group similar lines';

  @override
  String get undoGrouping => 'Undo grouping';

  @override
  String failedOcrPages(int count) {
    return 'Could not read $count page(s)';
  }

  @override
  String get emptyOcrReview => 'There is no OCR text to import.';

  @override
  String get mergeWithPreviousSegment => 'Join with previous segment';

  @override
  String get removeDetectedSegment => 'Remove detected segment';

  @override
  String get sourceText => 'Source text';

  @override
  String get createSegments => 'Create segments';

  @override
  String mergedLinesNotice(int count) {
    return 'Grouped $count lines. Review the result.';
  }

  @override
  String get visualContext => 'Visual context';

  @override
  String get noVisualPages => 'There are no visual pages yet.';

  @override
  String get addFiles => 'Add files';

  @override
  String get visualOptions => 'Visual options';

  @override
  String get extractText => 'Extract text';

  @override
  String get exportVisualPdf => 'Export visual PDF';

  @override
  String get deletePage => 'Delete page';

  @override
  String get showLinkedTranslations => 'Overlay translations';

  @override
  String get hideLinkedTranslations => 'Hide translations';

  @override
  String get showOverlaySwitch => 'Overlay linked translations';

  @override
  String get visualLayoutMode => 'Layout mode';

  @override
  String get visualLayoutComic => 'Comics / manga';

  @override
  String get visualLayoutDocument => 'Document';

  @override
  String get visualDocumentHint =>
      'Uses linked rectangular regions or extracted text coordinates. Review each page: areas without usable positions, overlapping areas, and areas that are too small retain the original.';

  @override
  String visualDocumentStatus(int placed, int overflow, int unplaced) {
    return 'Document: $placed areas ready; $overflow do not fit; $unplaced segments have no usable area.';
  }

  @override
  String get visualDocumentMissing =>
      'The page is not associated with a document.';

  @override
  String get visualDocumentPdfWarning =>
      'Pages will be exported as images with translations in linked rectangular regions or extracted text coordinates. Unusable areas retain the original. The PDF will not preserve selectable text, links, or its original structure. The background may cover artwork or leave source text visible; review every page and do not use this to hide confidential information.';

  @override
  String get drawRegion => 'Draw region';

  @override
  String get dragOnImage => 'Drag over the image';

  @override
  String get freeform => 'Freeform';

  @override
  String get magneticLassoPreparing => 'Preparing lasso…';

  @override
  String get magneticLasso => 'Magnetic lasso';

  @override
  String get magneticLassoHint => 'Trace near the edge; review the result.';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get fitViewer => 'Fit to viewer';

  @override
  String regionsCount(int count) {
    return '$count regions';
  }

  @override
  String get emptyRegionHint => 'Enable “Draw region” and drag over the page.';

  @override
  String numberedRegion(int number) {
    return 'Region $number';
  }

  @override
  String get deleteRegion => 'Delete region';

  @override
  String get linkSegments => 'Link segments';

  @override
  String get editContour => 'Edit outline';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get navigate => 'Navigate';

  @override
  String get polygonEditHint =>
      'Tap or drag a point. To zoom and pan the image, enable Navigate; turn it off to edit.';

  @override
  String get addPoint => 'Add point';

  @override
  String get removePoint => 'Remove point';

  @override
  String noPointSelected(int count) {
    return '$count points · none selected';
  }

  @override
  String selectedPoint(int selected, int count) {
    return 'Point $selected of $count';
  }

  @override
  String get saveContour => 'Save outline';

  @override
  String openImageError(String error) {
    return 'Could not open image: $error';
  }

  @override
  String saveContourError(String error) {
    return 'Could not save outline: $error';
  }

  @override
  String get insertTag => 'Insert tag:';

  @override
  String get selectWholeTag => 'Select the entire tag, not part of it.';

  @override
  String get deleteSegmentPermanently => 'Permanently delete segment';

  @override
  String get deleteSegmentWarning =>
      'The original text, translation and linked editorial data will be deleted, and the document\'s undo history will be cleared. This cannot be undone.';

  @override
  String suggestionsLoadError(String error) {
    return 'Could not load suggestions: $error';
  }

  @override
  String get loadingSuggestions => 'Loading suggestions...';

  @override
  String get glossaryHeading => 'GLOSSARY';

  @override
  String get memoryHeading => 'TRANSLATION MEMORY';

  @override
  String get showMoreSuggestions => 'Show all suggestions';

  @override
  String get showFewerSuggestions => 'Show fewer suggestions';

  @override
  String get insertSuggestionHint =>
      'Select a suggestion to insert it at the cursor.';

  @override
  String confirmationHistoryTitle(int number) {
    return 'Confirmations for #$number';
  }

  @override
  String get noConfirmedVersions => 'There are no confirmed versions yet.';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get close => 'Close';

  @override
  String splitSegmentTitle(int number) {
    return 'Split segment #$number';
  }

  @override
  String get splitSegmentHint =>
      'Enter one part per line. The original segment and its history will be kept so you can undo this operation.';

  @override
  String get sourceTextParts => 'Source text parts';

  @override
  String partsCount(int count) {
    return '$count parts';
  }

  @override
  String get previewAndSplit => 'Preview and split';

  @override
  String get confirmSplit => 'Confirm split';

  @override
  String get back => 'Back';

  @override
  String get split => 'Split';

  @override
  String selectSegment(int number) {
    return 'Select segment $number';
  }

  @override
  String get translation => 'Translation';

  @override
  String get writeTranslation => 'Enter a translation...';

  @override
  String get confirmTranslation => 'Confirm translation';

  @override
  String get confirmationHistory => 'Confirmation history';

  @override
  String get ignoreSegment => 'Ignore segment';

  @override
  String get restoreSegment => 'Restore segment';

  @override
  String get deletePermanently => 'Permanently delete';

  @override
  String saveError(String error) {
    return 'Error saving: $error';
  }

  @override
  String get splitSegment => 'Split segment';

  @override
  String get originalHeading => 'SOURCE';

  @override
  String get moreSegmentActions => 'More segment actions';

  @override
  String get draftPending => 'Unsaved changes';

  @override
  String get draftSaved => 'Saved';

  @override
  String get confirmAndNext => 'Confirm and next';

  @override
  String get saving => 'Saving...';

  @override
  String get review => 'Review';

  @override
  String get confirm => 'Confirm';

  @override
  String get alignmentTitle => 'Align documents';

  @override
  String get alignmentInstructions =>
      'Each TXT/PDF line or nonempty DOCX paragraph forms a unit. The initial pairing is by order, not automatic: review and mark every pair. You can edit, insert blanks, join or discard lines. To split a line, insert a line break and use Split.';

  @override
  String reviewedPairsCount(int reviewed, int total) {
    return 'Reviewed pairs: $reviewed / $total';
  }

  @override
  String pairReviewed(int number) {
    return 'Pair $number reviewed';
  }

  @override
  String originalLanguage(String language) {
    return 'Source ($language)';
  }

  @override
  String translationLanguage(String language) {
    return 'Translation ($language)';
  }

  @override
  String get importReviewedPairs => 'Import reviewed pairs';

  @override
  String get discardLine => 'Discard line';

  @override
  String get discardLineWarning =>
      'This line will not be imported into the memory. The original file will not be changed.';

  @override
  String get discard => 'Discard';

  @override
  String incompletePair(int number) {
    return 'Pair $number is incomplete. Align or discard leftover lines before importing.';
  }

  @override
  String reviewPairFirst(int number) {
    return 'Review and mark pair $number before importing.';
  }

  @override
  String get noPairsToImport => 'There are no pairs to import.';

  @override
  String get tooManyPairs => 'You can import up to 5000 pairs at once.';

  @override
  String missingLine(String label) {
    return '$label: no line';
  }

  @override
  String insertBlankIn(String label) {
    return 'Insert blank in $label';
  }

  @override
  String mergeNextIn(String label) {
    return 'Join with next in $label';
  }

  @override
  String splitLineIn(String label) {
    return 'Split at line break in $label';
  }

  @override
  String removeLineIn(String label) {
    return 'Remove line or blank in $label';
  }

  @override
  String get splitNeedsText => 'Enter text on both sides of the line break.';

  @override
  String get glossaries => 'Glossaries';

  @override
  String get memories => 'Memories';

  @override
  String get translationResources => 'Translation resources';

  @override
  String get done => 'Done';

  @override
  String get newGlossary => 'New glossary';

  @override
  String get glossaryName => 'Glossary name';

  @override
  String get resourceLibrariesHint =>
      'Reusable libraries for this language pair.';

  @override
  String get emptyGlossaries => 'Create your first shared glossary.';

  @override
  String get differentLanguages => 'Different languages';

  @override
  String get projectPriority => 'Priority in this project';

  @override
  String get noTerms => 'There are no terms yet.';

  @override
  String get deleteTerm => 'Delete term';

  @override
  String shownTerms(int count) {
    return 'Showing 80 of $count terms.';
  }

  @override
  String get addTerm => 'Add term';

  @override
  String get exportTsv => 'Export TSV';

  @override
  String get deleteLibrary => 'Delete library';

  @override
  String get newTranslationMemory => 'New translation memory';

  @override
  String get name => 'Name';

  @override
  String get newMemory => 'New memory';

  @override
  String get memoryHint =>
      'Confirmations feed this project\'s active memories.';

  @override
  String get emptyMemories => 'Create a memory to reuse translations.';

  @override
  String savedPairs(int count) {
    return '$count saved pairs';
  }

  @override
  String get memoryDeduplicationHint =>
      'Different variants are retained; exact pairs are deduplicated.';

  @override
  String get alignParallelDocuments => 'Align TXT/DOCX/PDF documents';

  @override
  String get preferredEquivalent => 'Preferred equivalent';

  @override
  String get alternativesSeparated => 'Alternatives (separated by |)';

  @override
  String get optionalNote => 'Optional note';

  @override
  String get exportGlossary => 'Export glossary';

  @override
  String get tsvWithAlternatives => 'TSV (with alternatives)';

  @override
  String get tbxWithoutAlternatives => 'TBX-Basic (omits alternative terms)';

  @override
  String get exportMemory => 'Export memory';

  @override
  String importTermsQuestion(int count, String file) {
    return 'Import $count terms from $file?';
  }

  @override
  String importPairsQuestion(int count, String file) {
    return 'Import $count pairs from $file?';
  }

  @override
  String termsAdded(int count) {
    return 'Added $count new terms.';
  }

  @override
  String pairsAdded(int count) {
    return 'Added $count new pairs.';
  }

  @override
  String pairsAddedDeduplicated(int count) {
    return 'Added $count new pairs; duplicates were skipped.';
  }

  @override
  String glossaryImportError(String error) {
    return 'Could not import glossary: $error';
  }

  @override
  String glossaryExportError(String error) {
    return 'Could not export glossary: $error';
  }

  @override
  String memoryImportError(String error) {
    return 'Could not import memory: $error';
  }

  @override
  String memoryExportError(String error) {
    return 'Could not export memory: $error';
  }

  @override
  String parallelImportError(String error) {
    return 'Could not import parallel documents: $error';
  }

  @override
  String get glossaryFileTypeError =>
      'For glossaries, select TBX or a CSV/TSV file.';

  @override
  String get glossaryColumnsError =>
      'The file must have source text and equivalents in two columns.';

  @override
  String get noTermsToImport => 'There are no terms to import.';

  @override
  String get memoryFileTypeError =>
      'TBX contains terms; use TMX, XLIFF, CSV or TSV for memories.';

  @override
  String get memoryColumnsError =>
      'The file must have one column for source text and one for translation.';

  @override
  String get parallelFileSizeError =>
      'The file exceeds the size limit (TXT: 2 MB; DOCX/PDF: 16 MB).';

  @override
  String get extractingPdfText => 'Extracting PDF text';

  @override
  String selectSourceDocument(String language) {
    return 'Select the source document ($language)';
  }

  @override
  String selectTranslatedDocument(String language) {
    return 'Select the translated document ($language)';
  }

  @override
  String get extractionLimitations => 'Extraction limitations';

  @override
  String get reviewAlignment => 'Review alignment';

  @override
  String get confirmImport => 'Confirm import';

  @override
  String get exactDuplicatesSkipped => 'Exact duplicate pairs will be skipped.';

  @override
  String duplicatesInFile(int count) {
    return 'Duplicates in the file: $count.';
  }

  @override
  String conflictsInFile(int count) {
    return 'Conflicts (same source with different targets): $count; both targets will be retained.';
  }

  @override
  String get addSourceSegments => 'Add source segments';

  @override
  String get pasteSegmentsHint =>
      'Paste text: each nonempty line becomes a segment.';

  @override
  String get exampleLines => 'First line\nSecond line\nThird line';

  @override
  String get adding => 'Adding...';

  @override
  String get markReviewed => 'Mark as reviewed';

  @override
  String get optionalReviewer => 'Reviewer (optional)';

  @override
  String get optionalReviewNote => 'Note (optional)';

  @override
  String visibleSegments(int count) {
    return '$count visible segments';
  }

  @override
  String get format => 'Format';

  @override
  String get currentTranslation => 'Current translation';

  @override
  String get segmentStatus => 'Segment status';

  @override
  String get xliffTextOnlyExportWarning =>
      'Source and translation are exported; Kotoba notes, statuses and metadata are not included.';

  @override
  String get saveFile => 'Save file';

  @override
  String get customCsv => 'Custom CSV';

  @override
  String get customTsv => 'Custom TSV';

  @override
  String get importedStructure => 'Imported file structure';

  @override
  String get photoshopTsv => 'Photoshop · TSV for script';

  @override
  String get importTranslationData => 'Import translation data';

  @override
  String get importFileTooLarge => 'The file must not exceed 32 MB.';

  @override
  String get invalidUtf8Preview =>
      'Some characters are not valid UTF-8. Review the preview before importing.';

  @override
  String columnNumber(int number) {
    return 'Column $number';
  }

  @override
  String get coordinatesNeedFour =>
      'OCR coordinates require all four columns: x, y, w and h.';

  @override
  String invalidCoordinate(String value) {
    return 'Non-numeric OCR coordinate: $value';
  }

  @override
  String get sourceColumnRequired =>
      'No column is assigned as Source text. Scroll horizontally through the table and assign that role to the column containing the source text (for example, “Japanese”). Volume, Chapter, Page and Balloon columns only contain metadata.';

  @override
  String get importCancelled => 'Import cancelled; no changes were saved.';

  @override
  String get importSegmentsMetadata => 'Import segments and metadata';

  @override
  String get columnMappingHint =>
      'Assign a role to each column. Blank pages inherit the last nonempty page.';

  @override
  String get chooseSegmentFile =>
      'Choose a TXT, CSV, TSV, XLSX, XLS or XLIFF file';

  @override
  String get spreadsheet => 'Spreadsheet';

  @override
  String get firstRowHeaders => 'The first row contains headers';

  @override
  String previewRows(int preview, int total) {
    return 'Preview: $preview of $total rows. Blank rows or rows without source text are skipped.';
  }

  @override
  String rowsRead(int count) {
    return '$count rows read (blank rows or rows without source text are skipped)';
  }

  @override
  String processingRow(int current, int total) {
    return 'Processing row $current of $total';
  }

  @override
  String get cancelImport => 'Cancel import';

  @override
  String get importing => 'Importing...';

  @override
  String get ignore => 'Ignore';

  @override
  String get sourceColumn => 'Source text';

  @override
  String get volume => 'Volume';

  @override
  String get chapter => 'Chapter';

  @override
  String get bubble => 'Balloon';

  @override
  String get proposal => 'Suggestion';

  @override
  String get note => 'Note';

  @override
  String get character => 'Character';

  @override
  String get coordinateX => 'X coordinate';

  @override
  String get coordinateY => 'Y coordinate';

  @override
  String get ocrWidth => 'OCR width';

  @override
  String get ocrHeight => 'OCR height';

  @override
  String proposalsForSegment(int number) {
    return 'Suggestions · segment #$number';
  }

  @override
  String get translationProposal => 'Suggested translation';

  @override
  String get optionalAuthor => 'Author (optional)';

  @override
  String get propose => 'Suggest';

  @override
  String get noProposals => 'There are no suggestions for this segment yet.';

  @override
  String get proposalUsed => 'Used';

  @override
  String get proposalDismissed => 'Dismissed';

  @override
  String get useProposal => 'Use';

  @override
  String get proposalAccepted =>
      'The suggestion is now the current draft; the previous review is retained.';

  @override
  String get newNote => 'New note';

  @override
  String get editNote => 'Edit note';

  @override
  String get contextualNote => 'Context note';

  @override
  String get save => 'Save';

  @override
  String get noContextNotes => 'There are no notes in this context yet.';

  @override
  String noteUpdated(String date) {
    return 'Updated $date';
  }

  @override
  String get deleteNote => 'Delete note';

  @override
  String modulesLoadError(String error) {
    return 'Could not read modules: $error';
  }

  @override
  String get modulePauseHint =>
      'Pause tools without deleting their data. You can reactivate them at any time.';

  @override
  String get moduleEnabled => 'Available in this project';

  @override
  String get modulePaused => 'Paused; data remains saved';

  @override
  String get translationMemories => 'Translation memories';

  @override
  String get collectionsAndCharacters => 'Collections and characters';

  @override
  String get contextualNotes => 'Context notes';

  @override
  String get editorialProposals => 'Editorial suggestions';

  @override
  String get narrativeCollections => 'Narrative collections';

  @override
  String get narrativeDescription =>
      'Characters, aliases and directional relations';

  @override
  String get newNarrativeCollection => 'New narrative collection';

  @override
  String get deleteCollection => 'Delete collection';

  @override
  String deleteCollectionWarning(String name) {
    return '$name, its characters and relations will be deleted. Project notes will not be deleted.';
  }

  @override
  String get shareCanonHint =>
      'Share the same canon across projects with the same language pair.';

  @override
  String get newCollection => 'New collection';

  @override
  String get noCollections => 'There are no collections yet.';

  @override
  String get addCharacter => 'Add character';

  @override
  String get aliasesCommaSeparated => 'Aliases separated by commas';

  @override
  String get description => 'Description';

  @override
  String get twoCharactersRequired =>
      'Add two characters before creating a relation.';

  @override
  String get newDirectedRelation => 'New directed relation';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get relationTypeHint => 'Type (for example, protects)';

  @override
  String addAliasFor(String name) {
    return 'Add alias for $name';
  }

  @override
  String get alias => 'Alias';

  @override
  String charactersCount(int count) {
    return '$count characters';
  }

  @override
  String get relation => 'Relation';

  @override
  String get deleteCharacter => 'Delete character';

  @override
  String get deleteRelation => 'Delete relation';

  @override
  String get deleteCollectionAndCharacters =>
      'Delete collection and its characters';

  @override
  String get pageRange => 'Page range';

  @override
  String documentPageCount(int count) {
    return 'The document has $count pages.';
  }

  @override
  String get invalidPage => 'Enter a valid page.';

  @override
  String get invalidEndPage => 'Enter a page at or after From.';

  @override
  String get continueAction => 'Continue';

  @override
  String visualSyncError(String error) {
    return 'Could not synchronize the visual region: $error';
  }

  @override
  String get addVisualContext => 'Add visual context';

  @override
  String fileReadError(String file) {
    return 'Could not read $file.';
  }

  @override
  String fileAdded(String file) {
    return 'Added $file.';
  }

  @override
  String fileImportError(String error) {
    return 'Could not import file: $error';
  }

  @override
  String textExtractionError(String error) {
    return 'Could not extract text: $error';
  }

  @override
  String get visualPdfWarning =>
      'Choose a page range to export as images with linked translations overlaid. The result will not preserve selectable text, links or the original PDF structure; physical page sizes may also change. Translations without a region will not appear. Review the result: the automatic background may cover artwork or leave source text visible. Do not use this feature to hide confidential information.';

  @override
  String get preparePdf => 'Prepare PDF';

  @override
  String get noPagesToExport => 'There are no pages to export.';

  @override
  String get reviewExport => 'Review export';

  @override
  String get visualPdfNoTranslations =>
      'No linked translations were found. The PDF will contain only the original pages.';

  @override
  String visualPdfOverflow(int count) {
    return '$count region(s) contain text that does not fit. The original will be retained in those areas; adjust them or save the PDF as it is.';
  }

  @override
  String get saveAnyway => 'Save anyway';

  @override
  String get visualPdfExported => 'Visual PDF exported.';

  @override
  String visualPdfExportError(String error) {
    return 'Could not export visual PDF: $error';
  }

  @override
  String get visualFileTooLarge => 'The file must not exceed 128 MB.';

  @override
  String get deleteVisualPage => 'Delete visual page';

  @override
  String deleteVisualPageWarning(String file) {
    return '$file and its regions will be deleted. Segments will not be deleted.';
  }

  @override
  String deleteVisualPageError(String error) {
    return 'Could not delete page: $error';
  }

  @override
  String get contourTooLong =>
      'The outline is too long. Draw a smaller region.';

  @override
  String get contourNeedsPoints =>
      'Draw an outline with at least three points.';

  @override
  String magneticLassoError(String error) {
    return 'Could not prepare the magnetic lasso: $error';
  }

  @override
  String linkToRegion(int number) {
    return 'Link to region $number';
  }

  @override
  String get linkRegionsHint =>
      'Select one or more segments. The region can be reused across segments.';

  @override
  String linkedSegmentsCount(int count) {
    return '$count linked segments';
  }

  @override
  String get saveLinks => 'Save links';

  @override
  String get noFreeformContour => 'The region has no freeform outline.';

  @override
  String get contourUpdated => 'Outline updated.';

  @override
  String contourUpdateError(String error) {
    return 'Could not update outline: $error';
  }

  @override
  String get addImageHint => 'Add an image or CBZ comic.';

  @override
  String get importImage => 'Import image';

  @override
  String get viewPage => 'View page';

  @override
  String get balloonsAndSegments => 'Balloons and segments';

  @override
  String get invalidImageSize => 'Invalid image size.';

  @override
  String regionsLoadError(String error) {
    return 'Could not load regions: $error';
  }

  @override
  String get ocrEmptyDocumentsOnly =>
      'OCR can only run on documents without segments.';

  @override
  String get ocrNoPages => 'There are no visual pages available for OCR.';

  @override
  String get pdfTextTitle => 'PDF text';

  @override
  String get pdfTextChoiceHint =>
      'The PDF contains selectable text. You can use it and run OCR on pages without text, or run OCR on every page. On mixed pages, embedded text may not include text from images.';

  @override
  String get useOcr => 'Use OCR';

  @override
  String get usePdfText => 'Use PDF text';

  @override
  String get ocrUnavailablePlatforms =>
      'The files were imported, but OCR is available only on Windows, Android, and web.';

  @override
  String get extractingPageText => 'Extracting page text';

  @override
  String ocrUnavailableForPage(String file) {
    return '$file: OCR is not available on this platform.';
  }

  @override
  String get ocrCheckWindowsLanguage =>
      'Check that the OCR language is installed in Windows.';

  @override
  String get ocrCheckSource =>
      'Check the source language and ensure the text is legible.';

  @override
  String get ocrIncomplete => 'OCR could not be completed';

  @override
  String get noTextDetected => 'No text detected';

  @override
  String ocrPagesFailedDetails(int failed, int total, String details) {
    return 'No text was detected and an error occurred on $failed of $total page(s). Imported pages are retained. See the details to diagnose the problem.\n\n$details';
  }

  @override
  String get savingSegments => 'Saving segments';

  @override
  String get ocrDocumentHasSegments =>
      'The document already has segments; OCR was not imported.';

  @override
  String segmentsCreatedForReview(int count) {
    return 'Created $count segments for review.';
  }

  @override
  String get characters => 'Characters';

  @override
  String get modulePausedHint =>
      'This module is paused. Enable it from Project tools.';

  @override
  String get paused => 'paused';

  @override
  String get activateModuleHint => 'Enable this module from Project tools.';

  @override
  String get newProposal => 'New suggestion';

  @override
  String get saveProposal => 'Save suggestion';

  @override
  String proposalsLoadError(String error) {
    return 'Could not load suggestions: $error';
  }

  @override
  String get noInlineProposals => 'There are no suggestions yet.';

  @override
  String get applyProposal => 'Apply suggestion';

  @override
  String get discardProposal => 'Dismiss suggestion';

  @override
  String get saveNote => 'Save note';

  @override
  String get cancelEditing => 'Cancel editing';

  @override
  String notesLoadError(String error) {
    return 'Could not load notes: $error';
  }

  @override
  String get noInlineNotes => 'There are no notes yet.';

  @override
  String charactersLoadError(String error) {
    return 'Could not load characters: $error';
  }

  @override
  String linksLoadError(String error) {
    return 'Could not load links: $error';
  }

  @override
  String get noCharactersHint =>
      'There are no characters available. Create them from Project tools.';

  @override
  String get memoryNotSelected =>
      'No memory was selected; the project remains empty.';

  @override
  String get importingMemory => 'Importing translation memory';

  @override
  String createdButMemoryFailed(String error) {
    return 'The project was created, but the memory was not imported: $error';
  }

  @override
  String get selectProjectVisualFiles => 'Select project visual files';

  @override
  String namedFileTooLarge(String file) {
    return '$file exceeds the 128 MB limit.';
  }

  @override
  String createdButFilesFailed(String error) {
    return 'The project was created, but not all files were processed: $error';
  }

  @override
  String get saveKotobaBackup => 'Save Kotoba backup';

  @override
  String get selectKotobaBackup => 'Select Kotoba backup';

  @override
  String get selectedFileReadError => 'Could not read the selected file.';

  @override
  String get restoreLibrary => 'Restore library';

  @override
  String get restoreLibraryWarning =>
      'Restoring only works when the library is empty. Existing projects will not be overwritten.';

  @override
  String get validateAndRestore => 'Validate and restore';

  @override
  String get libraryRestored => 'Library restored successfully.';

  @override
  String get renameProject => 'Rename project';

  @override
  String get deleteProjectPermanently => 'Permanently delete project';

  @override
  String deleteProjectWarning(String name) {
    return '\"$name\" and all its documents, segments and local history will be deleted. Export a backup from the library before continuing. This cannot be undone.';
  }

  @override
  String get selectedFileAccessError => 'Could not access the selected file.';

  @override
  String get logoUpdated => 'Logo updated.';

  @override
  String get logoRestored => 'Default logo restored.';

  @override
  String get importTranslationResource => 'Import translation resource';

  @override
  String get exportResource => 'Export resource';

  @override
  String get resourceFileTooLarge => 'The file must not exceed 16 MB.';

  @override
  String get memoryPickerTbxError =>
      'TBX contains terms; use TMX, XLIFF, CSV or TSV.';

  @override
  String get memoryPickerColumnsError =>
      'The file needs source and translation columns.';

  @override
  String get noValidPairs => 'There are no valid pairs to import.';

  @override
  String get allPairsNeedTexts =>
      'Every pair needs source text and a translation.';

  @override
  String get parallelDocxWarning =>
      'DOCX: only body and table paragraphs are extracted; formatting, headers, footers, notes, text boxes, images and other objects are omitted. Review the text and its order before importing.';

  @override
  String get parallelPdfWarning =>
      'PDF: selectable text lines are imported in extraction order, which may differ from reading order, especially in columns and tables. Text in images is not recognized; review every page and pair.';

  @override
  String parallelPdfMissingText(String pages) {
    return 'Pages without selectable text: $pages. They may contain image text that will be omitted.';
  }

  @override
  String get tmxMetadataWarning =>
      'TMX: source text and translation are imported; properties, context and statuses from other CAT tools are not retained.';

  @override
  String get tmxInlineWarning =>
      'TMX: inline tags were detected. They are not retained or protected; their internal codes may appear as text. Do not use this import if you need to recover formatting or tags.';

  @override
  String get tbxMetadataWarning =>
      'TBX: only the first term per language and notes are imported; identifiers, context and other properties are discarded.';

  @override
  String get xliffMetadataWarning =>
      'XLIFF: source and translation are retained; notes, statuses, advanced segmentation and inline tags are not imported. Internal tag codes may appear as text. Do not use this import if you need to recover formatting or tags.';

  @override
  String mergeCount(int count) {
    return 'Merge $count';
  }

  @override
  String get importUnevenColumns =>
      'Rows have different numbers of columns; missing columns will be filled in the preview.';

  @override
  String get importInvalidUtf8 =>
      'Some characters could not be decoded as UTF-8.';

  @override
  String get importTextAfterQuote =>
      'Text was found after a quoted cell closed.';

  @override
  String get importUnclosedQuote =>
      'A quote was not closed; the rest of the file will be imported as part of that cell.';

  @override
  String importRowColumns(int row, int columns, int expected) {
    return 'Row $row has $columns columns; it will be padded to $expected.';
  }

  @override
  String importSourceLanguageMismatch(String file, String project) {
    return 'The XLIFF source language ($file) does not match the project ($project).';
  }

  @override
  String importTargetLanguageMismatch(String file, String project) {
    return 'The XLIFF target language ($file) does not match the project ($project).';
  }

  @override
  String get visualPdfPixelLimit =>
      'The range exceeds the limit of 20 million pixels in total or 12 million per page. Select a smaller range.';

  @override
  String get visualPdfMemoryLimit =>
      'The rendered pages exceed the 96 MB limit. Select a smaller range.';

  @override
  String get preparingVisualPdf => 'Preparing visual PDF';

  @override
  String get savingVisualPdf => 'Saving visual PDF';

  @override
  String visualOpenError(String file) {
    return 'Could not open $file.';
  }

  @override
  String visualDimensionsChanged(String file) {
    return 'The dimensions of $file have changed.';
  }

  @override
  String get visualEncodeError => 'Could not encode the page.';

  @override
  String visualAnalyzeError(String file) {
    return 'Could not analyze $file.';
  }

  @override
  String xliffProtectedTag(String value) {
    return 'The protected content of tag $value cannot be changed.';
  }

  @override
  String get xliffInvalidMarker => 'Invalid tag marker.';

  @override
  String get xliffIdentifierTooLong => 'The tag identifier is too long.';

  @override
  String xliffUnknownTag(String value) {
    return 'Unknown tag: $value.';
  }

  @override
  String xliffIncorrectClosing(String value) {
    return 'Incorrect tag closing: $value.';
  }

  @override
  String xliffDuplicateTag(String value) {
    return 'Duplicate tag: $value.';
  }

  @override
  String xliffDuplicatePair(String value) {
    return 'Duplicate tag pair: $value.';
  }

  @override
  String xliffIncorrectPairClosing(String value) {
    return 'Incorrect pair closing: $value.';
  }

  @override
  String get xliffUnclosedTag => 'A tag has not been closed.';

  @override
  String get xliffMissingTags => 'Tags from the source text are missing.';

  @override
  String xliffSegmentError(int number, String message) {
    return 'Segment $number: $message';
  }

  @override
  String get xliffEncoding => 'The XLIFF must declare UTF-8 encoding.';

  @override
  String get xliffVersion =>
      'Only XLIFF 1.2 and 2.0 with their official namespace are supported.';

  @override
  String get xliffFileLanguages =>
      'All XLIFF files must have the same languages.';

  @override
  String get xliffSegmentedSource =>
      'XLIFF 1.2 segmented with seg-source is not yet supported.';

  @override
  String get xliffInvalidSegment =>
      'An XLIFF segment has an invalid source or target.';

  @override
  String get xliffNoSegments => 'The XLIFF contains no segments.';

  @override
  String get xliffNonTranslatable =>
      'The segment is marked as not translatable.';

  @override
  String get xliffReservedMarker =>
      'The text contains a reserved Kotoba marker.';

  @override
  String xliffUnsupportedInline(String value) {
    return 'Unsupported XLIFF inline code: $value.';
  }

  @override
  String get xliffCanReorder =>
      'The canReorder restriction is not yet supported.';

  @override
  String get xliffMarkerNeedsMtype => 'The mrk tag requires mtype.';

  @override
  String get xliffMissingInlineId =>
      'An inline code is missing its identifier.';

  @override
  String xliffMarkerNeedsType(String value) {
    return 'The mrk tag requires $value.';
  }

  @override
  String get xliffIsolatedCodes => 'Isolated codes are not yet supported.';

  @override
  String get xliffAnonymousMarkers =>
      'Multiple mrk tags without identifiers in one segment are not supported.';

  @override
  String get xliffInlineMustBeEmpty => 'The inline code must be empty.';

  @override
  String get xliffUnsupportedSubflow =>
      'Inline subflows are not yet supported.';

  @override
  String get xliffInvalidItPosition =>
      'The it tag requires pos=\"begin\" or pos=\"end\".';

  @override
  String get xliffMissingPairReference =>
      'Paired tags require an explicit reference.';

  @override
  String xliffDuplicateInlineId(String value) {
    return 'Duplicate inline identifier: $value.';
  }

  @override
  String xliffUnmatchedTarget(String value) {
    return 'Target code has no source equivalent: $value.';
  }

  @override
  String xliffDuplicateTarget(String value) {
    return 'Duplicate target code: $value.';
  }

  @override
  String get xliffUnsupportedInlineNode => 'Unsupported XLIFF inline node.';

  @override
  String get xliffSizeLimit => 'The XLIFF exceeds 8 MB.';

  @override
  String get xliffSegmentLimit => 'The XLIFF exceeds 5000 segments.';

  @override
  String get xliffNoEditableSegments =>
      'There are no translatable segments with text.';

  @override
  String get xliffProjectLanguages =>
      'The XLIFF srcLang and trgLang languages must match the project.';

  @override
  String get xliffDocumentNotEmpty =>
      'Import the XLIFF into an empty document.';

  @override
  String get xliffMissingLink =>
      'The segment\'s link to the original XLIFF is missing.';

  @override
  String get xliffInvalidLink => 'The segment\'s XLIFF link is invalid.';

  @override
  String get xliffChangedSegment =>
      'The segment no longer matches its original XLIFF.';

  @override
  String get xliffMissingOriginal => 'This document has no original XLIFF.';

  @override
  String get xliffSegmentMismatch =>
      'The segments do not match the original XLIFF.';

  @override
  String get xliffMissingSegments =>
      'XLIFF segments are missing; export is not possible.';

  @override
  String get xliffSubflowWarningTitle => 'Text inside XLIFF tags';

  @override
  String get xliffSubflowWarning =>
      'This file contains subflows inside tags. They may include translatable text that Kotoba does not display or allow you to edit. They will be preserved unchanged on export. If you need to translate that text, cancel and use a compatible tool.';

  @override
  String backupMissingVisual(String value) {
    return 'A visual file is missing; a backup cannot be created without losing data: $value';
  }

  @override
  String backupCorruptVisual(String value) {
    return 'A visual file does not match its checksum; backup cancelled: $value';
  }

  @override
  String get backupSizeLimit => 'The backup exceeds the 512 MB limit.';

  @override
  String get backupInvalidSize =>
      'The backup must not be empty or exceed 512 MB.';

  @override
  String get backupInvalidPaths => 'The backup contains invalid paths.';

  @override
  String get backupMissingManifest => 'The file does not contain a manifest.';

  @override
  String get backupIncompatible =>
      'The backup is not compatible with this version of Kotoba.';

  @override
  String get backupIncomplete => 'The backup is incomplete.';

  @override
  String get backupUnknownTable => 'The backup contains an unknown table.';

  @override
  String get backupForbiddenFile => 'The backup contains a disallowed file.';

  @override
  String backupIntegrity(String value) {
    return 'The integrity check failed for \"$value\".';
  }

  @override
  String get backupInvalidMediaTable => 'The visual files table is invalid.';

  @override
  String get backupInvalidMediaReference => 'Invalid media reference.';

  @override
  String get backupDuplicateMedia => 'Duplicate media filename.';

  @override
  String get backupMissingMedia => 'Visual files are missing from the backup.';

  @override
  String backupInvalidMediaHash(String value) {
    return 'The checksum of file $value does not match.';
  }

  @override
  String get backupLibraryNotEmpty =>
      'Restoration is only allowed in an empty library; export a backup first. No data will be overwritten.';

  @override
  String backupMissingTable(String value) {
    return 'Table \"$value\" is missing from the backup.';
  }

  @override
  String get backupInvalidMediaName => 'Invalid media filename.';

  @override
  String backupExistingFile(String value) {
    return 'The file already exists; it was not overwritten: $value';
  }

  @override
  String get backupLibraryChanged =>
      'The library is no longer empty; its data was not modified.';

  @override
  String backupInvalidTable(String value) {
    return 'Invalid data in \"$value\".';
  }

  @override
  String backupInvalidRow(String value) {
    return 'Invalid row in \"$value\".';
  }

  @override
  String segmentFileRows(String value) {
    return 'The file exceeds the limit of $value rows.';
  }

  @override
  String segmentFileColumns(String value) {
    return 'The file exceeds the limit of $value columns.';
  }

  @override
  String segmentFileUnits(String value) {
    return 'The file exceeds the limit of $value units.';
  }

  @override
  String segmentUnsupportedSpreadsheet(String value) {
    return 'Unsupported spreadsheet format: .$value';
  }

  @override
  String get segmentNoSheets => 'The workbook contains no sheets.';

  @override
  String segmentMissingSheet(String value) {
    return 'Sheet \"$value\" was not found.';
  }

  @override
  String segmentSheetRows(String value) {
    return 'The sheet exceeds the limit of $value rows.';
  }

  @override
  String segmentSheetColumns(String value) {
    return 'The sheet exceeds the limit of $value columns.';
  }

  @override
  String get visualExtractingImages => 'Extracting images';

  @override
  String get visualExtractingPages => 'Extracting pages';

  @override
  String get visualValidatingPages => 'Validating pages';

  @override
  String get visualSavingPages => 'Saving pages';

  @override
  String get visualExtractingPdf => 'Extracting PDF pages';

  @override
  String get importingTranslationMemory => 'Importing translation memory';

  @override
  String get creatingSegmentsProgress => 'Creating segments';

  @override
  String get visualInputSize => 'The file must be between 1 byte and 128 MB.';

  @override
  String get visualUnsupportedFile =>
      'Use PNG/JPG images, ZIP/CBZ, PDF or DOCX.';

  @override
  String get visualImportNoPages =>
      'The file contains no compatible pages or PNG/JPG images.';

  @override
  String get visualPageCountLimit =>
      'The package exceeds the limit of 1000 pages.';

  @override
  String visualPageSizeLimit(String value) {
    return 'Page $value is empty or exceeds the 50 MB limit.';
  }

  @override
  String get visualTotalPagesLimit =>
      'The extracted pages exceed the 512 MB limit.';

  @override
  String get visualDuplicatePages =>
      'All pages in this file are already in the project.';

  @override
  String get visualTexSizeLimit => 'The TEX file exceeds the 128 MB limit.';

  @override
  String get visualTexNoReferences =>
      'The TEX file contains no includegraphics commands.';

  @override
  String get visualTexReferenceCount =>
      'The TEX file references more than 1000 images.';

  @override
  String visualTexUnsafeReference(String value) {
    return 'Unsafe TEX image reference: $value';
  }

  @override
  String visualTexMissingImage(String value) {
    return 'TEX image not found: $value';
  }

  @override
  String visualTexOutsideFolder(String value) {
    return 'The TEX image is outside its folder: $value';
  }

  @override
  String visualTexImageSize(String value) {
    return 'TEX image $value is empty or exceeds the 50 MB limit.';
  }

  @override
  String get visualTexTotalSize =>
      'The referenced images exceed the 512 MB limit.';

  @override
  String get visualTexPackageSize =>
      'The TEX image package exceeds the 128 MB limit.';

  @override
  String get visualRegionOutsidePage => 'The region must be inside the page.';

  @override
  String get visualRegionTooSmall =>
      'The region is too small or extends outside the page.';

  @override
  String get visualInvalidContour => 'The region contour is invalid.';

  @override
  String get visualContourArea => 'The contour must enclose an area.';

  @override
  String get visualContourOutsidePage => 'The contour must be inside the page.';

  @override
  String get visualNoContour => 'The region has no freeform contour.';

  @override
  String get visualInvalidRegionLink =>
      'Link the region only to active segments in the same document.';

  @override
  String get visualPdfNoPages => 'The PDF contains no pages.';

  @override
  String get visualPdfPageCount => 'The PDF exceeds the limit of 1000 pages.';

  @override
  String visualPdfInvalidDimensions(String value) {
    return 'Invalid dimensions on page $value.';
  }

  @override
  String visualPdfRenderError(String value) {
    return 'Could not render page $value.';
  }

  @override
  String get visualArchiveFileCount => 'The package contains too many files.';

  @override
  String visualArchiveUnsafePath(String value) {
    return 'The package contains an unsafe path: $value';
  }

  @override
  String visualArchivePageSize(String value) {
    return 'Page $value has an invalid size.';
  }

  @override
  String get visualArchiveTotalSize =>
      'The extracted content exceeds the 512 MB limit.';

  @override
  String visualArchiveExtract(String value) {
    return 'Could not extract $value.';
  }

  @override
  String visualInvalidImage(String value) {
    return '$value is not a valid PNG/JPG image.';
  }

  @override
  String visualImagePixelLimit(String value) {
    return '$value exceeds the pixel limit.';
  }

  @override
  String visualImageDecode(String value) {
    return '$value could not be decoded.';
  }

  @override
  String visualImageFormat(String value) {
    return '$value is not in the supported PNG or JPG format.';
  }

  @override
  String get parallelTextSize => 'Each file must be no larger than 2 MB.';

  @override
  String get parallelInvalidUtf8 =>
      'The file does not appear to be UTF-8 text.';

  @override
  String get parallelNoLines => 'The file contains no lines.';

  @override
  String get parallelLineLimit =>
      'Each file supports up to 5000 non-empty lines.';

  @override
  String get parallelUnsupportedFile => 'Select a TXT or DOCX file.';

  @override
  String get parallelDocxSize => 'The DOCX file exceeds 16 MB.';

  @override
  String get parallelDocxFiles => 'The DOCX contains too many files.';

  @override
  String get parallelDocxLinks => 'The DOCX contains unsupported links.';

  @override
  String get parallelDocxXmlSize =>
      'The extracted DOCX text exceeds 8 MB or is empty.';

  @override
  String get parallelDocxMainCount =>
      'The DOCX does not contain a unique main document.';

  @override
  String get parallelDocxMainInvalid =>
      'The DOCX does not contain a valid main document.';

  @override
  String get parallelDocxRead => 'Could not read the DOCX main document.';

  @override
  String get parallelDocxDoctype =>
      'The DOCX contains an unsupported XML declaration.';

  @override
  String get parallelDocxInvalid => 'The DOCX main document is invalid.';

  @override
  String get parallelDocxBody => 'The DOCX does not contain a valid body.';

  @override
  String get parallelDocxTrackedChanges =>
      'The DOCX contains tracked changes; accept or reject them in Word before importing.';

  @override
  String get parallelDocxParagraphLimit =>
      'Each file supports up to 5000 non-empty paragraphs.';

  @override
  String get parallelDocxNoParagraphs =>
      'The DOCX contains no readable text paragraphs.';

  @override
  String get parallelPdfSize => 'The PDF exceeds 16 MB.';

  @override
  String get parallelPdfPages => 'The PDF exceeds 500 pages.';

  @override
  String parallelPdfReadPage(int value) {
    return 'Could not read page $value of the PDF.';
  }

  @override
  String get parallelPdfTextSize =>
      'The text extracted from the PDF exceeds the limit of 2 million characters.';

  @override
  String parallelPdfInvalidCharacters(int value) {
    return 'Page $value contains invalid characters; review it or use OCR before importing.';
  }

  @override
  String get parallelPdfLineLimit => 'The PDF exceeds 5000 lines of text.';

  @override
  String get parallelPdfNoText =>
      'The PDF contains no selectable text. Use OCR and review the result before importing.';

  @override
  String get visualLassoPixelLimit =>
      'The lasso supports images of up to 12 million pixels.';

  @override
  String get visualLassoFileLimit => 'The image exceeds the 50 MB limit.';

  @override
  String get visualLassoDecode => 'Could not analyze the image.';

  @override
  String get visualLassoDimensions =>
      'The image dimensions do not match the page.';

  @override
  String get visualPdfTextGeometry => 'The PDF text coordinates are invalid.';

  @override
  String get visualPdfTextInvalid => 'Invalid PDF text.';

  @override
  String get visualPdfTextLine => 'Invalid PDF text line.';

  @override
  String get visualPdfTextCoordinates => 'Invalid PDF text coordinates.';

  @override
  String get segmentTaggedAdd =>
      'Segments cannot be added to a protected XLIFF.';

  @override
  String get segmentCollectionCreation =>
      'Could not create the character collection.';

  @override
  String segmentMissingVisualPage(int value) {
    return 'No visual page was found for segment $value\'s coordinates.';
  }

  @override
  String get segmentImportLimit =>
      'Import at most 25000 segments per operation.';

  @override
  String get segmentNoSourceRows => 'Add at least one row with source text.';

  @override
  String get segmentOcrCoordinates =>
      'OCR coordinates must have positive values.';

  @override
  String get segmentOcrOutsidePage =>
      'The OCR coordinates extend beyond the visual page.';

  @override
  String get segmentSplitParts => 'A split requires at least two parts.';

  @override
  String get segmentMergeCount => 'Select at least two segments.';

  @override
  String get segmentUnavailable =>
      'One of the segments is no longer available.';

  @override
  String get segmentDifferentDocuments =>
      'Select segments from the same document.';

  @override
  String get segmentMissing => 'The segment no longer exists.';

  @override
  String get segmentNothingToUndo => 'There is no import or edit to undo.';

  @override
  String get segmentUndoChanged =>
      'Cannot undo: a segment has already been changed. Its history is preserved to prevent lost work.';

  @override
  String get segmentEmptyTranslation =>
      'An empty translation cannot be confirmed.';

  @override
  String get segmentTaggedOperation =>
      'This operation is not available in protected XLIFF documents.';

  @override
  String get segmentConfirmFirst => 'Confirm this translation first.';

  @override
  String get segmentInvalidMetadata =>
      'A segment\'s metadata is not a JSON object.';

  @override
  String editorialUnknownModule(String value) {
    return 'Unknown module: $value';
  }

  @override
  String get editorialEmptyNote => 'The note cannot be empty.';

  @override
  String get editorialNoteContext =>
      'The note no longer exists in this context.';

  @override
  String editorialUnknownNoteType(String value) {
    return 'Unknown note type: $value';
  }

  @override
  String get editorialNoteTargetMissing =>
      'The item for this note no longer exists.';

  @override
  String get editorialSegmentMissing =>
      'The segment no longer exists or is ignored.';

  @override
  String get editorialCharacterNotLinked =>
      'Link only characters from collections in the project.';

  @override
  String get editorialEmptyProposal => 'Enter a proposal.';

  @override
  String get editorialEmptyCollection => 'Enter a collection name.';

  @override
  String get editorialCollectionLanguages =>
      'The collection languages do not match the project.';

  @override
  String get editorialEmptyName => 'Enter a name.';

  @override
  String get editorialEmptyAlias => 'Enter an alias.';

  @override
  String get editorialSameCharacter =>
      'A relationship requires two different characters.';

  @override
  String get editorialInvalidRelation =>
      'Select two characters and a relationship type.';

  @override
  String get resourceMemoryLanguages =>
      'The memory languages do not match the project.';

  @override
  String get resourceMemoryLimit =>
      'Import at most 5000 translation pairs at a time.';

  @override
  String get resourceNoPairs =>
      'There are no valid source and translation pairs.';

  @override
  String get resourceMissingTerm => 'Enter the source term and its equivalent.';

  @override
  String get resourceNoTerms => 'There are no source terms with equivalents.';

  @override
  String get resourceTermLimit => 'Import at most 5000 terms at a time.';

  @override
  String get resourceGlossaryLanguages =>
      'The glossary languages do not match the project.';

  @override
  String resourceNoBilingualUnits(String format) {
    return 'The $format file contains no usable bilingual units.';
  }

  @override
  String visualCleanupError(String original, String cleanup) {
    return 'Could not register the file ($original) and local cleanup failed ($cleanup). Contact support before importing again.';
  }

  @override
  String get visualStoredContour => 'Invalid visual contour.';

  @override
  String get visualStoredContourPoint => 'Invalid visual contour point.';

  @override
  String get projectNameRequired => 'Enter a project name.';

  @override
  String get projectLanguagesRequired =>
      'Enter the source and target languages.';

  @override
  String get projectLanguagesMustDiffer =>
      'The source and target languages must differ.';

  @override
  String get projectEmptyName => 'The name cannot be empty.';

  @override
  String get documentTitleRequired => 'Enter a title.';

  @override
  String get projectMemoryPairs =>
      'Every pair needs source text and a translation.';

  @override
  String get preparingImport => 'Preparing import';

  @override
  String get preparingOperation => 'Preparing operation';

  @override
  String progressOf(int current, int total) {
    return '$current of $total';
  }

  @override
  String get defaultDocumentTitle => 'Document 1';

  @override
  String get languageJapanese => 'Japanese';

  @override
  String get languageChinese => 'Chinese';

  @override
  String get languageKorean => 'Korean';

  @override
  String get spellMissingPlugin =>
      'Windows spell checking is not available in this build.';

  @override
  String get spellEmptyResponse =>
      'Windows spell checker returned an empty response.';

  @override
  String get spellInvalidResponse =>
      'Windows spell checker returned an invalid response.';

  @override
  String get spellInvalidRange =>
      'Windows spell checker returned an invalid range.';

  @override
  String get spellInvalidRequest => 'Invalid spell check request.';

  @override
  String get spellMissingInput => 'Language or text is missing.';

  @override
  String get spellInvalidInput => 'Invalid spell check language or text.';

  @override
  String get spellTextLimit =>
      'The text is invalid or exceeds 16384 characters.';

  @override
  String get spellFactoryFailed => 'Could not start the Windows spell checker.';

  @override
  String get spellDictionaryQuery => 'Could not query the Windows dictionary.';

  @override
  String get spellDictionaryOpen => 'Could not open the Windows dictionary.';

  @override
  String get spellUnsupported =>
      'No Windows dictionary is available for the target language. Install it in Windows language settings.';

  @override
  String get spellCheckFailed => 'Could not check spelling in Windows.';

  @override
  String get spellReadErrors => 'Could not read the spelling errors.';

  @override
  String get spellTooManyErrors =>
      'The segment has too many errors to check at once.';

  @override
  String get spellSuggestFailed => 'Could not obtain spelling suggestions.';

  @override
  String get spellReadSuggestions => 'Could not read spelling suggestions.';

  @override
  String get spellReadReplacement => 'Could not read the suggested correction.';

  @override
  String get exportNoContent => 'Select at least the source or translation.';

  @override
  String get exportMissingLanguages => 'XLIFF requires the project languages.';

  @override
  String get exportMissingTemplate => 'There is no saved import structure.';

  @override
  String get exportTemplateInvalid => 'The import template is invalid.';

  @override
  String get exportTemplateIncomplete => 'The import template is incomplete.';

  @override
  String get logoUnsupportedFormat => 'The logo must be PNG, JPG or WebP.';

  @override
  String get logoMissingOrLarge => 'The image does not exist or exceeds 20 MB.';

  @override
  String get logoInvalidPreference => 'The saved logo preference is invalid.';

  @override
  String get localeNotInitialized => 'Preferences have not been initialized.';

  @override
  String get localeWriteFailed => 'Could not save the preference.';

  @override
  String get visualOcrUnsupported =>
      'OCR is available on Windows, Android, and web.';

  @override
  String visualOcrLanguageUnsupported(String language) {
    return 'Web OCR does not support the source language: $language.';
  }

  @override
  String get operationImport => 'import';

  @override
  String get operationSplit => 'split';

  @override
  String get operationMerge => 'merge';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Portuguese';

  @override
  String get languageFrench => 'French';

  @override
  String get languageGerman => 'German';

  @override
  String get languageItalian => 'Italian';

  @override
  String get languageRussian => 'Russian';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get languageThai => 'Thai';

  @override
  String get languageVietnamese => 'Vietnamese';

  @override
  String get languageHindi => 'Hindi';
}
