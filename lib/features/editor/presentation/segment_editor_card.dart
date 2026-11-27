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
    required this.isSelected,
    required this.onSelected,
    required this.onActiveChanged,
    required this.onDelete,
    this.compact = false,
    this.taggedXliff = false,
  });

  final Segment segment;
  final String projectId;
  final int visibleNumber;
  final bool showSuggestions;
  final VoidCallback onFocused;
  final ValueChanged<String> onDraftChanged;
  final bool isSelected;
  final ValueChanged<bool> onSelected;
  final Future<void> Function(Segment segment, bool isActive) onActiveChanged;
  final Future<void> Function(Segment segment) onDelete;
  final bool compact;
  final bool taggedXliff;

  @override
  ConsumerState<SegmentEditorCard> createState() => _SegmentEditorCardState();
}

class _SegmentEditorCardState extends ConsumerState<SegmentEditorCard> {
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
  Future<(List<GlossaryEntry>, List<TranslationMemoryMatch>)>? _suggestions;
  Locale? _spellCheckLocale;
  TargetPlatform? _spellCheckPlatform;
  bool? _spellCheckMasksTags;
  int _spellCheckGeneration = 0;
  SpellCheckConfiguration? _spellCheckConfiguration;
  Object? _spellCheckError;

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
    if (widget.showSuggestions && widget.segment.isActive) _loadSuggestions();
  }

  @override
  void didUpdateWidget(covariant SegmentEditorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showSuggestions != oldWidget.showSuggestions ||
        widget.segment.sourceText != oldWidget.segment.sourceText ||
        widget.segment.isActive != oldWidget.segment.isActive) {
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
          memory.search(
            projectId: widget.projectId,
            sourceText: widget.segment.sourceText,
          ),
        ]).then(
          (values) => (
            values[0] as List<GlossaryEntry>,
            values[1] as List<TranslationMemoryMatch>,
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

  Widget _tagTools() {
    final strings = AppLocalizations.of(context)!;
    final markers = RegExp(r'\[\[KOTOBA:\d+(?::end)?\]\]')
        .allMatches(widget.segment.sourceText)
        .map((match) => match.group(0)!)
        .toList();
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
                ? () {
                    final selection = _controller.selection;
                    if (selection.isValid) {
                      final formatter = TagInputFormatter();
                      final next = _controller.value.replaced(
                        selection,
                        marker,
                      );
                      if (formatter.formatEditUpdate(_controller.value, next) !=
                          next) {
                        _message(strings.selectWholeTag);
                        return;
                      }
                    }
                    _applySuggestion(marker);
                  }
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

  Widget _suggestionPanel(ThemeData theme) {
    final strings = AppLocalizations.of(context)!;
    final future = _suggestions;
    if (future == null) return const SizedBox.shrink();
    return FutureBuilder<(List<GlossaryEntry>, List<TranslationMemoryMatch>)>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Text(
              strings.suggestionsLoadError('${snapshot.error}'),
              style: TextStyle(color: theme.colorScheme.error),
            ),
          );
        }
        if (!snapshot.hasData) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Text(
              strings.loadingSuggestions,
              style: theme.textTheme.bodySmall,
            ),
          );
        }
        final (terms, matches) = snapshot.data!;
        if (terms.isEmpty && matches.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (terms.isNotEmpty) ...[
                Text(
                  strings.glossaryHeading,
                  style: theme.textTheme.labelSmall,
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final term in terms.take(12))
                      ActionChip(
                        avatar: const Icon(Icons.menu_book_outlined, size: 16),
                        label: Text(
                          '${term.sourceTerm} → ${term.preferredTarget}',
                        ),
                        onPressed: () => _applySuggestion(term.preferredTarget),
                      ),
                  ],
                ),
              ],
              if (matches.isNotEmpty) ...[
                Text(strings.memoryHeading, style: theme.textTheme.labelSmall),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final match in matches)
                      ActionChip(
                        avatar: const Icon(
                          Icons.auto_stories_outlined,
                          size: 16,
                        ),
                        label: Text(
                          '${(match.similarity * 100).round()}% · ${match.targetText}',
                        ),
                        tooltip: '${match.memoryName}: ${match.sourceText}',
                        onPressed: () => _applySuggestion(match.targetText),
                      ),
                  ],
                ),
              ],
              Text(
                strings.insertSuggestionHint,
                style: theme.textTheme.bodySmall,
              ),
            ],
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
                            focusNode: _focus,
                            inputFormatters: widget.taggedXliff
                                ? [TagInputFormatter()]
                                : null,
                            spellCheckConfiguration: spellCheck,
                            readOnly: !widget.segment.isActive,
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
                        IconButton(
                          tooltip: strings.confirmationHistory,
                          visualDensity: VisualDensity.compact,
                          onPressed: _showHistory,
                          icon: const Icon(Icons.history),
                        ),
                        IconButton(
                          tooltip: widget.segment.isActive
                              ? strings.ignoreSegment
                              : strings.restoreSegment,
                          visualDensity: VisualDensity.compact,
                          onPressed: widget.taggedXliff ? null : _toggleActive,
                          icon: Icon(
                            widget.segment.isActive
                                ? Icons.visibility_off_outlined
                                : Icons.restore,
                          ),
                        ),
                        IconButton(
                          tooltip: strings.deletePermanently,
                          visualDensity: VisualDensity.compact,
                          onPressed: _actionBusy || widget.taggedXliff
                              ? null
                              : _deletePermanently,
                          icon: const Icon(Icons.delete_outline),
                        ),
                        if (_saveError != null)
                          Tooltip(
                            message: strings.saveError(
                              localizeXliffError(strings, _saveError!),
                            ),
                            child: Icon(
                              Icons.error_outline,
                              color: theme.colorScheme.error,
                            ),
                          )
                        else if (_saving)
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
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
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final status = SegmentStatus.parse(widget.segment.status);
    final language = ref
        .watch(projectProvider(widget.projectId))
        .value
        ?.targetLanguage;
    final spellCheck = _spellCheckFor(language);
    if (widget.compact) return _compactCard(theme, status, spellCheck);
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
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: strings.splitSegment,
                    onPressed:
                        _actionBusy ||
                            !widget.segment.isActive ||
                            widget.taggedXliff
                        ? null
                        : _split,
                    icon: const Icon(Icons.call_split),
                  ),
                  IconButton(
                    tooltip: widget.segment.isActive
                        ? strings.ignoreSegment
                        : strings.restoreSegment,
                    onPressed: widget.taggedXliff ? null : _toggleActive,
                    icon: Icon(
                      widget.segment.isActive
                          ? Icons.visibility_off_outlined
                          : Icons.restore,
                    ),
                  ),
                  IconButton(
                    tooltip: strings.deletePermanently,
                    onPressed: _actionBusy || widget.taggedXliff
                        ? null
                        : _deletePermanently,
                    icon: const Icon(Icons.delete_outline),
                  ),
                  IconButton(
                    tooltip: strings.confirmationHistory,
                    onPressed: _showHistory,
                    icon: const Icon(Icons.history),
                  ),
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
                    focusNode: _focus,
                    inputFormatters: widget.taggedXliff
                        ? [TagInputFormatter()]
                        : null,
                    spellCheckConfiguration: spellCheck,
                    readOnly: !widget.segment.isActive,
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
                  if (_saving)
                    Text(strings.saving, style: const TextStyle(fontSize: 12)),
                  if (_saveError != null)
                    Text(
                      strings.saveError(
                        localizeXliffError(strings, _saveError!),
                      ),
                      style: TextStyle(
                        color: theme.colorScheme.error,
                        fontSize: 12,
                      ),
                    ),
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
