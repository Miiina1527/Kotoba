import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'editorial_error_localization.dart';

class ProjectNotesDialog extends ConsumerWidget {
  const ProjectNotesDialog({
    super.key,
    required this.projectId,
    required this.targetType,
    required this.targetId,
    required this.title,
    this.embedded = false,
  });

  final String projectId;
  final String targetType;
  final String targetId;
  final String title;
  final bool embedded;

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref, {
    String? noteId,
    String initialValue = '',
  }) async {
    var value = initialValue;
    final strings = AppLocalizations.of(context)!;
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(noteId == null ? strings.newNote : strings.editNote),
        content: SizedBox(
          width: 520,
          child: TextFormField(
            initialValue: initialValue,
            onChanged: (text) => value = text,
            autofocus: true,
            minLines: 5,
            maxLines: 12,
            maxLength: 10000,
            decoration: InputDecoration(
              labelText: strings.contextualNote,
              alignLabelWithHint: true,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, value),
            child: Text(strings.save),
          ),
        ],
      ),
    );
    if (result == null || !context.mounted) return;
    try {
      await ref
          .read(editorialRepositoryProvider)
          .saveNote(
            id: noteId,
            projectId: projectId,
            targetType: targetType,
            targetId: targetId,
            body: result,
          );
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizeEditorialError(strings, error))),
        );
      }
    }
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    String noteId,
  ) async {
    try {
      await ref.read(editorialRepositoryProvider).deleteNote(projectId, noteId);
    } catch (error) {
      if (context.mounted) {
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    final dialog = AlertDialog(
      title: Text(title),
      content: SizedBox(
        width: embedded ? double.infinity : 620,
        height: embedded ? double.infinity : 480,
        child: StreamBuilder(
          stream: ref
              .watch(editorialRepositoryProvider)
              .watchNotes(projectId, targetType, targetId),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text('${snapshot.error}'));
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final notes = snapshot.data!;
            if (notes.isEmpty) {
              return Center(child: Text(strings.noContextNotes));
            }
            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(note.body),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                strings.noteUpdated(
                                  '${DateTime.fromMillisecondsSinceEpoch(note.updatedAt).toLocal()}',
                                ),
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ),
                            IconButton(
                              tooltip: strings.editNote,
                              onPressed: () => _edit(
                                context,
                                ref,
                                noteId: note.id,
                                initialValue: note.body,
                              ),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            IconButton(
                              tooltip: strings.deleteNote,
                              onPressed: () => _delete(context, ref, note.id),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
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
        FilledButton.icon(
          onPressed: () => _edit(context, ref),
          icon: const Icon(Icons.add),
          label: Text(strings.newNote),
        ),
      ],
    );
    if (!embedded) return dialog;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(title, style: Theme.of(context).textTheme.titleSmall),
            ),
            IconButton(
              tooltip: strings.newNote,
              onPressed: () => _edit(context, ref),
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        Expanded(child: dialog.content!),
      ],
    );
  }
}
