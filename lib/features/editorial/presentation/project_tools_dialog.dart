import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/kotoba_database.dart';
import '../../../core/providers/providers.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'editorial_error_localization.dart';
import '../data/editorial_repository.dart';

class ProjectToolsDialog extends ConsumerStatefulWidget {
  const ProjectToolsDialog({
    super.key,
    required this.projectId,
    required this.sourceLanguage,
    required this.targetLanguage,
  });

  final String projectId;
  final String sourceLanguage;
  final String targetLanguage;

  @override
  ConsumerState<ProjectToolsDialog> createState() => _ProjectToolsDialogState();
}

class _ProjectToolsDialogState extends ConsumerState<ProjectToolsDialog> {
  late Future<Map<String, bool>> _settings;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _settings = ref
        .read(editorialRepositoryProvider)
        .moduleSettings(widget.projectId);
  }

  Future<void> _toggle(String module, bool enabled) async {
    try {
      await ref
          .read(editorialRepositoryProvider)
          .setModuleEnabled(widget.projectId, module, enabled);
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizeEditorialError(AppLocalizations.of(context)!, error),
            ),
          ),
        );
      }
    }
  }

  Future<void> _showNarrative() => showDialog<void>(
    context: context,
    builder: (_) => NarrativeManagerDialog(
      projectId: widget.projectId,
      sourceLanguage: widget.sourceLanguage,
      targetLanguage: widget.targetLanguage,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.projectTools),
      content: SizedBox(
        width: 580,
        child: FutureBuilder<Map<String, bool>>(
          future: _settings,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text(strings.modulesLoadError('${snapshot.error}'));
            }
            if (!snapshot.hasData) {
              return const SizedBox(
                height: 240,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final settings = snapshot.data!;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(strings.modulePauseHint),
                const SizedBox(height: 8),
                for (final entry in kotobaModules.entries)
                  SwitchListTile(
                    title: Text(switch (entry.key) {
                      'glossary' => strings.glossaries,
                      'memory' => strings.translationMemories,
                      'visual' => strings.visualContext,
                      'narrative' => strings.collectionsAndCharacters,
                      'notes' => strings.contextualNotes,
                      'proposals' => strings.editorialProposals,
                      _ => entry.value,
                    }),
                    subtitle: Text(
                      settings[entry.key]!
                          ? strings.moduleEnabled
                          : strings.modulePaused,
                    ),
                    value: settings[entry.key]!,
                    onChanged: (value) => _toggle(entry.key, value),
                  ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.people_alt_outlined),
                  title: Text(strings.narrativeCollections),
                  subtitle: Text(strings.narrativeDescription),
                  trailing: const Icon(Icons.chevron_right),
                  enabled: settings['narrative']!,
                  onTap: _showNarrative,
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.done),
        ),
      ],
    );
  }
}

class NarrativeManagerDialog extends ConsumerStatefulWidget {
  const NarrativeManagerDialog({
    super.key,
    required this.projectId,
    required this.sourceLanguage,
    required this.targetLanguage,
  });

  final String projectId;
  final String sourceLanguage;
  final String targetLanguage;

  @override
  ConsumerState<NarrativeManagerDialog> createState() =>
      _NarrativeManagerDialogState();
}

class _NarrativeManagerDialogState
    extends ConsumerState<NarrativeManagerDialog> {
  late Future<List<ProjectNarrativeCollection>> _links;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _links = ref
        .read(editorialRepositoryProvider)
        .collectionsForProject(widget.projectId);
  }

  Future<void> _createCollection() async {
    var enteredName = '';
    final strings = AppLocalizations.of(context)!;
    try {
      final name = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(strings.newNarrativeCollection),
          content: TextField(
            onChanged: (value) => enteredName = value,
            autofocus: true,
            decoration: InputDecoration(labelText: strings.name),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, enteredName.trim()),
              child: Text(strings.create),
            ),
          ],
        ),
      );
      if (name == null || name.trim().isEmpty || !mounted) return;
      final id = await ref
          .read(editorialRepositoryProvider)
          .createCollection(
            name: name,
            sourceLanguage: widget.sourceLanguage,
            targetLanguage: widget.targetLanguage,
          );
      await ref
          .read(editorialRepositoryProvider)
          .linkCollection(widget.projectId, id, priority: 0);
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  Future<void> _link(
    NarrativeCollection collection,
    List<ProjectNarrativeCollection> links,
    bool enabled,
  ) async {
    final link = links
        .where((item) => item.collectionId == collection.id)
        .firstOrNull;
    try {
      if (enabled) {
        await ref
            .read(editorialRepositoryProvider)
            .linkCollection(
              widget.projectId,
              collection.id,
              priority: link?.priority ?? links.length,
            );
      } else {
        await ref
            .read(editorialRepositoryProvider)
            .unlinkCollection(widget.projectId, collection.id);
      }
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  Future<void> _deleteCollection(NarrativeCollection collection) async {
    final strings = AppLocalizations.of(context)!;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.deleteCollection),
        content: Text(strings.deleteCollectionWarning(collection.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.delete),
          ),
        ],
      ),
    );
    if (accepted != true || !mounted) return;
    try {
      await ref
          .read(editorialRepositoryProvider)
          .deleteCollection(collection.id);
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.narrativeCollections),
      content: SizedBox(
        width: 780,
        height: 600,
        child: StreamBuilder<List<NarrativeCollection>>(
          stream: ref.watch(editorialRepositoryProvider).watchCollections(),
          builder: (context, collectionSnapshot) {
            if (collectionSnapshot.hasError) {
              return Center(child: Text('${collectionSnapshot.error}'));
            }
            if (!collectionSnapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final collections = collectionSnapshot.data!;
            return FutureBuilder<List<ProjectNarrativeCollection>>(
              future: _links,
              builder: (context, linkSnapshot) {
                if (linkSnapshot.hasError) {
                  return Center(child: Text('${linkSnapshot.error}'));
                }
                if (!linkSnapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final links = linkSnapshot.data!;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Expanded(child: Text(strings.shareCanonHint)),
                          FilledButton.icon(
                            onPressed: _createCollection,
                            icon: const Icon(Icons.add),
                            label: Text(strings.newCollection),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: collections.isEmpty
                          ? Center(child: Text(strings.noCollections))
                          : ListView(
                              children: [
                                for (final collection in collections)
                                  _NarrativeCollectionTile(
                                    collection: collection,
                                    linked: links.any(
                                      (link) =>
                                          link.collectionId == collection.id,
                                    ),
                                    enabledLanguages:
                                        collection.sourceLanguage
                                                .toLowerCase() ==
                                            widget.sourceLanguage
                                                .toLowerCase() &&
                                        collection.targetLanguage
                                                .toLowerCase() ==
                                            widget.targetLanguage.toLowerCase(),
                                    onLinked: (value) =>
                                        _link(collection, links, value),
                                    onDelete: () =>
                                        _deleteCollection(collection),
                                  ),
                              ],
                            ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.close),
        ),
      ],
    );
  }
}

class _NarrativeCollectionTile extends ConsumerStatefulWidget {
  const _NarrativeCollectionTile({
    required this.collection,
    required this.linked,
    required this.enabledLanguages,
    required this.onLinked,
    required this.onDelete,
  });

  final NarrativeCollection collection;
  final bool linked;
  final bool enabledLanguages;
  final ValueChanged<bool> onLinked;
  final VoidCallback onDelete;

  @override
  ConsumerState<_NarrativeCollectionTile> createState() =>
      _NarrativeCollectionTileState();
}

class _NarrativeCollectionTileState
    extends ConsumerState<_NarrativeCollectionTile> {
  Future<List<Character>>? _characters;
  Future<List<CharacterRelation>>? _relations;

  void _load() {
    final repository = ref.read(editorialRepositoryProvider);
    _characters = repository.charactersForCollection(widget.collection.id);
    _relations = repository.relationsForCollection(widget.collection.id);
  }

  Future<void> _addCharacter() async {
    final fields = List.filled(3, '');
    final strings = AppLocalizations.of(context)!;
    try {
      final result = await showDialog<List<String>>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(strings.addCharacter),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                onChanged: (value) => fields[0] = value,
                decoration: InputDecoration(labelText: strings.name),
              ),
              TextField(
                onChanged: (value) => fields[1] = value,
                decoration: InputDecoration(
                  labelText: strings.aliasesCommaSeparated,
                ),
              ),
              TextField(
                onChanged: (value) => fields[2] = value,
                minLines: 2,
                maxLines: 4,
                decoration: InputDecoration(labelText: strings.description),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, fields),
              child: Text(strings.save),
            ),
          ],
        ),
      );
      if (result == null || !mounted) return;
      await ref
          .read(editorialRepositoryProvider)
          .addCharacter(
            collectionId: widget.collection.id,
            name: result[0],
            aliases: result[1].split(','),
            description: result[2],
          );
      if (mounted) setState(_load);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  Future<void> _addRelation(List<Character> characters) async {
    final strings = AppLocalizations.of(context)!;
    if (characters.length < 2) {
      _message(strings.twoCharactersRequired);
      return;
    }
    String from = characters.first.id;
    String to = characters[1].id;
    var type = '';
    var note = '';
    try {
      final result = await showDialog<List<String>>(
        context: context,
        builder: (context) => StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: Text(strings.newDirectedRelation),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: from,
                  decoration: InputDecoration(labelText: strings.from),
                  items: [
                    for (final character in characters)
                      DropdownMenuItem(
                        value: character.id,
                        child: Text(character.name),
                      ),
                  ],
                  onChanged: (value) =>
                      setDialogState(() => from = value ?? from),
                ),
                DropdownButtonFormField<String>(
                  initialValue: to,
                  decoration: InputDecoration(labelText: strings.to),
                  items: [
                    for (final character in characters)
                      DropdownMenuItem(
                        value: character.id,
                        child: Text(character.name),
                      ),
                  ],
                  onChanged: (value) => setDialogState(() => to = value ?? to),
                ),
                TextField(
                  onChanged: (value) => type = value,
                  decoration: InputDecoration(
                    labelText: strings.relationTypeHint,
                  ),
                ),
                TextField(
                  onChanged: (value) => note = value,
                  decoration: InputDecoration(labelText: strings.note),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(strings.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, [from, to, type, note]),
                child: Text(strings.save),
              ),
            ],
          ),
        ),
      );
      if (result == null || !mounted) return;
      await ref
          .read(editorialRepositoryProvider)
          .addRelation(
            collectionId: widget.collection.id,
            fromCharacterId: result[0],
            toCharacterId: result[1],
            relationType: result[2],
            note: result[3],
          );
      if (mounted) setState(_load);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  Future<void> _addAlias(Character character) async {
    var alias = '';
    final strings = AppLocalizations.of(context)!;
    try {
      final value = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(strings.addAliasFor(character.name)),
          content: TextField(
            onChanged: (value) => alias = value,
            autofocus: true,
            decoration: InputDecoration(labelText: strings.alias),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, alias),
              child: Text(strings.add),
            ),
          ],
        ),
      );
      if (value == null || !mounted) return;
      await ref.read(editorialRepositoryProvider).addAlias(character.id, value);
      if (mounted) setState(_load);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  Future<void> _deleteAlias(String aliasId) async {
    try {
      await ref.read(editorialRepositoryProvider).deleteAlias(aliasId);
      if (mounted) setState(_load);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  void _message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Card(
      child: ExpansionTile(
        leading: Checkbox(
          value: widget.linked,
          onChanged: widget.enabledLanguages
              ? (value) => widget.onLinked(value ?? false)
              : null,
        ),
        title: Text(widget.collection.name),
        subtitle: Text(
          '${widget.collection.sourceLanguage} → ${widget.collection.targetLanguage}'
          '${widget.enabledLanguages ? '' : ' · ${strings.differentLanguages}'}',
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          FutureBuilder<List<Character>>(
            future: _characters,
            builder: (context, snapshot) {
              if (snapshot.hasError) return Text('${snapshot.error}');
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final characters = snapshot.data!;
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(strings.charactersCount(characters.length)),
                      ),
                      TextButton.icon(
                        onPressed: _addCharacter,
                        icon: const Icon(Icons.person_add_alt_outlined),
                        label: Text(strings.character),
                      ),
                      TextButton.icon(
                        onPressed: () => _addRelation(characters),
                        icon: const Icon(Icons.hub_outlined),
                        label: Text(strings.relation),
                      ),
                    ],
                  ),
                  for (final character in characters)
                    ExpansionTile(
                      title: Text(character.name),
                      subtitle: character.description == null
                          ? null
                          : Text(
                              character.description!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                      children: [
                        FutureBuilder<List<CharacterAliase>>(
                          future: ref
                              .read(editorialRepositoryProvider)
                              .aliasesForCharacter(character.id),
                          builder: (context, aliasSnapshot) {
                            if (!aliasSnapshot.hasData) {
                              return const SizedBox.shrink();
                            }
                            return Wrap(
                              children: [
                                for (final alias in aliasSnapshot.data!)
                                  InputChip(
                                    label: Text(alias.alias),
                                    onDeleted: () => _deleteAlias(alias.id),
                                  ),
                                ActionChip(
                                  avatar: const Icon(Icons.add, size: 16),
                                  label: Text(strings.alias),
                                  onPressed: () => _addAlias(character),
                                ),
                              ],
                            );
                          },
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            try {
                              await ref
                                  .read(editorialRepositoryProvider)
                                  .deleteCharacter(character.id);
                              if (mounted) setState(_load);
                            } catch (error) {
                              if (mounted) {
                                _message(
                                  localizeEditorialError(
                                    strings,
                                    error,
                                  ),
                                );
                              }
                            }
                          },
                          icon: const Icon(Icons.delete_outline),
                          label: Text(strings.deleteCharacter),
                        ),
                      ],
                    ),
                ],
              );
            },
          ),
          FutureBuilder<List<CharacterRelation>>(
            future: _relations,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
                children: [
                  for (final relation in snapshot.data!)
                    ListTile(
                      leading: const Icon(Icons.arrow_forward),
                      title: FutureBuilder<List<Character>>(
                        future: _characters,
                        builder: (context, characterSnapshot) {
                          final names = {
                            for (final character
                                in characterSnapshot.data ?? <Character>[])
                              character.id: character.name,
                          };
                          return Text(
                            '${names[relation.fromCharacterId] ?? relation.fromCharacterId} '
                            '${relation.relationType} '
                            '${names[relation.toCharacterId] ?? relation.toCharacterId}',
                          );
                        },
                      ),
                      subtitle: relation.note == null
                          ? null
                          : Text(relation.note!),
                      trailing: IconButton(
                        tooltip: strings.deleteRelation,
                        onPressed: () async {
                          await ref
                              .read(editorialRepositoryProvider)
                              .deleteRelation(relation.id);
                          if (mounted) setState(_load);
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ),
                ],
              );
            },
          ),
          TextButton.icon(
            onPressed: widget.onDelete,
            icon: const Icon(Icons.delete_outline),
            label: Text(strings.deleteCollectionAndCharacters),
          ),
        ],
      ),
    );
  }
}
