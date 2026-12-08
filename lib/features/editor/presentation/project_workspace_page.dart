import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/kotoba_database.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/kotoba_logo.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'script_export_error_localization.dart';
import 'segment_role_localization.dart';
import 'add_segments_dialog.dart';
import 'create_document_dialog.dart';
import 'segment_import_dialog.dart';
import 'segment_editor_card.dart';
import 'script_export_dialog.dart';
import 'xliff_error_localization.dart';
import '../domain/segment_status.dart';
import '../domain/script_exporter.dart';
import '../domain/segment_import_model.dart';
import '../domain/xliff_tagged_document.dart';
import '../data/tagged_xliff_repository.dart';
import '../../resources/presentation/resource_manager_dialog.dart';
import '../../visual/presentation/visual_context_dialog.dart';
import '../../editorial/presentation/project_notes_dialog.dart';
import '../../editorial/presentation/segment_proposals_dialog.dart';
import '../../editorial/presentation/project_tools_dialog.dart';

enum _DockUtility { proposals, notes, resources }

class ProjectWorkspacePage extends ConsumerStatefulWidget {
  const ProjectWorkspacePage({super.key, required this.projectId});

  final String projectId;

  @override
  ConsumerState<ProjectWorkspacePage> createState() =>
      _ProjectWorkspacePageState();
}

class _ProjectWorkspacePageState extends ConsumerState<ProjectWorkspacePage> {
  String? _selectedDocumentId;
  String? _focusedSegmentId;
  String? _modalSegmentId;
  Size? _modalWorkspaceSize;
  Size? _modalScreenSize;
  final Set<String> _selectedSegmentIds = {};
  final Map<String, String> _pendingDrafts = {};
  final Map<String, Future<bool> Function()> _segmentFlushers = {};

  void _registerSegmentFlusher(
    String segmentId,
    Future<bool> Function()? handler,
  ) {
    if (handler == null) {
      _segmentFlushers.remove(segmentId);
    } else {
      _segmentFlushers[segmentId] = handler;
    }
  }

  String _segmentSearch = '';
  final TextEditingController _searchController = TextEditingController();
  String _statusFilter = 'all';
  final Map<String, String> _pageFiltersByDocument = {};
  bool _focusedMode = false;
  bool _confirmingFocused = false;
  bool _compactView = false;
  bool _showMobileEditorFilters = false;
  bool _splitWindowsPanels = false;
  int _smallPaneIndex = 3;
  double _smallVisualFlex = 4;
  double _leftPanelWidth = 240;
  double _rightPanelWidth = 520;
  int _editorDockFlex = 6;
  _DockUtility _leftDockUtility = _DockUtility.proposals;
  _DockUtility _rightDockUtility = _DockUtility.notes;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters(String documentId) {
    _searchController.clear();
    setState(() {
      _segmentSearch = '';
      _statusFilter = 'all';
      _pageFiltersByDocument.remove(documentId);
    });
  }

  void _focusSegment(String segmentId) {
    if (_focusedSegmentId == segmentId) return;
    setState(() => _focusedSegmentId = segmentId);
  }

  void _selectDocument(String documentId) {
    setState(() {
      if (_selectedDocumentId != documentId) {
        _focusedSegmentId = null;
        _selectedSegmentIds.clear();
      }
      _selectedDocumentId = documentId;
    });
  }

  void _selectSegment(String segmentId, bool selected) {
    setState(() {
      if (selected) {
        _selectedSegmentIds.add(segmentId);
      } else {
        _selectedSegmentIds.remove(segmentId);
      }
    });
  }

  Future<bool> _savePendingDrafts({bool showSuccess = true}) async {
    final strings = AppLocalizations.of(context)!;
    final drafts = Map<String, String>.of(_pendingDrafts);
    if (drafts.isEmpty) return true;
    try {
      final repository = ref.read(segmentRepositoryProvider);
      await Future.wait([
        for (final entry in drafts.entries)
          repository.updateDraft(entry.key, entry.value),
      ]);
      for (final entry in drafts.entries) {
        if (_pendingDrafts[entry.key] == entry.value) {
          _pendingDrafts.remove(entry.key);
        }
      }
      if (mounted && showSuccess) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(strings.saveDraftsDone)));
      }
      return true;
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.saveDraftsError(localizeXliffError(strings, error)),
            ),
          ),
        );
      }
      return false;
    }
  }

  /// Confirma el segmento enfocado y avanza solo si la confirmación tuvo éxito.
  Future<void> _confirmFocusedSegment(List<Segment> visible) async {
    if (_confirmingFocused) return;
    final strings = AppLocalizations.of(context)!;
    final id = _focusedSegmentId;
    final index = visible.indexWhere((segment) => segment.id == id);
    if (id == null || index < 0) return;
    final segment = visible[index];
    final draft = _pendingDrafts[id] ?? segment.draftText;
    final editedReviewed =
        segment.status == SegmentStatus.reviewed.value &&
        draft != segment.draftText;
    if (!segment.isActive ||
        draft.trim().isEmpty ||
        (segment.status == SegmentStatus.reviewed.value && !editedReviewed)) {
      return;
    }
    setState(() => _confirmingFocused = true);
    try {
      // La fila tiene su propio debounce/cola de guardado. Vaciarla primero
      // impide que un guardado tardío invalide la confirmación recién creada.
      final flusher = _segmentFlushers[id];
      if (flusher != null) {
        if (!await flusher() || !mounted) return;
        if (_pendingDrafts[id] == draft) _pendingDrafts.remove(id);
      }
      if (!await _savePendingDrafts(showSuccess: false) || !mounted) return;
      await ref.read(segmentRepositoryProvider).confirm(id);
      if (mounted && index < visible.length - 1) {
        _focusSegment(visible[index + 1].id);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.operationError(localizeXliffError(strings, error)),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _confirmingFocused = false);
    }
  }

  void _moveFocus(List<Segment> visible, int delta) {
    if (visible.isEmpty) return;
    final index = visible.indexWhere(
      (segment) => segment.id == _focusedSegmentId,
    );
    final nextIndex = index < 0
        ? 0
        : (index + delta).clamp(0, visible.length - 1);
    _focusSegment(visible[nextIndex].id);
  }

  Future<void> _undoLastOperation(String documentId) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final kind = await ref
          .read(segmentRepositoryProvider)
          .undoLastOperation(documentId);
      if (!mounted) return;
      setState(() {
        _selectedSegmentIds.clear();
        _focusedSegmentId = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            strings.operationReverted(switch (kind) {
              'import' => strings.operationImport,
              'split' => strings.operationSplit,
              'merge' => strings.operationMerge,
              _ => kind,
            }),
          ),
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.operationError(localizeXliffError(strings, error)),
            ),
          ),
        );
      }
    }
  }

  Future<void> _setSegmentActive(Segment segment, bool isActive) async {
    final strings = AppLocalizations.of(context)!;
    try {
      await ref
          .read(segmentRepositoryProvider)
          .setSegmentActive(segment.id, isActive);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              isActive ? strings.segmentRestored : strings.segmentIgnored,
            ),
            action: isActive
                ? null
                : SnackBarAction(
                    label: strings.restore,
                    onPressed: () => _setSegmentActive(segment, true),
                  ),
          ),
        );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.operationError(localizeXliffError(strings, error)),
            ),
          ),
        );
      }
    }
  }

  Future<void> _deleteSegment(Segment segment) async {
    final strings = AppLocalizations.of(context)!;
    try {
      await ref
          .read(segmentRepositoryProvider)
          .deleteSegmentPermanently(segment.id);
      if (!mounted) return;
      setState(() {
        _selectedSegmentIds.remove(segment.id);
        if (_focusedSegmentId == segment.id) _focusedSegmentId = null;
        _pendingDrafts.remove(segment.id);
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.segmentDeleted)));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.deleteSegmentError(localizeXliffError(strings, error)),
            ),
          ),
        );
      }
    }
  }

  Future<void> _mergeSelected(List<Segment> segments) async {
    final strings = AppLocalizations.of(context)!;
    final selected = segments
        .where((segment) => _selectedSegmentIds.contains(segment.id))
        .map((segment) => segment.id)
        .toList();
    try {
      await ref.read(segmentRepositoryProvider).mergeSegments(selected);
      if (mounted) {
        setState(() {
          _selectedSegmentIds.clear();
          _focusedSegmentId = null;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(strings.segmentsMergedUndo)));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.operationError(localizeXliffError(strings, error)),
            ),
          ),
        );
      }
    }
  }

  Future<void> _importFile(
    String documentId,
    String sourceLanguage,
    String targetLanguage,
  ) async {
    final strings = AppLocalizations.of(context)!;
    final operationId = await showDialog<String>(
      context: context,
      builder: (_) => SegmentImportDialog(
        sourceLanguage: sourceLanguage,
        targetLanguage: targetLanguage,
        onImport: (rows, {required provenance, template}) => ref
            .read(segmentRepositoryProvider)
            .importSegmentsStream(
              documentId,
              rows,
              provenance: provenance,
              template: template,
            ),
      ),
    );
    if (operationId != null && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.importCompletedUndo)));
    }
  }

  Widget _importMenuButton({
    required String documentId,
    required String sourceLanguage,
    required String targetLanguage,
    required bool disabled,
    required String label,
  }) {
    final strings = AppLocalizations.of(context)!;
    return MenuAnchor(
      builder: (context, controller, child) => FilledButton.icon(
        onPressed: disabled ? null : controller.open,
        icon: const Icon(Icons.upload_file_outlined),
        label: Text(label),
      ),
      menuChildren: [
        MenuItemButton(
          onPressed: disabled
              ? null
              : () => _importFile(documentId, sourceLanguage, targetLanguage),
          leadingIcon: const Icon(Icons.table_rows_outlined),
          child: Text(strings.importSegmentsMetadata),
        ),
        MenuItemButton(
          onPressed: disabled ? null : () => _importTaggedXliff(documentId),
          leadingIcon: const Icon(Icons.code),
          child: Text(strings.importProtectedXliff),
        ),
      ],
    );
  }

  Future<void> _importTaggedXliff(String documentId) async {
    final strings = AppLocalizations.of(context)!;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.importProtectedXliff),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.protectedXliffSummary),
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: Text(strings.showDetails),
                children: [Text(strings.protectedXliffWarning)],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.chooseFile),
          ),
        ],
      ),
    );
    if (accepted != true || !mounted) return;
    try {
      final files = await FilePicker.pickFiles(
        dialogTitle: strings.chooseXliff,
        type: FileType.custom,
        allowedExtensions: const [
          'xlf',
          'xliff',
          'mqxliff',
          'txlf',
          'sdlxliff',
        ],
      );
      if (files.isEmpty || !mounted) return;
      final file = files.first;
      final size = await file.length();
      if (size != null && size > TaggedXliffRepository.maxBytes) {
        throw FormatException(strings.xliffTooLarge);
      }
      final bytes = BytesBuilder(copy: false);
      await for (final chunk in file.readAsByteStream()) {
        if (bytes.length + chunk.length > TaggedXliffRepository.maxBytes) {
          throw FormatException(strings.xliffTooLarge);
        }
        bytes.add(chunk);
      }
      final xml = utf8.decode(bytes.takeBytes());
      final parsed = XliffTaggedDocument.parse(xml);
      if (parsed.hasOpaqueSubflows) {
        if (!mounted) return;
        final proceed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(strings.xliffSubflowWarningTitle),
            content: Text(strings.xliffSubflowWarning),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(strings.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(strings.continueAction),
              ),
            ],
          ),
        );
        if (proceed != true || !mounted) return;
      }
      final count = await TaggedXliffRepository(
        ref.read(databaseProvider),
      ).importDocument(documentId, xml);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(strings.protectedXliffImported(count))),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.protectedXliffImportError(
                localizeXliffError(strings, error),
              ),
            ),
          ),
        );
      }
    }
  }

  Future<void> _exportTaggedXliff(String documentId) async {
    final strings = AppLocalizations.of(context)!;
    final drafts = Map<String, String>.of(_pendingDrafts);
    if (!await _savePendingDrafts() || !mounted) return;
    try {
      final xml = await TaggedXliffRepository(
        ref.read(databaseProvider),
      ).exportDocument(documentId, drafts: drafts);
      await FilePicker.saveFile(
        dialogTitle: strings.exportProtectedXliff,
        fileName: 'kotoba-traduccion.xlf',
        bytes: Uint8List.fromList(utf8.encode(xml)),
        mimeType: 'application/xliff+xml',
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.protectedXliffExportError(
                localizeXliffError(strings, error),
              ),
            ),
          ),
        );
      }
    }
  }

  Future<void> _exportSegments(
    List<Segment> segments,
    Document document,
    String sourceLanguage,
    String targetLanguage,
  ) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final template = SegmentImportTemplate.decode(document.importTemplate);
      final request = await showDialog<ScriptExportRequest>(
        context: context,
        builder: (_) => ScriptExportDialog(
          segmentCount: segments.length,
          hasImportTemplate: template != null,
        ),
      );
      if (request == null || !mounted) return;
      final contents = exportSegments(
        segments,
        format: request.format,
        fields: request.fields,
        template: template,
        sourceLanguage: sourceLanguage,
        targetLanguage: targetLanguage,
        sourceLabel: strings.sourceColumn,
        translationLabel: strings.translation,
        statusLabel: strings.status,
        roleLabel: (role) => localizeSegmentRole(strings, role),
      );
      final extension = request.extensionFor(
        importedDelimiter: template?.delimiter,
      );
      final mimeType = switch (extension) {
        'txt' => 'text/plain',
        'csv' => 'text/csv',
        'xlf' => 'application/xliff+xml',
        _ => 'text/tab-separated-values',
      };
      await FilePicker.saveFile(
        dialogTitle: strings.exportScript,
        fileName: 'kotoba-guion.$extension',
        bytes: Uint8List.fromList(utf8.encode(contents)),
        mimeType: mimeType,
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              strings.scriptExportError(
                localizeScriptExportError(strings, error),
              ),
            ),
          ),
        );
      }
    }
  }

  Future<void> _createDocument() async {
    final repo = ref.read(documentRepositoryProvider);
    await showDialog<void>(
      context: context,
      builder: (_) => CreateDocumentDialog(
        onCreate: (title) async {
          final id = await repo.create(
            projectId: widget.projectId,
            title: title,
          );
          if (mounted) setState(() => _selectedDocumentId = id);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final projectAsync = ref.watch(projectProvider(widget.projectId));
    return projectAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(
        body: Center(child: Text(strings.workspaceOpenError('$error'))),
      ),
      data: (project) {
        if (project == null) {
          return Scaffold(
            appBar: AppBar(title: Text(strings.projectNotFound)),
            body: Center(
              child: FilledButton(
                onPressed: () => context.go('/'),
                child: Text(strings.backToLibrary),
              ),
            ),
          );
        }
        final size = MediaQuery.sizeOf(context);
        final mobilePlatform =
            Theme.of(context).platform == TargetPlatform.android ||
            Theme.of(context).platform == TargetPlatform.iOS;
        final compactLandscape =
            mobilePlatform &&
            size.shortestSide < 600 &&
            size.width > size.height;
        final keyboardLandscape =
            _modalSegmentId == null &&
            MediaQuery.viewInsetsOf(context).bottom > 0 &&
            size.width > size.height;
        return Scaffold(
          resizeToAvoidBottomInset: _modalSegmentId == null,
          appBar: keyboardLandscape
              ? null
              : AppBar(
                  toolbarHeight: compactLandscape ? 40 : kToolbarHeight,
                  leading: IconButton(
                    tooltip: strings.backToLibrary,
                    onPressed: () => context.go('/'),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  title: Row(
                    children: [
                      const KotobaLogo(size: 28),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              project.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '${project.sourceLanguage} → ${project.targetLanguage}',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    IconButton(
                      tooltip: strings.projectTools,
                      onPressed: () => showDialog<void>(
                        context: context,
                        builder: (_) => ProjectToolsDialog(
                          projectId: project.id,
                          sourceLanguage: project.sourceLanguage,
                          targetLanguage: project.targetLanguage,
                        ),
                      ),
                      icon: const Icon(Icons.tune_outlined),
                    ),
                    IconButton(
                      tooltip: strings.addDocument,
                      onPressed: _createDocument,
                      icon: const Icon(Icons.note_add_outlined),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              if (_modalSegmentId == null) {
                _modalWorkspaceSize = constraints.biggest;
                _modalScreenSize = MediaQuery.sizeOf(context);
              }
              final workspaceSize = _modalWorkspaceSize ?? constraints.biggest;
              return OverflowBox(
                alignment: Alignment.topLeft,
                minWidth: workspaceSize.width,
                maxWidth: workspaceSize.width,
                minHeight: workspaceSize.height,
                maxHeight: workspaceSize.height,
                child: SizedBox(
                  width: workspaceSize.width,
                  height: workspaceSize.height,
                  child: MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      size: _modalScreenSize ?? MediaQuery.sizeOf(context),
                    ),
                    child: _workspace(project),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _workspace(Project project) {
    final strings = AppLocalizations.of(context)!;
    final keyboardVisible =
        _modalSegmentId == null && MediaQuery.viewInsetsOf(context).bottom > 0;
    final size = MediaQuery.sizeOf(context);
    final keyboardLandscape = keyboardVisible && size.width > size.height;
    final mobilePlatform =
        Theme.of(context).platform == TargetPlatform.android ||
        Theme.of(context).platform == TargetPlatform.iOS;
    final compactLandscape =
        mobilePlatform && size.shortestSide < 600 && size.width > size.height;
    final documentsAsync = ref.watch(documentsProvider(widget.projectId));
    return documentsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) =>
          Center(child: Text(strings.workspaceDocumentsError('$error'))),
      data: (documents) {
        if (documents.isEmpty) {
          return Center(
            child: FilledButton.icon(
              onPressed: _createDocument,
              icon: const Icon(Icons.add),
              label: Text(strings.createDocument),
            ),
          );
        }
        final chosen = documents.any((d) => d.id == _selectedDocumentId)
            ? _selectedDocumentId!
            : documents.first.id;
        final segments =
            ref.watch(segmentsProvider(chosen)).value ?? <Segment>[];
        final activeSegments = segments
            .where((segment) => segment.isActive)
            .toList();
        final chosenDocument = documents.firstWhere((doc) => doc.id == chosen);
        final pages = _pagesIn(activeSegments);
        final pageFilter = _pageFiltersByDocument[chosen] ?? 'all';
        return LayoutBuilder(
          builder: (context, constraints) {
            final desktop =
                constraints.maxWidth >= 1120 &&
                !(mobilePlatform && keyboardLandscape);
            if (desktop) {
              final leftWidth = _leftPanelWidth
                  .clamp(180.0, math.min(320.0, constraints.maxWidth - 856))
                  .toDouble();
              final rightWidth = _rightPanelWidth
                  .clamp(
                    360.0,
                    math.min(760.0, constraints.maxWidth - leftWidth - 496),
                  )
                  .toDouble();
              return Row(
                children: [
                  SizedBox(
                    width: leftWidth,
                    child: _documentSidebar(
                      documents,
                      chosen,
                      pages,
                      pageFilter,
                    ),
                  ),
                  _resizeHandle(
                    onDrag: (delta) => setState(() {
                      final maximum = math.min(
                        320.0,
                        constraints.maxWidth - rightWidth - 496,
                      );
                      _leftPanelWidth = (_leftPanelWidth + delta)
                          .clamp(180.0, maximum)
                          .toDouble();
                    }),
                  ),
                  Expanded(
                    child: VisualContextDialog(
                      key: ValueKey('visual-$chosen'),
                      projectId: widget.projectId,
                      documentId: chosen,
                      segments: activeSegments,
                      focusedSegmentId: _focusedSegmentId,
                      onSegmentFocused: _focusSegment,
                      embedded: true,
                    ),
                  ),
                  _resizeHandle(
                    onDrag: (delta) => setState(() {
                      final maximum = math.min(
                        760.0,
                        constraints.maxWidth - leftWidth - 496,
                      );
                      _rightPanelWidth = (_rightPanelWidth - delta)
                          .clamp(360.0, maximum)
                          .toDouble();
                    }),
                  ),
                  SizedBox(
                    width: rightWidth,
                    child: _desktopDock(
                      chosen,
                      pageFilter,
                      chosenDocument,
                      activeSegments,
                      project,
                    ),
                  ),
                ],
              );
            }
            return Column(
              children: [
                Offstage(
                  offstage: keyboardLandscape,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            key: ValueKey(chosen),
                            initialValue: chosen,
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: strings.document,
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 9,
                              ),
                            ),
                            items: [
                              for (final doc in documents)
                                DropdownMenuItem(
                                  value: doc.id,
                                  child: Text(
                                    doc.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                            onChanged: (id) {
                              if (id != null) _selectDocument(id);
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          tooltip: strings.newDocument,
                          onPressed: _createDocument,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _smallPaneIndex,
                    children: [
                      _documentSidebar(documents, chosen, pages, pageFilter),
                      _segmentWorkspace(
                        chosen,
                        pageFilter,
                        chosenDocument,
                        project.sourceLanguage,
                        project.targetLanguage,
                        compactToolbar: true,
                      ),
                      _contextPanel(chosen, activeSegments, project),
                      _editorVisualWorkspace(
                        chosen,
                        pageFilter,
                        chosenDocument,
                        activeSegments,
                        project,
                      ),
                    ],
                  ),
                ),
                if (!keyboardVisible)
                  SafeArea(
                    top: false,
                    child: NavigationBar(
                      height: compactLandscape ? 48 : 68,
                      labelBehavior:
                          NavigationDestinationLabelBehavior.onlyShowSelected,
                      selectedIndex: _smallPaneIndex,
                      onDestinationSelected: (index) =>
                          setState(() => _smallPaneIndex = index),
                      destinations: [
                        NavigationDestination(
                          icon: Icon(Icons.folder_open_outlined),
                          selectedIcon: Icon(Icons.folder_open),
                          label: strings.documents,
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.edit_note_outlined),
                          selectedIcon: Icon(Icons.edit_note),
                          label: strings.editor,
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.image_outlined),
                          selectedIcon: Icon(Icons.image),
                          label: strings.visualContextUtilities,
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.splitscreen_outlined),
                          selectedIcon: Icon(Icons.splitscreen),
                          label: strings.editorAndContext,
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _editorVisualWorkspace(
    String documentId,
    String selectedPage,
    Document document,
    List<Segment> segments,
    Project project,
  ) => LayoutBuilder(
    builder: (context, constraints) {
      final horizontal =
          (constraints.maxWidth >= 760 ||
              ((Theme.of(context).platform == TargetPlatform.android ||
                      Theme.of(context).platform == TargetPlatform.iOS) &&
                  MediaQuery.sizeOf(context).width >
                      MediaQuery.sizeOf(context).height &&
                  constraints.maxWidth >= 560)) &&
          constraints.maxWidth > constraints.maxHeight;
      final visual = VisualContextDialog(
        key: ValueKey('split-visual-$documentId'),
        projectId: widget.projectId,
        documentId: documentId,
        segments: segments,
        focusedSegmentId: _focusedSegmentId,
        onSegmentFocused: _focusSegment,
        embedded: true,
        compactControls: true,
      );
      final editor = _segmentWorkspace(
        documentId,
        selectedPage,
        document,
        project.sourceLanguage,
        project.targetLanguage,
        compactToolbar: true,
      );
      if (horizontal) {
        return Row(
          children: [
            Expanded(flex: _smallVisualFlex.round(), child: visual),
            _splitHandle(
              horizontal: true,
              onDelta: (delta) => setState(() {
                _smallVisualFlex = (_smallVisualFlex + delta / 40).clamp(
                  2.0,
                  7.0,
                );
              }),
            ),
            Expanded(flex: 10 - _smallVisualFlex.round(), child: editor),
          ],
        );
      }
      return Column(
        children: [
          Expanded(flex: _smallVisualFlex.round(), child: visual),
          _splitHandle(
            horizontal: false,
            onDelta: (delta) => setState(() {
              _smallVisualFlex = (_smallVisualFlex - delta / 40).clamp(
                2.0,
                7.0,
              );
            }),
          ),
          Expanded(flex: 10 - _smallVisualFlex.round(), child: editor),
        ],
      );
    },
  );

  Widget _splitHandle({
    required bool horizontal,
    required ValueChanged<double> onDelta,
  }) => MouseRegion(
    cursor: horizontal
        ? SystemMouseCursors.resizeColumn
        : SystemMouseCursors.resizeRow,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: horizontal
          ? (details) => onDelta(details.delta.dx)
          : null,
      onVerticalDragUpdate: horizontal
          ? null
          : (details) => onDelta(details.delta.dy),
      child: SizedBox(
        width: horizontal ? 12 : double.infinity,
        height: horizontal ? double.infinity : 12,
        child: Center(
          child: Container(
            width: horizontal ? 2 : 40,
            height: horizontal ? 40 : 2,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _resizeHandle({required ValueChanged<double> onDrag}) => MouseRegion(
    cursor: SystemMouseCursors.resizeColumn,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: (details) => onDrag(details.delta.dx),
      child: SizedBox(
        width: 8,
        child: Center(
          child: Container(
            width: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
    ),
  );

  Widget _documentSidebar(
    List<Document> documents,
    String chosen,
    List<String> pages,
    String selectedPage,
  ) {
    final strings = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 8, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      strings.documents,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    tooltip: strings.newDocument,
                    onPressed: _createDocument,
                    icon: const Icon(Icons.note_add_outlined),
                  ),
                ],
              ),
              DropdownButtonFormField<String>(
                key: ValueKey('$chosen-$selectedPage'),
                initialValue: pages.contains(selectedPage)
                    ? selectedPage
                    : 'all',
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: strings.page,
                  prefixIcon: Icon(Icons.filter_list),
                  isDense: true,
                ),
                items: [
                  DropdownMenuItem(value: 'all', child: Text(strings.allPages)),
                  for (final page in pages)
                    DropdownMenuItem(
                      value: page,
                      child: Text(
                        strings.pageNumber(page),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: pages.isEmpty
                    ? null
                    : (page) => setState(
                        () => _pageFiltersByDocument[chosen] = page ?? 'all',
                      ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: documents.length,
            itemBuilder: (context, index) {
              final doc = documents[index];
              return ListTile(
                leading: const Icon(Icons.description_outlined),
                selected: doc.id == chosen,
                title: Text(
                  doc.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => _selectDocument(doc.id),
              );
            },
          ),
        ),
      ],
    );
  }

  List<String> _pagesIn(List<Segment> segments) {
    final pages = segments.expand(_pagesOf).toSet().toList()..sort();
    return pages;
  }

  List<String> _pagesOf(Segment segment) {
    try {
      final decoded = jsonDecode(segment.metadata);
      if (decoded is! Map) return const [];
      for (final key in const [
        'page',
        'pagina',
        'pageNumber',
        'page_number',
        'pages',
      ]) {
        final value = decoded[key];
        if (value is Iterable) {
          return value
              .map((page) => page.toString().trim())
              .where((page) => page.isNotEmpty)
              .toList();
        }
        final page = value?.toString().trim();
        if (page != null && page.isNotEmpty) return [page];
      }
      return const [];
    } on FormatException {
      return const [];
    }
  }

  Widget _contextPanel(
    String documentId,
    List<Segment> segments,
    Project project,
  ) {
    final strings = AppLocalizations.of(context)!;
    final focusedId = _focusedSegmentId;
    final focused = segments
        .where((segment) => segment.id == focusedId)
        .firstOrNull;
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          TabBar(
            tabs: [
              for (final (icon, label) in [
                (Icons.image_outlined, strings.visualContext),
                (Icons.forum_outlined, strings.proposals),
                (Icons.sticky_note_2_outlined, strings.notes),
                (Icons.menu_book_outlined, strings.glossaryAndMemory),
              ])
                Tab(
                  icon: Tooltip(message: label, child: Icon(icon)),
                ),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                VisualContextDialog(
                  key: ValueKey('visual-$documentId'),
                  projectId: widget.projectId,
                  documentId: documentId,
                  segments: segments,
                  focusedSegmentId: focusedId,
                  onSegmentFocused: _focusSegment,
                  embedded: true,
                  compactControls: true,
                ),
                if (focused == null)
                  _UtilityPlaceholder(
                    icon: Icons.forum_outlined,
                    message: strings.selectSegmentForProposals,
                  )
                else
                  SegmentProposalsDialog(
                    key: ValueKey('proposals-${focused.id}'),
                    projectId: widget.projectId,
                    segmentId: focused.id,
                    segmentNumber: segments.indexOf(focused) + 1,
                    embedded: true,
                  ),
                if (focused == null)
                  _UtilityPlaceholder(
                    icon: Icons.sticky_note_2_outlined,
                    message: strings.selectSegmentForNotes,
                  )
                else
                  ProjectNotesDialog(
                    key: ValueKey('notes-${focused.id}'),
                    projectId: widget.projectId,
                    targetType: 'segment',
                    targetId: focused.id,
                    title: strings.segmentNotes(segments.indexOf(focused) + 1),
                    embedded: true,
                  ),
                ResourceManagerDialog(
                  key: ValueKey('resources-${project.id}'),
                  projectId: project.id,
                  sourceLanguage: project.sourceLanguage,
                  targetLanguage: project.targetLanguage,
                  embedded: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _desktopDock(
    String documentId,
    String selectedPage,
    Document document,
    List<Segment> segments,
    Project project,
  ) {
    final strings = AppLocalizations.of(context)!;
    final isWindows = !kIsWeb && Platform.isWindows;
    final focused = segments
        .where((segment) => segment.id == _focusedSegmentId)
        .firstOrNull;
    final segmentNumber = focused == null ? 0 : segments.indexOf(focused) + 1;
    final editor = _segmentWorkspace(
      documentId,
      selectedPage,
      document,
      project.sourceLanguage,
      project.targetLanguage,
    );

    Widget utility(_DockUtility choice) =>
        _dockUtilityContent(choice, project, focused, segmentNumber);

    if (isWindows && _splitWindowsPanels) {
      return Column(
        children: [
          SizedBox(
            height: 48,
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(strings.dockPanels),
                  ),
                ),
                IconButton(
                  tooltip: strings.dockInTabs,
                  onPressed: () => setState(() => _splitWindowsPanels = false),
                  icon: const Icon(Icons.tab_outlined),
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => Column(
                children: [
                  Expanded(flex: _editorDockFlex, child: editor),
                  MouseRegion(
                    cursor: SystemMouseCursors.resizeRow,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onVerticalDragUpdate: (details) => setState(() {
                        _editorDockFlex =
                            (_editorDockFlex - details.delta.dy / 70)
                                .round()
                                .clamp(3, 8);
                      }),
                      child: SizedBox(
                        height: 8,
                        width: double.infinity,
                        child: Center(
                          child: Container(
                            width: 44,
                            height: 1,
                            color: Theme.of(context).colorScheme.outlineVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 10 - _editorDockFlex,
                    child: Row(
                      children: [
                        Expanded(
                          child: _dockUtilitySection(
                            _leftDockUtility,
                            (choice) =>
                                setState(() => _leftDockUtility = choice),
                            utility(_leftDockUtility),
                          ),
                        ),
                        const VerticalDivider(width: 1),
                        Expanded(
                          child: _dockUtilitySection(
                            _rightDockUtility,
                            (choice) =>
                                setState(() => _rightDockUtility = choice),
                            utility(_rightDockUtility),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          SizedBox(
            height: 48,
            child: Row(
              children: [
                Expanded(
                  child: TabBar(
                    tabs: [
                      for (final (icon, label) in [
                        (Icons.edit_note_outlined, strings.bilingualEditor),
                        (Icons.forum_outlined, strings.proposals),
                        (Icons.sticky_note_2_outlined, strings.notes),
                        (Icons.menu_book_outlined, strings.glossaryAndMemory),
                      ])
                        Tab(
                          icon: Tooltip(message: label, child: Icon(icon)),
                        ),
                    ],
                  ),
                ),
                if (isWindows)
                  IconButton(
                    tooltip: strings.splitPanels,
                    onPressed: () => setState(() => _splitWindowsPanels = true),
                    icon: const Icon(Icons.view_sidebar_outlined),
                  ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                editor,
                utility(_DockUtility.proposals),
                utility(_DockUtility.notes),
                utility(_DockUtility.resources),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dockUtilitySection(
    _DockUtility selected,
    ValueChanged<_DockUtility> onChanged,
    Widget content,
  ) {
    final strings = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
          child: DropdownButtonFormField<_DockUtility>(
            initialValue: selected,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: strings.dockedPanel,
              isDense: true,
            ),
            items: [
              DropdownMenuItem(
                value: _DockUtility.proposals,
                child: Text(strings.proposals),
              ),
              DropdownMenuItem(
                value: _DockUtility.notes,
                child: Text(strings.notes),
              ),
              DropdownMenuItem(
                value: _DockUtility.resources,
                child: Text(strings.glossaryAndMemory),
              ),
            ],
            onChanged: (value) {
              if (value != null) onChanged(value);
            },
          ),
        ),
        Expanded(child: content),
      ],
    );
  }

  Widget _dockUtilityContent(
    _DockUtility choice,
    Project project,
    Segment? focused,
    int segmentNumber,
  ) {
    final strings = AppLocalizations.of(context)!;
    if (choice == _DockUtility.resources) {
      return ResourceManagerDialog(
        key: ValueKey('resources-${project.id}'),
        projectId: project.id,
        sourceLanguage: project.sourceLanguage,
        targetLanguage: project.targetLanguage,
        embedded: true,
      );
    }
    if (focused == null) {
      return _UtilityPlaceholder(
        icon: choice == _DockUtility.proposals
            ? Icons.forum_outlined
            : Icons.sticky_note_2_outlined,
        message: choice == _DockUtility.proposals
            ? strings.selectSegmentForProposals
            : strings.selectSegmentForNotes,
      );
    }
    if (choice == _DockUtility.proposals) {
      return SegmentProposalsDialog(
        key: ValueKey('proposals-${focused.id}'),
        projectId: project.id,
        segmentId: focused.id,
        segmentNumber: segmentNumber,
        embedded: true,
      );
    }
    return ProjectNotesDialog(
      key: ValueKey('notes-${focused.id}'),
      projectId: widget.projectId,
      targetType: 'segment',
      targetId: focused.id,
      title: strings.segmentNotes(segmentNumber),
      embedded: true,
    );
  }

  /// Phone and narrow split-pane toolbar: the editor must remain the main
  /// content, not a tall stack of search fields and import/export buttons.
  Widget _mobileEditorToolbar({
    required String documentId,
    required Document document,
    required String sourceLanguage,
    required String targetLanguage,
    required List<Segment> segments,
    required List<Segment> shown,
    required List<Segment> visible,
    required int translated,
    required int focusedIndex,
    required bool canConfirmFocused,
    required bool canUndo,
  }) {
    final strings = AppLocalizations.of(context)!;
    final tagged = document.taggedXliff != null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 2, 8, 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${strings.bilingualEditor} · $translated/${segments.length}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              IconButton(
                tooltip: strings.searchInDocument,
                isSelected: _showMobileEditorFilters,
                onPressed: () => setState(
                  () => _showMobileEditorFilters = !_showMobileEditorFilters,
                ),
                icon: const Icon(Icons.search),
              ),
              IconButton(
                tooltip: _focusedMode
                    ? strings.showAllSegments
                    : strings.focusMode,
                isSelected: _focusedMode,
                onPressed: () => setState(() => _focusedMode = !_focusedMode),
                icon: const Icon(Icons.center_focus_strong),
              ),
              PopupMenuButton<String>(
                key: const ValueKey('mobile-editor-actions'),
                tooltip: strings.projectTools,
                icon: const Icon(Icons.more_vert),
                onSelected: (action) {
                  if (action == 'save') {
                    _savePendingDrafts();
                  } else if (action == 'compact') {
                    setState(() => _compactView = !_compactView);
                  } else if (action == 'import') {
                    _importFile(documentId, sourceLanguage, targetLanguage);
                  } else if (action == 'importXliff') {
                    _importTaggedXliff(documentId);
                  } else if (action == 'paste') {
                    _addSegments(documentId);
                  } else if (action == 'export') {
                    _exportSegments(
                      shown,
                      document,
                      sourceLanguage,
                      targetLanguage,
                    );
                  } else if (action == 'exportXliff') {
                    _exportTaggedXliff(documentId);
                  } else if (action == 'undo') {
                    _undoLastOperation(documentId);
                  } else if (action == 'merge') {
                    _mergeSelected(segments);
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'save',
                    child: Text(strings.saveAllDrafts),
                  ),
                  PopupMenuItem(
                    value: 'compact',
                    child: Text(
                      _compactView
                          ? strings.switchToCards
                          : strings.switchToCompact,
                    ),
                  ),
                  if (!tagged) ...[
                    PopupMenuItem(
                      value: 'import',
                      child: Text(strings.importSegmentsMetadata),
                    ),
                    PopupMenuItem(
                      value: 'importXliff',
                      child: Text(strings.importProtectedXliff),
                    ),
                    PopupMenuItem(
                      value: 'paste',
                      child: Text(strings.pasteText),
                    ),
                    if (shown.isNotEmpty)
                      PopupMenuItem(
                        value: 'export',
                        child: Text(strings.exportScript),
                      ),
                    if (canUndo)
                      PopupMenuItem(value: 'undo', child: Text(strings.undo)),
                    if (_selectedSegmentIds.length > 1)
                      PopupMenuItem(
                        value: 'merge',
                        child: Text(
                          strings.mergeCount(_selectedSegmentIds.length),
                        ),
                      ),
                  ] else
                    PopupMenuItem(
                      value: 'exportXliff',
                      child: Text(strings.exportProtectedXliff),
                    ),
                ],
              ),
            ],
          ),
          if (_focusedMode && visible.isNotEmpty)
            Row(
              children: [
                IconButton(
                  tooltip: strings.previousSegment,
                  onPressed: focusedIndex > 0
                      ? () => _moveFocus(visible, -1)
                      : null,
                  icon: const Icon(Icons.chevron_left),
                ),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: canConfirmFocused
                        ? () => _confirmFocusedSegment(visible)
                        : null,
                    icon: const Icon(Icons.check_circle_outline, size: 19),
                    label: Text(
                      strings.confirmAndNext,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: strings.nextSegment,
                  onPressed:
                      focusedIndex >= 0 && focusedIndex < visible.length - 1
                      ? () => _moveFocus(visible, 1)
                      : null,
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          if (_showMobileEditorFilters)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) =>
                          setState(() => _segmentSearch = value),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search, size: 20),
                        hintText: strings.searchInDocument,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    flex: 2,
                    child: DropdownButtonFormField<String>(
                      key: ValueKey('mobile-status-$_statusFilter'),
                      initialValue: _statusFilter,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: strings.status,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 8,
                        ),
                      ),
                      items: [
                        DropdownMenuItem(
                          value: 'all',
                          child: Text(
                            strings.allStatuses,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'ignored',
                          child: Text(strings.ignored),
                        ),
                        for (final status in SegmentStatus.values)
                          DropdownMenuItem(
                            value: status.value,
                            child: Text(
                              status.localizedLabel(strings),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (value) =>
                          setState(() => _statusFilter = value ?? 'all'),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _segmentWorkspace(
    String documentId,
    String selectedPage,
    Document document,
    String sourceLanguage,
    String targetLanguage, {
    bool compactToolbar = false,
  }) {
    final strings = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final platform = Theme.of(context).platform;
    final editInDialog =
        (platform == TargetPlatform.android ||
            platform == TargetPlatform.iOS) &&
        (size.shortestSide < 600 || size.width > size.height);
    final segmentsAsync = ref.watch(segmentsProvider(documentId));
    final operationAsync = ref.watch(lastSegmentOperationProvider(documentId));
    return segmentsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) =>
          Center(child: Text(strings.workspaceSegmentsError('$error'))),
      data: (segments) {
        final translated = segments
            .where(
              (segment) =>
                  segment.isActive &&
                      segment.status == SegmentStatus.translated.value ||
                  segment.isActive &&
                      segment.status == SegmentStatus.reviewed.value,
            )
            .length;
        final query = _segmentSearch.toLowerCase().trim();
        final visible = segments.where((segment) {
          if (segment.id == _modalSegmentId) return true;
          final matchesStatus = _statusFilter == 'ignored'
              ? !segment.isActive
              : segment.isActive &&
                    (_statusFilter == 'all' || segment.status == _statusFilter);
          final matchesPage =
              selectedPage == 'all' || _pagesOf(segment).contains(selectedPage);
          final matchesText =
              query.isEmpty ||
              segment.sourceText.toLowerCase().contains(query) ||
              segment.draftText.toLowerCase().contains(query);
          return matchesStatus && matchesPage && matchesText;
        }).toList();
        if (visible.isNotEmpty &&
            !visible.any((segment) => segment.id == _focusedSegmentId)) {
          _focusedSegmentId = visible.first.id;
        } else if (visible.isEmpty) {
          _focusedSegmentId = null;
        }
        final shown = _focusedMode && _focusedSegmentId != null
            ? visible
                  .where((segment) => segment.id == _focusedSegmentId)
                  .toList()
            : visible;
        final focusedIndex = visible.indexWhere(
          (segment) => segment.id == _focusedSegmentId,
        );
        final focused = focusedIndex < 0 ? null : visible[focusedIndex];
        final focusedDraft = focused == null
            ? ''
            : _pendingDrafts[focused.id] ?? focused.draftText;
        final canConfirmFocused =
            !_confirmingFocused &&
            focused != null &&
            focused.isActive &&
            focusedDraft.trim().isNotEmpty &&
            (focused.status != SegmentStatus.reviewed.value ||
                focusedDraft != focused.draftText);
        return CallbackShortcuts(
          bindings: {
            SingleActivator(LogicalKeyboardKey.keyS, control: true):
                _savePendingDrafts,
            SingleActivator(LogicalKeyboardKey.enter, control: true): () =>
                _confirmFocusedSegment(visible),
            SingleActivator(LogicalKeyboardKey.arrowDown, alt: true): () =>
                _moveFocus(visible, 1),
            SingleActivator(LogicalKeyboardKey.arrowUp, alt: true): () =>
                _moveFocus(visible, -1),
          },
          child: Focus(
            autofocus: true,
            child: Column(
              children: [
                if (compactToolbar || MediaQuery.sizeOf(context).width < 600)
                  _mobileEditorToolbar(
                    documentId: documentId,
                    document: document,
                    sourceLanguage: sourceLanguage,
                    targetLanguage: targetLanguage,
                    segments: segments,
                    shown: shown,
                    visible: visible,
                    translated: translated,
                    focusedIndex: focusedIndex,
                    canConfirmFocused: canConfirmFocused,
                    canUndo: operationAsync.value != null,
                  )
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxHeight: double.infinity,
                    ),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        strings.bilingualEditor,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleLarge,
                                      ),
                                      Text(
                                        strings.confirmedSegmentCount(
                                          translated,
                                          segments.length,
                                        ),
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: strings.saveAllDrafts,
                                  onPressed: _savePendingDrafts,
                                  icon: const Icon(Icons.save_outlined),
                                ),
                                IconButton(
                                  tooltip: _focusedMode
                                      ? strings.showAllSegments
                                      : strings.focusMode,
                                  onPressed: () => setState(
                                    () => _focusedMode = !_focusedMode,
                                  ),
                                  isSelected: _focusedMode,
                                  icon: const Icon(Icons.center_focus_strong),
                                ),
                                IconButton(
                                  tooltip: _compactView
                                      ? strings.switchToCards
                                      : strings.switchToCompact,
                                  onPressed: () => setState(
                                    () => _compactView = !_compactView,
                                  ),
                                  isSelected: _compactView,
                                  icon: Icon(
                                    _compactView
                                        ? Icons.view_agenda_outlined
                                        : Icons.grid_view_outlined,
                                  ),
                                ),
                              ],
                            ),
                            if (_focusedMode && visible.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  IconButton.outlined(
                                    tooltip: strings.previousSegment,
                                    onPressed: focusedIndex > 0
                                        ? () => _moveFocus(visible, -1)
                                        : null,
                                    icon: const Icon(Icons.keyboard_arrow_up),
                                  ),
                                  FilledButton.icon(
                                    onPressed: canConfirmFocused
                                        ? () => _confirmFocusedSegment(visible)
                                        : null,
                                    icon: const Icon(
                                      Icons.check_circle_outline,
                                    ),
                                    label: Text(strings.confirmAndNext),
                                  ),
                                  IconButton.outlined(
                                    tooltip: strings.nextSegment,
                                    onPressed:
                                        focusedIndex >= 0 &&
                                            focusedIndex < visible.length - 1
                                        ? () => _moveFocus(visible, 1)
                                        : null,
                                    icon: const Icon(Icons.keyboard_arrow_down),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                SizedBox(
                                  width: 260,
                                  child: TextField(
                                    controller: _searchController,
                                    onChanged: (value) =>
                                        setState(() => _segmentSearch = value),
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.search),
                                      labelText: strings.searchInDocument,
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 180,
                                  child: DropdownButtonFormField<String>(
                                    key: ValueKey(
                                      'desktop-status-$_statusFilter',
                                    ),
                                    initialValue: _statusFilter,
                                    isExpanded: true,
                                    decoration: InputDecoration(
                                      labelText: strings.status,
                                      isDense: true,
                                    ),
                                    items: [
                                      DropdownMenuItem(
                                        value: 'all',
                                        child: Text(
                                          strings.allStatuses,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value: 'ignored',
                                        child: Text(
                                          strings.ignored,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      for (final status in SegmentStatus.values)
                                        DropdownMenuItem(
                                          value: status.value,
                                          child: Text(
                                            status.localizedLabel(strings),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                    ],
                                    onChanged: (value) => setState(
                                      () => _statusFilter = value ?? 'all',
                                    ),
                                  ),
                                ),
                                _importMenuButton(
                                  documentId: documentId,
                                  sourceLanguage: sourceLanguage,
                                  targetLanguage: targetLanguage,
                                  disabled: document.taggedXliff != null,
                                  label: strings.import,
                                ),
                                OutlinedButton.icon(
                                  onPressed: document.taggedXliff != null
                                      ? null
                                      : () => _addSegments(documentId),
                                  icon: const Icon(Icons.paste_outlined),
                                  label: Text(strings.pasteText),
                                ),
                                OutlinedButton.icon(
                                  onPressed:
                                      shown.isEmpty ||
                                          document.taggedXliff != null
                                      ? null
                                      : () => _exportSegments(
                                          shown,
                                          document,
                                          sourceLanguage,
                                          targetLanguage,
                                        ),
                                  icon: const Icon(Icons.download_outlined),
                                  label: Text(strings.exportScript),
                                ),
                                if (document.taggedXliff != null)
                                  FilledButton.tonalIcon(
                                    onPressed: () =>
                                        _exportTaggedXliff(documentId),
                                    icon: const Icon(Icons.download),
                                    label: Text(strings.exportProtectedXliff),
                                  ),
                                OutlinedButton.icon(
                                  onPressed:
                                      operationAsync.value == null ||
                                          document.taggedXliff != null
                                      ? null
                                      : () => _undoLastOperation(documentId),
                                  icon: const Icon(Icons.undo),
                                  label: Text(strings.undo),
                                ),
                                if (_selectedSegmentIds.length > 1 &&
                                    document.taggedXliff == null)
                                  OutlinedButton.icon(
                                    onPressed: () => _mergeSelected(segments),
                                    icon: const Icon(Icons.merge_type),
                                    label: Text(
                                      strings.mergeCount(
                                        _selectedSegmentIds.length,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                const Divider(height: 1),
                Expanded(
                  child: segments.isEmpty
                      ? Center(
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.edit_note_outlined, size: 48),
                                const SizedBox(height: 8),
                                Text(strings.emptyDocument),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: Text(
                                    strings.emptyDocumentHint,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  alignment: WrapAlignment.center,
                                  children: [
                                    _importMenuButton(
                                      documentId: documentId,
                                      sourceLanguage: sourceLanguage,
                                      targetLanguage: targetLanguage,
                                      disabled: document.taggedXliff != null,
                                      label: strings.importFile,
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: document.taggedXliff != null
                                          ? null
                                          : () => _addSegments(documentId),
                                      icon: const Icon(Icons.paste_outlined),
                                      label: Text(strings.pasteText),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      : visible.isEmpty
                      ? Center(
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(strings.noSegmentsForFilters),
                                if (_segmentSearch.isNotEmpty ||
                                    _statusFilter != 'all' ||
                                    selectedPage != 'all')
                                  TextButton.icon(
                                    onPressed: () => _clearFilters(documentId),
                                    icon: const Icon(
                                      Icons.filter_alt_off_outlined,
                                    ),
                                    label: Text(strings.clearFilters),
                                  ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                          itemCount: shown.length,
                          itemBuilder: (context, index) {
                            final segment = shown[index];
                            final documentIndex = segments.indexOf(segment);
                            return SegmentEditorCard(
                              key: ValueKey(segment.id),
                              segment: segment,
                              projectId: widget.projectId,
                              visibleNumber: documentIndex + 1,
                              showSuggestions:
                                  document.taggedXliff == null &&
                                  segment.id == _focusedSegmentId,
                              taggedXliff: document.taggedXliff != null,
                              editInDialog: editInDialog,
                              onModalEditingChanged: (editing) {
                                if (mounted) {
                                  setState(() {
                                    _modalSegmentId = editing
                                        ? segment.id
                                        : null;
                                  });
                                }
                              },
                              compact: _compactView,
                              autofocus:
                                  _focusedMode &&
                                  segment.id == _focusedSegmentId,
                              onFocused: () => _focusSegment(segment.id),
                              onSaveHandlerChanged: _registerSegmentFlusher,
                              onDraftChanged: (text) {
                                _pendingDrafts[segment.id] = text;
                                // En modo enfoque habilitar Confirmar al escribir,
                                // sin reconstruir todo el editor en modo tabla.
                                if (_focusedMode &&
                                    segment.id == _focusedSegmentId &&
                                    mounted) {
                                  setState(() {});
                                }
                              },
                              isSelected: _selectedSegmentIds.contains(
                                segment.id,
                              ),
                              onSelected: (value) =>
                                  _selectSegment(segment.id, value),
                              onActiveChanged: _setSegmentActive,
                              onDelete: _deleteSegment,
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _addSegments(String documentId) async {
    final repo = ref.read(segmentRepositoryProvider);
    await showDialog<void>(
      context: context,
      builder: (_) => AddSegmentsDialog(
        onAdd: (lines) => repo.addSegments(documentId, lines),
      ),
    );
  }
}

class _UtilityPlaceholder extends StatelessWidget {
  const _UtilityPlaceholder({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    ),
  );
}
