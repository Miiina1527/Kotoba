import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/kotoba_database.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'spell_check_error_localization.dart';
import '../data/segment_repository.dart';
import '../domain/segment_status.dart';
import '../domain/target_spell_check.dart';
import '../domain/tag_input_formatter.dart';
import '../../resources/data/translation_memory_repository.dart';
import 'review_segment_dialog.dart';
import 'segment_editorial_badges.dart';
import 'xliff_error_localization.dart';

enum _SegmentMenuAction { history, split, toggleActive, delete }

/// Cada fila posee su propio buffer y un guardado serializado.
/// Al cambiar de documento, dispose solicita guardar el texto pendiente.
class SegmentEditorCard extends ConsumerStatefulWidget {
  const SegmentEditorCard({
    super.key,
    required this.segment,
    required this.projectId,
    required this.visibleNumber,
    required this.showSuggestions,
    required this.onFocused,
    required this.onDraftChanged,
    this.onSaveHandlerChanged,
    required this.isSelected,
    required this.onSelected,
    required this.onActiveChanged,
    required this.onDelete,
    this.compact = false,
    this.autofocus = false,
    this.taggedXliff = false,
    this.editInDialog = false,
    this.onModalEditingChanged,
  });

  final Segment segment;
  final String projectId;
  final int visibleNumber;
  final bool showSuggestions;
  final VoidCallback onFocused;
  final ValueChanged<String> onDraftChanged;

  /// Permite a la barra del editor forzar el guardado serializado de esta fila.
  final void Function(String segmentId, Future<bool> Function()? handler)?
  onSaveHandlerChanged;
  final bool isSelected;
  final ValueChanged<bool> onSelected;
  final Future<void> Function(Segment segment, bool isActive) onActiveChanged;
  final Future<void> Function(Segment segment) onDelete;
  final bool compact;
  final bool autofocus;
  final bool taggedXliff;
  final bool editInDialog;
  final ValueChanged<bool>? onModalEditingChanged;

  @override
  ConsumerState<SegmentEditorCard> createState() => _SegmentEditorCardState();
}

class _SegmentEditorCardState extends ConsumerState<SegmentEditorCard>
    with AutomaticKeepAliveClientMixin {
  late final TextEditingController _controller;
  late final FocusNode _focus;
  late final SegmentRepository _repo;
  Timer? _debounce;
  Future<void> _saveQueue = Future<void>.value();
  String _lastQueued = '';
  Object? _saveError;
  bool _saving = false;
  bool _actionBusy = false;
  bool _applyingExternal = false;
  bool _disposing = false;
  bool _editingDialog = false;
  Future<
    (List<GlossaryEntry>, List<TranslationMemoryMatch>, Map<String, String>)
  >?
  _suggestions;
  bool _showAllSuggestions = false;
  Locale? _spellCheckLocale;
  TargetPlatform? _spellCheckPlatform;
  bool? _spellCheckMasksTags;
  int _spellCheckGeneration = 0;
  SpellCheckConfiguration? _spellCheckConfiguration;
  Object? _spellCheckError;

  @override
  bool get wantKeepAlive => _editingDialog;

  SpellCheckConfiguration? _spellCheckFor(String? language) {
    final platform = Theme.of(context).platform;
    if ((platform != TargetPlatform.android &&
            platform != TargetPlatform.windows) ||
        language == null) {
      _clearSpellCheck();
      return null;
    }
    final locale = targetSpellCheckLocale(language);
    if (locale == null) {
      _clearSpellCheck();
      return null;
    }
    if (locale != _spellCheckLocale ||
        platform != _spellCheckPlatform ||
        widget.taggedXliff != _spellCheckMasksTags) {
      final generation = ++_spellCheckGeneration;
      _spellCheckLocale = locale;
      _spellCheckPlatform = platform;
      _spellCheckMasksTags = widget.taggedXliff;
      _spellCheckError = null;
      _spellCheckConfiguration = SpellCheckConfiguration(
        spellCheckService: TargetSpellCheckService(
          locale,
          maskTags: widget.taggedXliff,
          delegate: platform == TargetPlatform.windows
              ? WindowsSpellCheckService(
                  onError: (message) {
                    if (!mounted ||
                        _disposing ||
                        generation != _spellCheckGeneration ||
                        message == _spellCheckError) {
                      return;
                    }
                    setState(() => _spellCheckError = message);
                  },
                )
              : null,
        ),
      );
    }
    return _spellCheckConfiguration;
  }

  void _clearSpellCheck() {
    if (_spellCheckConfiguration == null && _spellCheckError == null) return;
    _spellCheckGeneration++;
    _spellCheckLocale = null;
    _spellCheckPlatform = null;
    _spellCheckMasksTags = null;
    _spellCheckConfiguration = null;
    _spellCheckError = null;
  }

  @override
  void initState() {
    super.initState();
    _repo = ref.read(segmentRepositoryProvider);
    _controller = TextEditingController(text: widget.segment.draftText);
    _lastQueued = widget.segment.draftText;
    _focus = FocusNode();
    _controller.addListener(_onChanged);
    _focus.addListener(_onFocus);
    widget.onSaveHandlerChanged?.call(widget.segment.id, _flush);
    if (widget.showSuggestions && widget.segment.isActive) _loadSuggestions();
  }

  @override
  void didUpdateWidget(covariant SegmentEditorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showSuggestions != oldWidget.showSuggestions ||
        widget.segment.sourceText != oldWidget.segment.sourceText ||
        widget.segment.isActive != oldWidget.segment.isActive) {
      _showAllSuggestions = false;
      if (widget.showSuggestions && widget.segment.isActive) {
        _loadSuggestions();
      } else {
        _suggestions = null;
      }
    }
    // No pisar lo que el usuario esta escribiendo por un stream de SQLite.
    if (!_focus.hasFocus &&
        !_saving &&
        _debounce == null &&
        widget.segment.draftText != _controller.text) {
      _applyingExternal = true;
      _controller.text = widget.segment.draftText;
      _lastQueued = widget.segment.draftText;
      _applyingExternal = false;
    }
  }

  void _onFocus() {
    if (_focus.hasFocus) widget.onFocused();
    if (!_focus.hasFocus) unawaited(_flush().then((_) {}));
  }

  void _onChanged() {
    if (_applyingExternal) return;
    widget.onDraftChanged(_controller.text);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 450), () {
      _debounce = null;
      unawaited(_flush().then((_) {}));
    });
  }

  void _loadSuggestions() {
    final glossary = ref.read(glossaryRepositoryProvider);
    final memory = ref.read(translationMemoryRepositoryProvider);
    _suggestions =
        Future.wait([
          glossary.matchingEntries(widget.projectId, widget.segment.sourceText),
          glossary.watchForProject(widget.projectId).first,
          memory.search(
            projectId: widget.projectId,
            sourceText: widget.segment.sourceText,
          ),
        ]).then(
          (values) => (
            values[0] as List<GlossaryEntry>,
            values[2] as List<TranslationMemoryMatch>,
            {
              for (final resource in values[1] as List<Glossary>)
                resource.id: resource.name,
            },
          ),
        );
  }

  void _applySuggestion(String text) {
    final selection = _controller.selection;
    final start = selection.isValid
        ? selection.start.clamp(0, _controller.text.length)
        : _controller.text.length;
    final end = selection.isValid
        ? selection.end.clamp(0, _controller.text.length)
        : _controller.text.length;
    final nextText = _controller.text.replaceRange(start, end, text);
    _controller.value = TextEditingValue(
      text: nextText,
      selection: TextSelection.collapsed(offset: start + text.length),
    );
    _focus.requestFocus();
  }

  List<String> get _sourceTags => RegExp(r'\[\[KOTOBA:\d+(?::end)?\]\]')
      .allMatches(widget.segment.sourceText)
      .map((match) => match.group(0)!)
      .toList();

  void _insertTag(String marker) {
    final strings = AppLocalizations.of(context)!;
    final selection = _controller.selection;
    if (selection.isValid) {
      final formatter = TagInputFormatter();
      final next = _controller.value.replaced(selection, marker);
      if (formatter.formatEditUpdate(_controller.value, next) != next) {
        _message(strings.selectWholeTag);
        return;
      }
    }
    _applySuggestion(marker);
  }

  Widget _tagTools() {
    final strings = AppLocalizations.of(context)!;
    final markers = _sourceTags;
    if (markers.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        Text(strings.insertTag),
        for (final marker in markers)
          ActionChip(
            label: Text(marker),
            onPressed: widget.segment.isActive
                ? () => _insertTag(marker)
                : null,
          ),
      ],
    );
  }

  Future<void> _toggleActive() async {
    if (widget.segment.isActive && !await _flush()) return;
    await widget.onActiveChanged(widget.segment, !widget.segment.isActive);
  }

  Future<void> _deletePermanently() async {
    if (!await _flush()) return;
    if (!mounted) return;
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.deleteSegmentPermanently),
        content: Text(strings.deleteSegmentWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(strings.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) await widget.onDelete(widget.segment);
  }

  /// Un único menú para acciones secundarias y destructivas.
  Widget _segmentActionsMenu() {
    final strings = AppLocalizations.of(context)!;
    return PopupMenuButton<_SegmentMenuAction>(
      key: ValueKey('segment-actions-${widget.segment.id}'),
      tooltip: strings.moreSegmentActions,
      enabled: !_actionBusy,
      icon: const Icon(Icons.more_vert),
      onSelected: (action) {
        switch (action) {
          case _SegmentMenuAction.history:
            unawaited(_showHistory());
            break;
          case _SegmentMenuAction.split:
            unawaited(_split());
            break;
          case _SegmentMenuAction.toggleActive:
            unawaited(_toggleActive());
            break;
          case _SegmentMenuAction.delete:
            unawaited(_deletePermanently());
            break;
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _SegmentMenuAction.history,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: const Icon(Icons.history_outlined),
            title: Text(strings.confirmationHistory),
          ),
        ),
        if (!widget.taggedXliff && widget.segment.isActive)
          PopupMenuItem(
            value: _SegmentMenuAction.split,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: const Icon(Icons.call_split),
              title: Text(strings.splitSegment),
            ),
          ),
        if (!widget.taggedXliff)
          PopupMenuItem(
            value: _SegmentMenuAction.toggleActive,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: Icon(
                widget.segment.isActive
                    ? Icons.visibility_off_outlined
                    : Icons.restore,
              ),
              title: Text(
                widget.segment.isActive
                    ? strings.ignoreSegment
                    : strings.restoreSegment,
              ),
            ),
          ),
        if (!widget.taggedXliff)
          PopupMenuItem(
            value: _SegmentMenuAction.delete,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: Icon(
                Icons.delete_outline,
                color: Theme.of(context).colorScheme.error,
              ),
              title: Text(
                strings.deletePermanently,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ),
      ],
    );
  }

  /// Estado del autoguardado visible sin tener que abrir un diálogo.
  Widget _saveStateIndicator(ThemeData theme, {bool compact = false}) {
    final strings = AppLocalizations.of(context)!;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _controller,
      builder: (context, value, _) {
        final pending = value.text != _lastQueued || _debounce != null;
        final label = _saveError != null
            ? strings.saveError(localizeXliffError(strings, _saveError!))
            : _saving
            ? strings.saving
            : pending
            ? strings.draftPending
            : strings.draftSaved;
        final color = _saveError != null
            ? theme.colorScheme.error
            : pending || _saving
            ? theme.colorScheme.onSurfaceVariant
            : theme.colorScheme.primary;
        final icon = _saveError != null
            ? Icons.error_outline
            : pending
            ? Icons.schedule_outlined
            : Icons.check_circle_outline;
        return Tooltip(
          message: label,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 180),
                child: _saving && _saveError == null
                    ? SizedBox(
                        key: const ValueKey('saving'),
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: color,
                        ),
                      )
                    : Icon(icon, key: ValueKey(icon), size: 17, color: color),
              ),
              if (!compact) ...[
                const SizedBox(width: 5),
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(color: color),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _suggestionPanel(
    ThemeData theme, {
    VoidCallback? onApplied,
    StateSetter? refreshDialog,
  }) {
    final strings = AppLocalizations.of(context)!;
    final future = _suggestions;
    if (future == null) return const SizedBox.shrink();
    return FutureBuilder<
      (List<GlossaryEntry>, List<TranslationMemoryMatch>, Map<String, String>)
    >(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text(
            strings.suggestionsLoadError('${snapshot.error}'),
            style: TextStyle(color: theme.colorScheme.error),
          );
        }
        if (!snapshot.hasData) {
          return Text(
            strings.loadingSuggestions,
            style: theme.textTheme.bodySmall,
          );
        }
        final (terms, matches, glossaryNames) = snapshot.data!;
        if (terms.isEmpty && matches.isEmpty) {
          return refreshDialog == null
              ? const SizedBox.shrink()
              : Text(strings.noResults);
        }
        final visibleTerms = _showAllSuggestions ? terms : terms.take(3);
        final visibleMatches = _showAllSuggestions ? matches : matches.take(3);
        final hasMore = terms.length > 3 || matches.length > 3;
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (terms.isNotEmpty) ...[
                    Text(
                      strings.glossaryHeading,
                      style: theme.textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    for (final term in visibleTerms)
                      ListTile(
                        dense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 4,
                        ),
                        leading: const Icon(Icons.menu_book_outlined, size: 20),
                        title: Text(term.preferredTarget),
                        subtitle: Text(
                          '${term.sourceTerm} · '
                          '${glossaryNames[term.glossaryId] ?? strings.glossaryHeading}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.add_circle_outline),
                        onTap: () {
                          _applySuggestion(term.preferredTarget);
                          onApplied?.call();
                        },
                      ),
                  ],
                  if (matches.isNotEmpty) ...[
                    if (terms.isNotEmpty) const SizedBox(height: 8),
                    Text(
                      strings.memoryHeading,
                      style: theme.textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    for (final match in visibleMatches)
                      ListTile(
                        dense: true,
                        isThreeLine: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 4,
                        ),
                        leading: CircleAvatar(
                          radius: 24,
                          child: Text(
                            '${(match.similarity * 100).round()}%',
                            style: theme.textTheme.labelSmall,
                          ),
                        ),
                        title: Text(
                          match.targetText,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          '${match.sourceText}\n${match.memoryName}',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.add_circle_outline),
                        onTap: () {
                          _applySuggestion(match.targetText);
                          onApplied?.call();
                        },
                      ),
                  ],
                  if (hasMore)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () {
                          setState(() {
                            _showAllSuggestions = !_showAllSuggestions;
                          });
                          refreshDialog?.call(() {});
                        },
                        icon: Icon(
                          _showAllSuggestions
                              ? Icons.expand_less
                              : Icons.expand_more,
                        ),
                        label: Text(
                          _showAllSuggestions
                              ? strings.showFewerSuggestions
                              : strings.showMoreSuggestions,
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      strings.insertSuggestionHint,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// Si una escritura falla, la cola permite reintentar sin perder el texto.
  Future<bool> _flush() async {
    _debounce?.cancel();
    _debounce = null;
    final current = _controller.text;
    if (current != _lastQueued) {
      _lastQueued = current;
      if (mounted && !_disposing) {
        setState(() {
          _saving = true;
          _saveError = null;
        });
      }
      final next = _saveQueue.then(
        (_) => _repo.updateDraft(widget.segment.id, current),
      );
      _saveQueue = next.catchError((Object _) {});
      try {
        await next;
      } catch (error) {
        _lastQueued = widget.segment.draftText;
        if (mounted && !_disposing) setState(() => _saveError = error);
        return false;
      } finally {
        if (mounted && !_disposing) setState(() => _saving = false);
      }
    } else {
      await _saveQueue;
    }
    return _saveError == null;
  }

  Future<void> _confirm() async {
    if (_actionBusy) return;
    setState(() => _actionBusy = true);
    try {
      if (!await _flush()) return;
      await _repo.confirm(widget.segment.id);
    } catch (error) {
      if (mounted) {
        _message(localizeXliffError(AppLocalizations.of(context)!, error));
      }
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _review() async {
    if (_actionBusy) return;
    final input = await showDialog<ReviewInput>(
      context: context,
      builder: (_) => const ReviewSegmentDialog(),
    );
    if (input == null || !mounted) return;
    setState(() => _actionBusy = true);
    try {
      if (!await _flush()) return;
      await _repo.review(
        widget.segment.id,
        reviewer: input.reviewer,
        note: input.note,
      );
    } catch (error) {
      if (mounted) {
        _message(localizeXliffError(AppLocalizations.of(context)!, error));
      }
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _showHistory() async {
    final strings = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.confirmationHistoryTitle(widget.visibleNumber)),
        content: SizedBox(
          width: 460,
          child: FutureBuilder<List<TranslationVersion>>(
            future: _repo.history(widget.segment.id),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text('${snapshot.error}');
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final versions = snapshot.data!;
              if (versions.isEmpty) {
                return Text(strings.noConfirmedVersions);
              }
              return ListView.separated(
                shrinkWrap: true,
                itemCount: versions.length,
                separatorBuilder: (_, _) => const Divider(),
                itemBuilder: (_, index) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    strings.versionNumber(versions[index].versionNumber),
                  ),
                  subtitle: Text(versions[index].targetText),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(strings.close),
          ),
        ],
      ),
    );
  }

  Future<void> _split() async {
    final strings = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: widget.segment.sourceText);
    try {
      final parts = await showDialog<List<String>>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setDialogState) {
            final values = controller.text
                .split(RegExp(r'\r?\n'))
                .where((line) => line.trim().isNotEmpty)
                .toList();
            return AlertDialog(
              title: Text(strings.splitSegmentTitle(widget.visibleNumber)),
              content: SizedBox(
                width: 540,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(strings.splitSegmentHint),
                    const SizedBox(height: 12),
                    TextField(
                      controller: controller,
                      minLines: 4,
                      maxLines: 8,
                      onChanged: (_) => setDialogState(() {}),
                      decoration: InputDecoration(
                        labelText: strings.sourceTextParts,
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(strings.partsCount(values.length)),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(strings.cancel),
                ),
                FilledButton(
                  onPressed: values.length < 2
                      ? null
                      : () => Navigator.pop(dialogContext, values),
                  child: Text(strings.previewAndSplit),
                ),
              ],
            );
          },
        ),
      );
      if (parts == null || !mounted) return;
      final accepted = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(strings.confirmSplit),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var index = 0; index < parts.length; index++)
                ListTile(
                  dense: true,
                  leading: Text('${index + 1}'),
                  title: Text(parts[index]),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(strings.back),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(strings.split),
            ),
          ],
        ),
      );
      if (accepted != true || !mounted) return;
      await _repo.splitSegment(widget.segment.id, parts);
    } catch (error) {
      if (mounted) {
        _message(localizeXliffError(AppLocalizations.of(context)!, error));
      }
    } finally {
      controller.dispose();
    }
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _openTranslationEditor(
    SpellCheckConfiguration? spellCheck,
  ) async {
    if (_editingDialog || !widget.segment.isActive) return;
    widget.onFocused();
    widget.onModalEditingChanged?.call(true);
    setState(() => _editingDialog = true);
    updateKeepAlive();
    final strings = AppLocalizations.of(context)!;
    var closing = false;
    var allowPop = false;
    var showSuggestions = false;
    String? error;
    try {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> close() async {
              if (closing) return;
              setDialogState(() => closing = true);
              final saved = await _flush();
              if (!dialogContext.mounted) return;
              if (!saved) {
                setDialogState(() {
                  closing = false;
                  error = strings.saveError(
                    localizeXliffError(strings, _saveError!),
                  );
                });
                return;
              }
              setDialogState(() => allowPop = true);
              await WidgetsBinding.instance.endOfFrame;
              if (dialogContext.mounted) Navigator.of(dialogContext).pop();
            }

            return PopScope(
              canPop: allowPop,
              onPopInvokedWithResult: (didPop, _) {
                if (!didPop) unawaited(close());
              },
              child: Dialog.fullscreen(
                child: Scaffold(
                  appBar: AppBar(
                    title: Text(
                      '${strings.translation} · #${widget.visibleNumber}',
                    ),
                    leading: IconButton(
                      tooltip: strings.close,
                      onPressed: closing ? null : close,
                      icon: const Icon(Icons.close),
                    ),
                    actions: [
                      if (widget.taggedXliff && _sourceTags.isNotEmpty)
                        PopupMenuButton<String>(
                          tooltip: strings.insertTag,
                          onSelected: _insertTag,
                          itemBuilder: (_) => [
                            for (final tag in _sourceTags)
                              PopupMenuItem(value: tag, child: Text(tag)),
                          ],
                          icon: const Icon(Icons.code),
                        ),
                      if (!widget.taggedXliff)
                        IconButton(
                          tooltip:
                              '${strings.glossaryHeading} / ${strings.memoryHeading}',
                          onPressed: () => setDialogState(
                            () => showSuggestions = !showSuggestions,
                          ),
                          icon: Icon(
                            showSuggestions
                                ? Icons.edit_outlined
                                : Icons.lightbulb_outline,
                          ),
                        ),
                    ],
                  ),
                  body: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: LayoutBuilder(
                        builder: (context, constraints) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.segment.sourceText,
                              maxLines: constraints.maxHeight < 180 ? 1 : 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: showSuggestions
                                  ? SingleChildScrollView(
                                      child: _suggestionPanel(
                                        Theme.of(context),
                                        refreshDialog: setDialogState,
                                        onApplied: () => setDialogState(
                                          () => showSuggestions = false,
                                        ),
                                      ),
                                    )
                                  : TextField(
                                      key: const ValueKey(
                                        'modal-translation-field',
                                      ),
                                      controller: _controller,
                                      focusNode: _focus,
                                      autofocus: true,
                                      expands: true,
                                      maxLines: null,
                                      inputFormatters: widget.taggedXliff
                                          ? [TagInputFormatter()]
                                          : null,
                                      spellCheckConfiguration: spellCheck,
                                      decoration: InputDecoration(
                                        labelText: strings.translation,
                                        alignLabelWithHint: true,
                                        hintText: strings.writeTranslation,
                                      ),
                                    ),
                            ),
                            if (error != null)
                              Text(
                                error!,
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _editingDialog = false);
        updateKeepAlive();
        widget.onModalEditingChanged?.call(false);
      }
    }
  }

  Widget _compactCard(
    ThemeData theme,
    SegmentStatus status,
    SpellCheckConfiguration? spellCheck,
  ) {
    final strings = AppLocalizations.of(context)!;
    return Opacity(
      opacity: widget.segment.isActive ? 1 : 0.58,
      child: Card(
        margin: const EdgeInsets.only(bottom: 6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: constraints.maxWidth < 480
                        ? 480
                        : constraints.maxWidth,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 40,
                          child: Checkbox(
                            value: widget.isSelected,
                            onChanged: (value) =>
                                widget.onSelected(value ?? false),
                            semanticLabel: strings.selectSegment(
                              widget.visibleNumber,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 34,
                          child: Text(
                            '#${widget.visibleNumber}',
                            style: theme.textTheme.labelMedium,
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: widget.onFocused,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                widget.segment.sourceText,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 4,
                          child: TextField(
                            controller: _controller,
                            focusNode: widget.editInDialog || _editingDialog
                                ? null
                                : _focus,
                            autofocus: widget.autofocus && !widget.editInDialog,
                            inputFormatters: widget.taggedXliff
                                ? [TagInputFormatter()]
                                : null,
                            spellCheckConfiguration: spellCheck,
                            readOnly:
                                !widget.segment.isActive ||
                                widget.editInDialog ||
                                _editingDialog,
                            onTap: widget.editInDialog
                                ? () => _openTranslationEditor(spellCheck)
                                : null,
                            minLines: 1,
                            maxLines: 2,
                            decoration: InputDecoration(
                              labelText: strings.translation,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Tooltip(
                          message: status == SegmentStatus.reviewed
                              ? strings.statusReviewed
                              : strings.confirmTranslation,
                          child: IconButton(
                            visualDensity: VisualDensity.compact,
                            onPressed:
                                _actionBusy ||
                                    !widget.segment.isActive ||
                                    status == SegmentStatus.reviewed
                                ? null
                                : _confirm,
                            icon: Icon(
                              status == SegmentStatus.reviewed
                                  ? Icons.verified
                                  : Icons.check_circle_outline,
                            ),
                          ),
                        ),
                        _segmentActionsMenu(),
                        _saveStateIndicator(theme, compact: true),
                      ],
                    ),
                  ),
                ),
              ),
              if (widget.taggedXliff) _tagTools(),
              if (_spellCheckError != null)
                Text(
                  AppLocalizations.of(context)!.spellCheckError(
                    localizeSpellCheckError(
                      AppLocalizations.of(context)!,
                      _spellCheckError!,
                    ),
                  ),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              if (widget.showSuggestions && widget.segment.isActive) ...[
                _suggestionPanel(theme),
                const SizedBox(height: 8),
                SegmentEditorialBadges(
                  projectId: widget.projectId,
                  segmentId: widget.segment.id,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _disposing = true;
    widget.onSaveHandlerChanged?.call(widget.segment.id, null);
    // No llamar setState durante dispose. Encolar una ultima escritura pendiente.
    final current = _controller.text;
    if (current != _lastQueued) {
      unawaited(
        _saveQueue.then((_) => _repo.updateDraft(widget.segment.id, current)),
      );
    }
    _debounce?.cancel();
    _controller.removeListener(_onChanged);
    _focus.removeListener(_onFocus);
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    final status = SegmentStatus.parse(widget.segment.status);
    final language = ref
        .watch(projectProvider(widget.projectId))
        .value
        ?.targetLanguage;
    final spellCheck = _spellCheckFor(language);
    if (widget.compact) {
      return LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth < 480
            ? _fullCard(theme, status, spellCheck)
            : _compactCard(theme, status, spellCheck),
      );
    }
    return _fullCard(theme, status, spellCheck);
  }

  Widget _fullCard(
    ThemeData theme,
    SegmentStatus status,
    SpellCheckConfiguration? spellCheck,
  ) {
    final strings = AppLocalizations.of(context)!;
    return Opacity(
      opacity: widget.segment.isActive ? 1 : 0.58,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Checkbox(
                    value: widget.isSelected,
                    onChanged: (value) => widget.onSelected(value ?? false),
                    semanticLabel: strings.selectSegment(widget.visibleNumber),
                  ),
                  Text(
                    '#${widget.visibleNumber}',
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(width: 10),
                  StatusBadge(status: widget.segment.status),
                  const SizedBox(width: 12),
                  if (widget.editInDialog && widget.segment.isActive)
                    IconButton(
                      key: ValueKey('edit-segment-${widget.segment.id}'),
                      tooltip: strings.translation,
                      onPressed: () => _openTranslationEditor(spellCheck),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                  _segmentActionsMenu(),
                ],
              ),
              const SizedBox(height: 8),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 630;
                  final original = Container(
                    alignment: Alignment.topLeft,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: widget.onFocused,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.originalHeading,
                            style: theme.textTheme.labelSmall,
                          ),
                          const SizedBox(height: 8),
                          SelectableText(widget.segment.sourceText),
                        ],
                      ),
                    ),
                  );
                  final target = TextField(
                    controller: _controller,
                    focusNode: widget.editInDialog || _editingDialog
                        ? null
                        : _focus,
                    autofocus: widget.autofocus && !widget.editInDialog,
                    inputFormatters: widget.taggedXliff
                        ? [TagInputFormatter()]
                        : null,
                    spellCheckConfiguration: spellCheck,
                    readOnly:
                        !widget.segment.isActive ||
                        widget.editInDialog ||
                        _editingDialog,
                    onTap: widget.editInDialog
                        ? () => _openTranslationEditor(spellCheck)
                        : null,
                    minLines: 2,
                    maxLines: null,
                    decoration: InputDecoration(
                      labelText: strings.translation,
                      alignLabelWithHint: true,
                      hintText: strings.writeTranslation,
                    ),
                  );
                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: original),
                        const SizedBox(width: 14),
                        Expanded(child: target),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      SizedBox(width: double.infinity, child: original),
                      const SizedBox(height: 12),
                      target,
                    ],
                  );
                },
              ),
              if (widget.taggedXliff) _tagTools(),
              if (_spellCheckError != null)
                Text(
                  AppLocalizations.of(context)!.spellCheckError(
                    localizeSpellCheckError(
                      AppLocalizations.of(context)!,
                      _spellCheckError!,
                    ),
                  ),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              if (widget.showSuggestions && widget.segment.isActive)
                _suggestionPanel(theme),
              if (widget.segment.isActive) ...[
                const SizedBox(height: 8),
                SegmentEditorialBadges(
                  projectId: widget.projectId,
                  segmentId: widget.segment.id,
                ),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _saveStateIndicator(theme),
                  const SizedBox(width: 8),
                  if (status == SegmentStatus.translated)
                    OutlinedButton.icon(
                      onPressed: _actionBusy || !widget.segment.isActive
                          ? null
                          : _review,
                      icon: const Icon(Icons.verified_outlined),
                      label: Text(strings.review),
                    ),
                  FilledButton.icon(
                    onPressed:
                        (_actionBusy ||
                            !widget.segment.isActive ||
                            status == SegmentStatus.reviewed)
                        ? null
                        : _confirm,
                    icon: const Icon(Icons.check),
                    label: Text(
                      status == SegmentStatus.reviewed
                          ? strings.statusReviewed
                          : strings.confirm,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
