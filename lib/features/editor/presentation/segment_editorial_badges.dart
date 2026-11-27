import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/kotoba_database.dart';
import '../../../core/providers/providers.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../editorial/presentation/editorial_error_localization.dart';

enum _EditorialPanel { proposals, notes, characters }

class SegmentEditorialBadges extends ConsumerStatefulWidget {
  const SegmentEditorialBadges({
    super.key,
    required this.projectId,
    required this.segmentId,
  });

  final String projectId;
  final String segmentId;

  @override
  ConsumerState<SegmentEditorialBadges> createState() =>
      _SegmentEditorialBadgesState();
}

class _SegmentEditorialBadgesState
    extends ConsumerState<SegmentEditorialBadges> {
  _EditorialPanel? _openPanel;

  void _toggle(_EditorialPanel panel) {
    setState(() => _openPanel = _openPanel == panel ? null : panel);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final repository = ref.watch(editorialRepositoryProvider);
    final theme = Theme.of(context);
    return StreamBuilder<Map<String, bool>>(
      stream: repository.watchModuleSettings(widget.projectId),
      builder: (context, settingsSnapshot) {
        if (settingsSnapshot.hasError) {
          return Text(
            strings.modulesLoadError('${settingsSnapshot.error}'),
            style: TextStyle(color: theme.colorScheme.error),
          );
        }
        final settings = settingsSnapshot.data;
        if (settings == null) {
          return const SizedBox(
            height: 36,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }
        final enabled = {
          _EditorialPanel.proposals: settings['proposals'] ?? true,
          _EditorialPanel.notes: settings['notes'] ?? true,
          _EditorialPanel.characters: settings['narrative'] ?? true,
        };
        final selectedEnabled =
            _openPanel == null || enabled[_openPanel!] == true;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                StreamBuilder(
                  stream: repository.watchProposals(widget.segmentId),
                  builder: (context, snapshot) => _badge(
                    theme,
                    _EditorialPanel.proposals,
                    Icons.forum_outlined,
                    strings.proposals,
                    snapshot.data?.length,
                    enabled: enabled[_EditorialPanel.proposals]!,
                  ),
                ),
                StreamBuilder(
                  stream: repository.watchNotes(
                    widget.projectId,
                    'segment',
                    widget.segmentId,
                  ),
                  builder: (context, snapshot) => _badge(
                    theme,
                    _EditorialPanel.notes,
                    Icons.sticky_note_2_outlined,
                    strings.notes,
                    snapshot.data?.length,
                    enabled: enabled[_EditorialPanel.notes]!,
                  ),
                ),
                StreamBuilder(
                  stream: repository.watchSegmentCharacters(widget.segmentId),
                  builder: (context, snapshot) => _badge(
                    theme,
                    _EditorialPanel.characters,
                    Icons.people_alt_outlined,
                    strings.characters,
                    snapshot.data?.length,
                    enabled: enabled[_EditorialPanel.characters]!,
                  ),
                ),
              ],
            ),
            if (_openPanel != null && !selectedEnabled) ...[
              const SizedBox(height: 8),
              Text(strings.modulePausedHint),
            ] else if (_openPanel != null) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxHeight: 240),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: theme.colorScheme.outlineVariant),
                ),
                child: switch (_openPanel!) {
                  _EditorialPanel.proposals => _InlineProposalsPanel(
                    key: ValueKey('proposals-${widget.segmentId}'),
                    segmentId: widget.segmentId,
                  ),
                  _EditorialPanel.notes => _InlineNotesPanel(
                    key: ValueKey('notes-${widget.segmentId}'),
                    projectId: widget.projectId,
                    segmentId: widget.segmentId,
                  ),
                  _EditorialPanel.characters => _InlineCharactersPanel(
                    key: ValueKey('characters-${widget.segmentId}'),
                    projectId: widget.projectId,
                    segmentId: widget.segmentId,
                  ),
                },
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _badge(
    ThemeData theme,
    _EditorialPanel panel,
    IconData icon,
    String label,
    int? count, {
    required bool enabled,
  }) {
    final selected = _openPanel == panel;
    return FilterChip(
      avatar: Icon(icon, size: 18),
      label: Text(
        enabled
            ? count == null
                  ? label
                  : '$label · $count'
            : '$label · ${AppLocalizations.of(context)!.paused}',
      ),
      selected: selected,
      onSelected: enabled ? (_) => _toggle(panel) : null,
      tooltip: enabled
          ? null
          : AppLocalizations.of(context)!.activateModuleHint,
      side: BorderSide(
        color: selected
            ? theme.colorScheme.primary
            : theme.colorScheme.outlineVariant,
      ),
    );
  }
}

class _InlineProposalsPanel extends ConsumerStatefulWidget {
  const _InlineProposalsPanel({super.key, required this.segmentId});

  final String segmentId;

  @override
  ConsumerState<_InlineProposalsPanel> createState() =>
      _InlineProposalsPanelState();
}

class _InlineProposalsPanelState extends ConsumerState<_InlineProposalsPanel> {
  final _textController = TextEditingController();
  final _authorController = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _textController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  Future<void> _addProposal() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(editorialRepositoryProvider)
          .addProposal(
            segmentId: widget.segmentId,
            text: _textController.text,
            author: _authorController.text,
          );
      _textController.clear();
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeEditorialError(
            AppLocalizations.of(context)!,
            error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _updateProposal(Future<void> Function() update) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await update();
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeEditorialError(
            AppLocalizations.of(context)!,
            error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final repository = ref.watch(editorialRepositoryProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _textController,
                minLines: 1,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: strings.newProposal,
                  isDense: true,
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 120,
              child: TextField(
                controller: _authorController,
                decoration: InputDecoration(
                  labelText: strings.optionalAuthor,
                  isDense: true,
                ),
              ),
            ),
            IconButton(
              tooltip: strings.saveProposal,
              onPressed: _busy ? null : _addProposal,
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
        if (_error != null)
          Text(
            _error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        const SizedBox(height: 6),
        Expanded(
          child: StreamBuilder(
            stream: repository.watchProposals(widget.segmentId),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text(strings.proposalsLoadError('${snapshot.error}'));
              }
              final proposals = snapshot.data;
              if (proposals == null) {
                return const Center(child: CircularProgressIndicator());
              }
              if (proposals.isEmpty) {
                return Center(child: Text(strings.noInlineProposals));
              }
              return ListView(
                children: [
                  for (final proposal in proposals)
                    Material(
                      color: Colors.transparent,
                      child: ListTile(
                        dense: true,
                        title: Text(proposal.proposalText),
                        subtitle: Text(
                          [
                            if (proposal.author?.isNotEmpty ?? false)
                              proposal.author!,
                            switch (proposal.state) {
                              'proposed' => strings.statusPending,
                              'accepted' => strings.proposalUsed,
                              'dismissed' => strings.proposalDismissed,
                              _ => proposal.state,
                            },
                          ].join(' · '),
                        ),
                        trailing: proposal.state == 'proposed'
                            ? Wrap(
                                children: [
                                  IconButton(
                                    tooltip: strings.applyProposal,
                                    onPressed: _busy
                                        ? null
                                        : () => _updateProposal(
                                            () => repository.acceptProposal(
                                              proposal.id,
                                            ),
                                          ),
                                    icon: const Icon(Icons.check),
                                  ),
                                  IconButton(
                                    tooltip: strings.discardProposal,
                                    onPressed: _busy
                                        ? null
                                        : () => _updateProposal(
                                            () => repository.dismissProposal(
                                              proposal.id,
                                            ),
                                          ),
                                    icon: const Icon(Icons.close),
                                  ),
                                ],
                              )
                            : null,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _InlineNotesPanel extends ConsumerStatefulWidget {
  const _InlineNotesPanel({
    super.key,
    required this.projectId,
    required this.segmentId,
  });

  final String projectId;
  final String segmentId;

  @override
  ConsumerState<_InlineNotesPanel> createState() => _InlineNotesPanelState();
}

class _InlineNotesPanelState extends ConsumerState<_InlineNotesPanel> {
  final _controller = TextEditingController();
  String? _editingId;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(editorialRepositoryProvider)
          .saveNote(
            id: _editingId,
            projectId: widget.projectId,
            targetType: 'segment',
            targetId: widget.segmentId,
            body: _controller.text,
          );
      _controller.clear();
      _editingId = null;
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeEditorialError(
            AppLocalizations.of(context)!,
            error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final repository = ref.watch(editorialRepositoryProvider);
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                minLines: 1,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: _editingId == null
                      ? strings.newNote
                      : strings.editNote,
                  isDense: true,
                ),
              ),
            ),
            IconButton(
              tooltip: strings.saveNote,
              onPressed: _busy ? null : _saveNote,
              icon: const Icon(Icons.save_outlined),
            ),
            if (_editingId != null)
              IconButton(
                tooltip: strings.cancelEditing,
                onPressed: () => setState(() {
                  _editingId = null;
                  _controller.clear();
                }),
                icon: const Icon(Icons.undo),
              ),
          ],
        ),
        if (_error != null)
          Text(
            _error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        Expanded(
          child: StreamBuilder(
            stream: repository.watchNotes(
              widget.projectId,
              'segment',
              widget.segmentId,
            ),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text(strings.notesLoadError('${snapshot.error}'));
              }
              final notes = snapshot.data;
              if (notes == null) {
                return const Center(child: CircularProgressIndicator());
              }
              if (notes.isEmpty) {
                return Center(child: Text(strings.noInlineNotes));
              }
              return ListView(
                children: [
                  for (final note in notes)
                    Material(
                      color: Colors.transparent,
                      child: ListTile(
                        dense: true,
                        title: Text(note.body),
                        onTap: () => setState(() {
                          _editingId = note.id;
                          _controller.text = note.body;
                        }),
                        trailing: IconButton(
                          tooltip: strings.deleteNote,
                          onPressed: _busy
                              ? null
                              : () async {
                                  try {
                                    await repository.deleteNote(
                                      widget.projectId,
                                      note.id,
                                    );
                                  } catch (error) {
                                    if (mounted) {
                                      setState(
                                        () => _error = localizeEditorialError(
                                          AppLocalizations.of(context)!,
                                          error,
                                        ),
                                      );
                                    }
                                  }
                                },
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _InlineCharactersPanel extends ConsumerStatefulWidget {
  const _InlineCharactersPanel({
    super.key,
    required this.projectId,
    required this.segmentId,
  });

  final String projectId;
  final String segmentId;

  @override
  ConsumerState<_InlineCharactersPanel> createState() =>
      _InlineCharactersPanelState();
}

class _InlineCharactersPanelState
    extends ConsumerState<_InlineCharactersPanel> {
  late Future<List<Character>> _characters;
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _characters = ref
        .read(editorialRepositoryProvider)
        .charactersForProject(widget.projectId);
  }

  Future<void> _setCharacters(List<String> ids) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(editorialRepositoryProvider)
          .setSegmentCharacters(widget.segmentId, ids);
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeEditorialError(
            AppLocalizations.of(context)!,
            error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final repository = ref.watch(editorialRepositoryProvider);
    return FutureBuilder(
      future: _characters,
      builder: (context, characterSnapshot) {
        if (characterSnapshot.hasError) {
          return Text(
            strings.charactersLoadError('${characterSnapshot.error}'),
          );
        }
        final characters = characterSnapshot.data;
        if (characters == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return StreamBuilder(
          stream: repository.watchSegmentCharacters(widget.segmentId),
          builder: (context, linkedSnapshot) {
            if (linkedSnapshot.hasError) {
              return Text(strings.linksLoadError('${linkedSnapshot.error}'));
            }
            final linked = linkedSnapshot.data ?? const [];
            final selectedIds = linked.map((character) => character.id).toSet();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (characters.isEmpty)
                  Text(strings.noCharactersHint)
                else
                  Expanded(
                    child: SingleChildScrollView(
                      child: Wrap(
                        spacing: 8,
                        children: [
                          for (final character in characters)
                            FilterChip(
                              label: Text(character.name),
                              selected: selectedIds.contains(character.id),
                              onSelected: _busy
                                  ? null
                                  : (selected) {
                                      final next = {...selectedIds};
                                      if (selected) {
                                        next.add(character.id);
                                      } else {
                                        next.remove(character.id);
                                      }
                                      _setCharacters(next.toList());
                                    },
                            ),
                        ],
                      ),
                    ),
                  ),
                if (_error != null)
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
