import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';
import '../../../core/database/kotoba_database.dart';
import '../../../core/widgets/import_progress.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../editor/domain/segment_file_parser.dart';
import '../data/glossary_repository.dart';
import '../data/translation_memory_repository.dart';
import '../data/parallel_pdf.dart';
import '../domain/cat_exchange.dart';
import '../domain/parallel_text.dart';
import '../domain/parallel_document.dart';
import 'cat_warning_localization.dart';
import 'parallel_alignment_dialog.dart';
import 'parallel_error_localization.dart';
import 'resource_error_localization.dart';

ParallelDocument _parseParallelDocument((String, Uint8List) input) =>
    ParallelDocument.parse(input.$1, input.$2);

class ResourceManagerDialog extends StatelessWidget {
  const ResourceManagerDialog({
    super.key,
    required this.projectId,
    required this.sourceLanguage,
    required this.targetLanguage,
    this.embedded = false,
  });

  final String projectId;
  final String sourceLanguage;
  final String targetLanguage;
  final bool embedded;

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 2,
    child: Builder(
      builder: (context) {
        final strings = AppLocalizations.of(context)!;
        final content = SizedBox(
          width: embedded ? double.infinity : 820,
          height: embedded ? double.infinity : 600,
          child: Column(
            children: [
              TabBar(
                tabs: [
                  Tab(
                    icon: const Icon(Icons.menu_book_outlined),
                    text: strings.glossaries,
                  ),
                  Tab(
                    icon: const Icon(Icons.auto_stories_outlined),
                    text: strings.memories,
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _GlossaryTab(
                      projectId: projectId,
                      sourceLanguage: sourceLanguage,
                      targetLanguage: targetLanguage,
                    ),
                    _MemoryTab(
                      projectId: projectId,
                      sourceLanguage: sourceLanguage,
                      targetLanguage: targetLanguage,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
        if (embedded) return content;
        return AlertDialog(
          title: Text(strings.translationResources),
          content: content,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(strings.done),
            ),
          ],
        );
      },
    ),
  );
}

class _GlossaryTab extends ConsumerStatefulWidget {
  const _GlossaryTab({
    required this.projectId,
    required this.sourceLanguage,
    required this.targetLanguage,
  });

  final String projectId;
  final String sourceLanguage;
  final String targetLanguage;

  @override
  ConsumerState<_GlossaryTab> createState() => _GlossaryTabState();
}

class _GlossaryTabState extends ConsumerState<_GlossaryTab> {
  late Future<List<ProjectGlossary>> _links;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _links = ref
        .read(glossaryRepositoryProvider)
        .linksForProject(widget.projectId);
  }

  Future<String?> _createLibrary() async {
    var name = '';
    final strings = AppLocalizations.of(context)!;
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.newGlossary),
        content: TextField(
          onChanged: (value) => name = value,
          autofocus: true,
          decoration: InputDecoration(labelText: strings.glossaryName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, name.trim()),
            child: Text(strings.create),
          ),
        ],
      ),
    );
  }

  Future<void> _addGlossary() async {
    final name = await _createLibrary();
    if (name == null || name.trim().isEmpty || !mounted) return;
    try {
      await ref
          .read(glossaryRepositoryProvider)
          .create(
            name: name,
            sourceLanguage: widget.sourceLanguage,
            targetLanguage: widget.targetLanguage,
          );
    } catch (error) {
      if (mounted) _message(error);
    }
  }

  Future<void> _link(
    Glossary item,
    List<ProjectGlossary> links,
    bool enabled,
  ) async {
    final link = links
        .where((entry) => entry.glossaryId == item.id)
        .firstOrNull;
    try {
      await ref
          .read(glossaryRepositoryProvider)
          .linkToProject(
            widget.projectId,
            item.id,
            enabled: enabled,
            priority: link?.priority ?? links.length,
          );
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) _message(error);
    }
  }

  Future<void> _setPriority(
    Glossary item,
    List<ProjectGlossary> links,
    int priority,
  ) async {
    final link = links
        .where((entry) => entry.glossaryId == item.id)
        .firstOrNull;
    try {
      await ref
          .read(glossaryRepositoryProvider)
          .linkToProject(
            widget.projectId,
            item.id,
            enabled: link?.enabled ?? true,
            priority: priority,
          );
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) _message(error);
    }
  }

  Future<void> _addEntry(Glossary glossary) async {
    final input = await _showEntryForm(context);
    if (input == null || !mounted) return;
    try {
      await ref
          .read(glossaryRepositoryProvider)
          .addEntry(
            glossaryId: glossary.id,
            source: input[0],
            preferredTarget: input[1],
            alternatives: input[2].split('|'),
            note: input[3],
          );
    } catch (error) {
      if (mounted) _message(error);
    }
  }

  Future<void> _import(Glossary glossary) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final parsed = await _pickResourceFile(
        widget.sourceLanguage,
        widget.targetLanguage,
        strings,
      );
      if (parsed == null || !mounted) return;
      if (parsed.exchange?.format case final format?
          when format != CatExchangeFormat.tbx) {
        throw FormatException(strings.glossaryFileTypeError);
      }
      final units = parsed.exchange?.units;
      if (units == null && (parsed.data?.columnCount ?? 0) < 2) {
        throw FormatException(strings.glossaryColumnsError);
      }
      final rows = units != null
          ? [
              for (final unit in units)
                GlossaryImportRow(
                  source: unit.source,
                  preferredTarget: unit.target,
                  note: unit.note,
                ),
            ]
          : _glossaryRows(parsed.data!);
      if (rows.isEmpty) {
        throw FormatException(strings.noTermsToImport);
      }
      final accepted = await _confirmImport(
        context,
        strings.importTermsQuestion(rows.length, parsed.fileName),
        details: parsed.exchange,
      );
      if (accepted != true || !mounted) return;
      final count = await ref
          .read(glossaryRepositoryProvider)
          .importEntries(glossary.id, rows);
      if (mounted) _message(strings.termsAdded(count));
    } catch (error) {
      if (mounted) {
        _message(
          strings.glossaryImportError(localizeResourceError(strings, error)),
        );
      }
    }
  }

  Future<void> _export(Glossary glossary) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final entries = await ref
          .read(glossaryRepositoryProvider)
          .entries(glossary.id);
      if (!mounted) return;
      final format = await _chooseResourceExportFormat(
        context,
        title: strings.exportGlossary,
        options: {
          'tsv': strings.tsvWithAlternatives,
          'tbx': strings.tbxWithoutAlternatives,
        },
      );
      if (format == null || !mounted) return;
      if (format == 'tbx') {
        final text = CatExchange.exportTbx(
          [
            for (final entry in entries)
              CatExchangeUnit(
                source: entry.sourceTerm,
                target: entry.preferredTarget,
                note: entry.note,
              ),
          ],
          sourceLanguage: glossary.sourceLanguage,
          targetLanguage: glossary.targetLanguage,
        );
        await _saveResourceFile(
          '${glossary.name}.tbx',
          text,
          'application/xml',
          strings,
        );
      } else {
        final text = _encodeDelimited([
          ['original', 'preferred', 'alternatives', 'note'],
          for (final entry in entries)
            [
              entry.sourceTerm,
              entry.preferredTarget,
              _decodeAlternatives(entry.alternatives).join('|'),
              entry.note ?? '',
            ],
        ]);
        await _saveResourceFile(
          '${glossary.name}.tsv',
          text,
          'text/tab-separated-values',
          strings,
        );
      }
    } catch (error) {
      if (mounted) _message(strings.glossaryExportError('$error'));
    }
  }

  void _message(Object value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          localizeResourceError(AppLocalizations.of(context)!, value),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final resources = ref.watch(glossaryRepositoryProvider).watchAll();
    return StreamBuilder<List<Glossary>>(
      stream: resources,
      builder: (context, resourceSnapshot) {
        if (resourceSnapshot.hasError) {
          return Center(child: Text('${resourceSnapshot.error}'));
        }
        if (!resourceSnapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final libraries = resourceSnapshot.data!;
        return FutureBuilder<List<ProjectGlossary>>(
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
                      Expanded(child: Text(strings.resourceLibrariesHint)),
                      FilledButton.icon(
                        onPressed: _addGlossary,
                        icon: const Icon(Icons.add),
                        label: Text(strings.newGlossary),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: libraries.isEmpty
                      ? Center(child: Text(strings.emptyGlossaries))
                      : ListView(
                          children: [
                            for (final item in libraries)
                              _GlossaryTile(
                                glossary: item,
                                projectId: widget.projectId,
                                enabledLanguages:
                                    item.sourceLanguage.toLowerCase() ==
                                        widget.sourceLanguage.toLowerCase() &&
                                    item.targetLanguage.toLowerCase() ==
                                        widget.targetLanguage.toLowerCase(),
                                link: links
                                    .where((link) => link.glossaryId == item.id)
                                    .firstOrNull,
                                priorityCount: libraries.length,
                                onEnabled: (enabled) =>
                                    _link(item, links, enabled),
                                onPriority: (priority) =>
                                    _setPriority(item, links, priority),
                                onAdd: () => _addEntry(item),
                                onImport: () => _import(item),
                                onExport: () => _export(item),
                                onDelete: () => ref
                                    .read(glossaryRepositoryProvider)
                                    .delete(item.id),
                                onDeleteEntry: (entryId) => ref
                                    .read(glossaryRepositoryProvider)
                                    .deleteEntry(entryId),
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
}

class _GlossaryTile extends ConsumerWidget {
  const _GlossaryTile({
    required this.glossary,
    required this.projectId,
    required this.enabledLanguages,
    required this.link,
    required this.priorityCount,
    required this.onEnabled,
    required this.onPriority,
    required this.onAdd,
    required this.onImport,
    required this.onExport,
    required this.onDelete,
    required this.onDeleteEntry,
  });

  final Glossary glossary;
  final String projectId;
  final bool enabledLanguages;
  final ProjectGlossary? link;
  final int priorityCount;
  final ValueChanged<bool> onEnabled;
  final ValueChanged<int> onPriority;
  final VoidCallback onAdd;
  final VoidCallback onImport;
  final VoidCallback onExport;
  final VoidCallback onDelete;
  final ValueChanged<String> onDeleteEntry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    return Card(
      child: ExpansionTile(
        leading: Checkbox(
          value: link?.enabled ?? false,
          onChanged: enabledLanguages
              ? (value) => onEnabled(value ?? false)
              : null,
        ),
        title: Text(glossary.name),
        subtitle: Text(
          '${glossary.sourceLanguage} → ${glossary.targetLanguage}'
          '${enabledLanguages ? '' : ' · ${strings.differentLanguages}'}',
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          if (link != null)
            Row(
              children: [
                Text(strings.projectPriority),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: link!.priority.clamp(0, priorityCount),
                  items: [
                    for (var index = 0; index <= priorityCount; index++)
                      DropdownMenuItem(
                        value: index,
                        child: Text('${index + 1}'),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) onPriority(value);
                  },
                ),
              ],
            ),
          StreamBuilder<List<GlossaryEntry>>(
            stream: ref
                .read(glossaryRepositoryProvider)
                .watchEntries(glossary.id),
            builder: (context, snapshot) {
              if (snapshot.hasError) return Text('${snapshot.error}');
              if (!snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                );
              }
              final entries = snapshot.data!;
              if (entries.isEmpty) {
                return ListTile(title: Text(strings.noTerms));
              }
              return Column(
                children: [
                  for (final entry in entries.take(80))
                    ListTile(
                      dense: true,
                      title: Text(
                        '${entry.sourceTerm}  →  ${entry.preferredTarget}',
                      ),
                      subtitle: entry.alternatives == '[]'
                          ? entry.note == null
                                ? null
                                : Text(entry.note!)
                          : Text(
                              '${_decodeAlternatives(entry.alternatives).join(', ')}'
                              '${entry.note == null ? '' : ' · ${entry.note}'}',
                            ),
                      trailing: IconButton(
                        tooltip: strings.deleteTerm,
                        onPressed: () => onDeleteEntry(entry.id),
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  if (entries.length > 80)
                    Text(strings.shownTerms(entries.length)),
                ],
              );
            },
          ),
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: Text(strings.addTerm),
              ),
              TextButton.icon(
                onPressed: onImport,
                icon: const Icon(Icons.upload_file_outlined),
                label: Text(strings.import),
              ),
              TextButton.icon(
                onPressed: onExport,
                icon: const Icon(Icons.download_outlined),
                label: Text(strings.exportTsv),
              ),
              TextButton.icon(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                label: Text(strings.deleteLibrary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MemoryTab extends ConsumerStatefulWidget {
  const _MemoryTab({
    required this.projectId,
    required this.sourceLanguage,
    required this.targetLanguage,
  });

  final String projectId;
  final String sourceLanguage;
  final String targetLanguage;

  @override
  ConsumerState<_MemoryTab> createState() => _MemoryTabState();
}

class _MemoryTabState extends ConsumerState<_MemoryTab> {
  late Future<List<ProjectMemory>> _links;
  bool _aligning = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _links = ref
        .read(translationMemoryRepositoryProvider)
        .linksForProject(widget.projectId);
  }

  Future<void> _addMemory() async {
    var enteredName = '';
    final strings = AppLocalizations.of(context)!;
    try {
      final name = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(strings.newTranslationMemory),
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
      await ref
          .read(translationMemoryRepositoryProvider)
          .create(
            name: name,
            sourceLanguage: widget.sourceLanguage,
            targetLanguage: widget.targetLanguage,
          );
    } catch (error) {
      if (mounted) _message(error);
    }
  }

  Future<void> _link(
    TranslationMemory memory,
    List<ProjectMemory> links,
    bool enabled,
  ) async {
    final link = links
        .where((entry) => entry.memoryId == memory.id)
        .firstOrNull;
    try {
      await ref
          .read(translationMemoryRepositoryProvider)
          .linkToProject(
            widget.projectId,
            memory.id,
            enabled: enabled,
            priority: link?.priority ?? links.length,
          );
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) _message(error);
    }
  }

  Future<void> _setPriority(
    TranslationMemory memory,
    List<ProjectMemory> links,
    int priority,
  ) async {
    final link = links
        .where((entry) => entry.memoryId == memory.id)
        .firstOrNull;
    try {
      await ref
          .read(translationMemoryRepositoryProvider)
          .linkToProject(
            widget.projectId,
            memory.id,
            enabled: link?.enabled ?? true,
            priority: priority,
          );
      if (mounted) setState(_reload);
    } catch (error) {
      if (mounted) _message(error);
    }
  }

  Future<void> _import(TranslationMemory memory) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final parsed = await _pickResourceFile(
        widget.sourceLanguage,
        widget.targetLanguage,
        strings,
      );
      if (parsed == null || !mounted) return;
      if (parsed.exchange?.format case final format?
          when format == CatExchangeFormat.tbx) {
        throw FormatException(strings.memoryFileTypeError);
      }
      final units = parsed.exchange?.units;
      if (units == null && (parsed.data?.columnCount ?? 0) < 2) {
        throw FormatException(strings.memoryColumnsError);
      }
      final rows = units != null
          ? [
              for (final unit in units)
                TranslationMemoryImportRow(
                  source: unit.source,
                  target: unit.target,
                ),
            ]
          : _memoryRows(parsed.data!);
      if (rows.isEmpty) {
        throw FormatException(strings.noPairsToImport);
      }
      final accepted = await _confirmImport(
        context,
        strings.importPairsQuestion(rows.length, parsed.fileName),
        details: parsed.exchange,
      );
      if (accepted != true || !mounted) return;
      final count = await ref
          .read(translationMemoryRepositoryProvider)
          .importEntries(memory.id, rows);
      if (mounted) _message(strings.pairsAdded(count));
    } catch (error) {
      if (mounted) {
        _message(
          strings.memoryImportError(localizeResourceError(strings, error)),
        );
      }
    }
  }

  Future<void> _export(TranslationMemory memory) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final entries = await ref
          .read(translationMemoryRepositoryProvider)
          .entries(memory.id);
      if (!mounted) return;
      final format = await _chooseResourceExportFormat(
        context,
        title: strings.exportMemory,
        options: const {'tsv': 'TSV', 'tmx': 'TMX 1.4b'},
      );
      if (format == null || !mounted) return;
      if (format == 'tmx') {
        final text = CatExchange.exportTmx(
          [
            for (final entry in entries)
              CatExchangeUnit(
                source: entry.sourceText,
                target: entry.targetText,
              ),
          ],
          sourceLanguage: memory.sourceLanguage,
          targetLanguage: memory.targetLanguage,
        );
        await _saveResourceFile(
          '${memory.name}.tmx',
          text,
          'application/xml',
          strings,
        );
      } else {
        final text = _encodeDelimited([
          ['original', 'translation'],
          for (final entry in entries) [entry.sourceText, entry.targetText],
        ]);
        await _saveResourceFile(
          '${memory.name}.tsv',
          text,
          'text/tab-separated-values',
          strings,
        );
      }
    } catch (error) {
      if (mounted) _message(strings.memoryExportError('$error'));
    }
  }

  Future<void> _importParallel(TranslationMemory memory) async {
    if (_aligning) return;
    final strings = AppLocalizations.of(context)!;
    setState(() => _aligning = true);
    try {
      Future<({String name, ParallelDocument document})?> pick(
        String title,
      ) async {
        final files = await FilePicker.pickFiles(
          dialogTitle: title,
          type: FileType.custom,
          allowedExtensions: const ['txt', 'docx', 'pdf'],
        );
        if (files.isEmpty) return null;
        final file = files.first;
        final isDocx = file.name.toLowerCase().endsWith('.docx');
        final isPdf = file.name.toLowerCase().endsWith('.pdf');
        final limit = isPdf
            ? ParallelPdf.maxBytes
            : isDocx
            ? ParallelDocument.maxDocxBytes
            : ParallelText.maxBytes;
        final length = await file.length();
        if (length != null && length > limit) {
          throw FormatException(strings.parallelFileSizeError);
        }
        final bytes = BytesBuilder(copy: false);
        await for (final chunk in file.readAsByteStream()) {
          if (bytes.length + chunk.length > limit) {
            throw FormatException(strings.parallelFileSizeError);
          }
          bytes.add(chunk);
        }
        final input = (file.name, bytes.takeBytes());
        if (!mounted) return null;
        final document = isPdf
            ? await withImportProgress(
                context,
                (report) => ParallelPdf.parse(
                  input.$2,
                  onProgress: (current, total) => report(
                    ImportProgress(strings.extractingPdfText, current, total),
                  ),
                ),
              )
            : await compute(_parseParallelDocument, input);
        return (name: file.name, document: document);
      }

      final source = await pick(
        strings.selectSourceDocument(memory.sourceLanguage),
      );
      if (source == null || !mounted) return;
      final target = await pick(
        strings.selectTranslatedDocument(memory.targetLanguage),
      );
      if (target == null || !mounted) return;
      if (source.document.issues.isNotEmpty ||
          target.document.issues.isNotEmpty) {
        String describe(ParallelWarning issue) => switch (issue.kind) {
          ParallelWarningKind.docxLimitations => strings.parallelDocxWarning,
          ParallelWarningKind.pdfLimitations => strings.parallelPdfWarning,
          ParallelWarningKind.pdfMissingText => strings.parallelPdfMissingText(
            issue.pages.join(', '),
          ),
        };
        final accepted = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(strings.extractionLimitations),
            content: SingleChildScrollView(
              child: Text(
                [
                  for (final warning in source.document.issues)
                    '${source.name}: ${describe(warning)}',
                  for (final warning in target.document.issues)
                    '${target.name}: ${describe(warning)}',
                ].join('\n\n'),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(strings.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(strings.reviewAlignment),
              ),
            ],
          ),
        );
        if (accepted != true || !mounted) return;
      }
      final rows = await showDialog<List<TranslationMemoryImportRow>>(
        context: context,
        barrierDismissible: false,
        builder: (_) => ParallelAlignmentDialog(
          source: source.document.units,
          target: target.document.units,
          sourceName: source.name,
          targetName: target.name,
          sourceLanguage: memory.sourceLanguage,
          targetLanguage: memory.targetLanguage,
        ),
      );
      if (rows == null || !mounted) return;
      final count = await ref
          .read(translationMemoryRepositoryProvider)
          .importEntries(memory.id, rows);
      if (mounted) {
        _message(strings.pairsAddedDeduplicated(count));
      }
    } catch (error) {
      if (mounted) {
        _message(
          strings.parallelImportError(localizeParallelError(strings, error)),
        );
      }
    } finally {
      if (mounted) setState(() => _aligning = false);
    }
  }

  void _message(Object value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          localizeResourceError(AppLocalizations.of(context)!, value),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final resources = ref.watch(translationMemoryRepositoryProvider).watchAll();
    return StreamBuilder<List<TranslationMemory>>(
      stream: resources,
      builder: (context, resourceSnapshot) {
        if (resourceSnapshot.hasError) {
          return Center(child: Text('${resourceSnapshot.error}'));
        }
        if (!resourceSnapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final libraries = resourceSnapshot.data!;
        return FutureBuilder<List<ProjectMemory>>(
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
                      Expanded(child: Text(strings.memoryHint)),
                      FilledButton.icon(
                        onPressed: _addMemory,
                        icon: const Icon(Icons.add),
                        label: Text(strings.newMemory),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: libraries.isEmpty
                      ? Center(child: Text(strings.emptyMemories))
                      : ListView(
                          children: [
                            for (final item in libraries)
                              _MemoryTile(
                                memory: item,
                                enabledLanguages:
                                    item.sourceLanguage.toLowerCase() ==
                                        widget.sourceLanguage.toLowerCase() &&
                                    item.targetLanguage.toLowerCase() ==
                                        widget.targetLanguage.toLowerCase(),
                                link: links
                                    .where((link) => link.memoryId == item.id)
                                    .firstOrNull,
                                priorityCount: libraries.length,
                                onEnabled: (enabled) =>
                                    _link(item, links, enabled),
                                onPriority: (priority) =>
                                    _setPriority(item, links, priority),
                                onImport: () => _import(item),
                                onImportParallel: _aligning
                                    ? null
                                    : () => _importParallel(item),
                                onExport: () => _export(item),
                                onDelete: () => ref
                                    .read(translationMemoryRepositoryProvider)
                                    .delete(item.id),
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
}

class _MemoryTile extends ConsumerWidget {
  const _MemoryTile({
    required this.memory,
    required this.enabledLanguages,
    required this.link,
    required this.priorityCount,
    required this.onEnabled,
    required this.onPriority,
    required this.onImport,
    required this.onImportParallel,
    required this.onExport,
    required this.onDelete,
  });

  final TranslationMemory memory;
  final bool enabledLanguages;
  final ProjectMemory? link;
  final int priorityCount;
  final ValueChanged<bool> onEnabled;
  final ValueChanged<int> onPriority;
  final VoidCallback onImport;
  final VoidCallback? onImportParallel;
  final VoidCallback onExport;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    return Card(
      child: ExpansionTile(
        leading: Checkbox(
          value: link?.enabled ?? false,
          onChanged: enabledLanguages
              ? (value) => onEnabled(value ?? false)
              : null,
        ),
        title: Text(memory.name),
        subtitle: Text(
          '${memory.sourceLanguage} → ${memory.targetLanguage}'
          '${enabledLanguages ? '' : ' · ${strings.differentLanguages}'}',
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          if (link != null)
            Row(
              children: [
                Text(strings.projectPriority),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: link!.priority.clamp(0, priorityCount),
                  items: [
                    for (var index = 0; index <= priorityCount; index++)
                      DropdownMenuItem(
                        value: index,
                        child: Text('${index + 1}'),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) onPriority(value);
                  },
                ),
              ],
            ),
          StreamBuilder<List<MemoryEntry>>(
            stream: ref
                .read(translationMemoryRepositoryProvider)
                .watchEntries(memory.id),
            builder: (context, snapshot) {
              if (snapshot.hasError) return Text('${snapshot.error}');
              if (!snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                );
              }
              final entries = snapshot.data!;
              return ListTile(
                leading: const Icon(Icons.library_books_outlined),
                title: Text(strings.savedPairs(entries.length)),
                subtitle: Text(strings.memoryDeduplicationHint),
              );
            },
          ),
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: onImport,
                icon: const Icon(Icons.upload_file_outlined),
                label: Text(strings.import),
              ),
              TextButton.icon(
                onPressed: onImportParallel,
                icon: const Icon(Icons.compare_arrows),
                label: Text(strings.alignParallelDocuments),
              ),
              TextButton.icon(
                onPressed: onExport,
                icon: const Icon(Icons.download_outlined),
                label: Text(strings.exportTsv),
              ),
              TextButton.icon(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                label: Text(strings.deleteLibrary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Future<List<String>?> _showEntryForm(BuildContext context) {
  final values = List.filled(4, '');
  final strings = AppLocalizations.of(context)!;
  return showDialog<List<String>>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(strings.addTerm),
      content: SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var index = 0; index < values.length; index++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TextField(
                  onChanged: (value) => values[index] = value,
                  autofocus: index == 0,
                  decoration: InputDecoration(
                    labelText: [
                      strings.sourceText,
                      strings.preferredEquivalent,
                      strings.alternativesSeparated,
                      strings.optionalNote,
                    ][index],
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, values),
          child: Text(strings.add),
        ),
      ],
    ),
  );
}

class _PickedResource {
  const _PickedResource({required this.fileName, this.data, this.exchange});

  final String fileName;
  final SegmentFileData? data;
  final CatExchangeDocument? exchange;
}

Future<({String fileName, List<TranslationMemoryImportRow> rows})?>
pickTranslationMemory(
  String sourceLanguage,
  String targetLanguage,
  AppLocalizations strings,
) async {
  final parsed = await _pickResourceFile(
    sourceLanguage,
    targetLanguage,
    strings,
  );
  if (parsed == null) return null;
  if (parsed.exchange?.format == CatExchangeFormat.tbx) {
    throw FormatException(strings.memoryPickerTbxError);
  }
  final units = parsed.exchange?.units;
  if (units == null && (parsed.data?.columnCount ?? 0) < 2) {
    throw FormatException(strings.memoryPickerColumnsError);
  }
  final rows = units != null
      ? [
          for (final unit in units)
            TranslationMemoryImportRow(
              source: unit.source,
              target: unit.target,
            ),
        ]
      : _memoryRows(parsed.data!);
  if (rows.isEmpty) {
    throw FormatException(strings.noValidPairs);
  }
  if (rows.any(
    (row) => row.source.trim().isEmpty || row.target.trim().isEmpty,
  )) {
    throw FormatException(strings.allPairsNeedTexts);
  }
  return (fileName: parsed.fileName, rows: rows);
}

Future<_PickedResource?> _pickResourceFile(
  String sourceLanguage,
  String targetLanguage,
  AppLocalizations strings,
) async {
  final files = await FilePicker.pickFiles(
    dialogTitle: strings.importTranslationResource,
    type: FileType.custom,
    allowedExtensions: const [
      'csv',
      'tsv',
      'txt',
      'tmx',
      'tbx',
      'xlf',
      'xliff',
    ],
  );
  if (files.isEmpty) return null;
  final file = files.first;
  final length = await file.length();
  if (length != null && length > 16 * 1024 * 1024) {
    throw FormatException(strings.resourceFileTooLarge);
  }
  final bytes = await file.readAsBytes();
  final extension = file.name.toLowerCase().split('.').last;
  final text = extension == 'tmx'
      ? CatExchange.decodeTmxBytes(bytes)
      : utf8.decode(bytes, allowMalformed: false);
  final exchangeFormat = switch (extension) {
    'tmx' => CatExchangeFormat.tmx,
    'tbx' => CatExchangeFormat.tbx,
    'xlf' || 'xliff' => CatExchangeFormat.xliff,
    _ => null,
  };
  if (exchangeFormat != null) {
    return _PickedResource(
      fileName: file.name,
      exchange: CatExchange.parse(
        text,
        exchangeFormat,
        sourceLanguage: sourceLanguage,
        targetLanguage: targetLanguage,
      ),
    );
  }
  final isStructuredText =
      file.name.toLowerCase().endsWith('.txt') && text.contains('\t');
  final parsed = SegmentFileParser.parse(
    isStructuredText ? '${file.name}.tsv' : file.name,
    text,
  );
  return _PickedResource(fileName: file.name, data: parsed);
}

List<GlossaryImportRow> _glossaryRows(SegmentFileData data) {
  final hasHeader = _hasHeader(data.rows.firstOrNull ?? const []);
  return [
    for (final row in data.rows.skip(hasHeader ? 1 : 0))
      if (row.length > 1)
        GlossaryImportRow(
          source: row[0],
          preferredTarget: row[1],
          alternatives: row.length > 2 ? row[2].split('|') : const [],
          note: row.length > 3 ? row[3] : null,
        ),
  ];
}

List<TranslationMemoryImportRow> _memoryRows(SegmentFileData data) {
  final hasHeader = _hasHeader(data.rows.firstOrNull ?? const []);
  return [
    for (final row in data.rows.skip(hasHeader ? 1 : 0))
      if (row.length > 1)
        TranslationMemoryImportRow(source: row[0], target: row[1]),
  ];
}

bool _hasHeader(List<String> firstRow) =>
    firstRow.length > 1 &&
    firstRow
        .take(2)
        .any(
          (cell) => const {
            'source',
            'original',
            'source_text',
            'target',
            'translation',
            'preferred',
          }.contains(cell.trim().toLowerCase()),
        );

String _encodeDelimited(List<List<String>> rows) {
  String cell(String value) => '"${value.replaceAll('"', '""')}"';
  return rows.map((row) => row.map(cell).join('\t')).join('\r\n');
}

Future<void> _saveResourceFile(
  String fileName,
  String contents,
  String mimeType,
  AppLocalizations strings,
) async {
  await FilePicker.saveFile(
    dialogTitle: strings.exportResource,
    fileName: fileName,
    bytes: Uint8List.fromList(utf8.encode(contents)),
    mimeType: mimeType,
  );
}

Future<bool?> _confirmImport(
  BuildContext context,
  String message, {
  CatExchangeDocument? details,
}) {
  final strings = AppLocalizations.of(context)!;
  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(strings.confirmImport),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Text(
            [
              message,
              strings.exactDuplicatesSkipped,
              if (details != null && details.duplicateCount > 0)
                strings.duplicatesInFile(details.duplicateCount),
              if (details != null && details.conflictCount > 0)
                strings.conflictsInFile(details.conflictCount),
              if (details != null)
                for (final issue in details.issues)
                  localizeCatWarning(strings, issue),
            ].join('\n\n'),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(strings.import),
        ),
      ],
    ),
  );
}

Future<String?> _chooseResourceExportFormat(
  BuildContext context, {
  required String title,
  required Map<String, String> options,
}) {
  final strings = AppLocalizations.of(context)!;
  return showDialog<String>(
    context: context,
    builder: (dialogContext) => SimpleDialog(
      title: Text(title),
      children: [
        for (final option in options.entries)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext, option.key),
            child: Text(option.value),
          ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(strings.cancel),
        ),
      ],
    ),
  );
}

List<String> _decodeAlternatives(String encoded) =>
    (jsonDecode(encoded) as List<dynamic>).cast<String>();
