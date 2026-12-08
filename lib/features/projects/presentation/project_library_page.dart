import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/widgets/kotoba_logo.dart';
import '../../../core/widgets/import_progress.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/kotoba_database.dart';
import '../../../core/providers/providers.dart';
import '../../../l10n/app_locale_store.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../visual/data/visual_asset_repository.dart';
import '../../visual/data/visual_problem.dart';
import '../../visual/presentation/visual_ocr_import.dart';
import '../../visual/presentation/visual_import_localization.dart';
import '../../resources/presentation/resource_manager_dialog.dart';
import '../../resources/presentation/resource_error_localization.dart';
import '../data/project_memory_import.dart';
import '../data/project_problem.dart';
import 'create_project_dialog.dart';
import 'backup_error_localization.dart';
import 'project_error_localization.dart';

class ProjectLibraryPage extends ConsumerStatefulWidget {
  const ProjectLibraryPage({super.key});

  @override
  ConsumerState<ProjectLibraryPage> createState() => _ProjectLibraryPageState();
}

class _ProjectLibraryPageState extends ConsumerState<ProjectLibraryPage> {
  String _search = '';
  String? _portfolioUrl;
  static const _portfolioPreference = 'kotoba.portfolioUrl';
  static const _builtInPortfolioUrl = String.fromEnvironment(
    'KOTOBA_PORTFOLIO_URL',
    defaultValue: 'https://miiina1527.github.io/portafoliowebp',
  );

  @override
  void initState() {
    super.initState();
    _loadPortfolioUrl();
  }

  Future<void> _loadPortfolioUrl() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      if (mounted) {
        setState(
          () => _portfolioUrl = preferences.getString(_portfolioPreference),
        );
      }
    } catch (_) {
      // Local projects remain usable when platform preferences are unavailable.
    }
  }

  Future<void> _configurePortfolioUrl() async {
    final strings = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: _portfolioUrl ?? '');
    final choice = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.configurePortfolio),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.url,
          autofillHints: const [AutofillHints.url],
          decoration: InputDecoration(
            labelText: strings.portfolioUrl,
            hintText: 'https://username.github.io/',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: Text(strings.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (!mounted || choice == null) return;
    final uri = Uri.tryParse(choice);
    if (choice.isNotEmpty &&
        (uri == null || uri.scheme != 'https' || uri.host.isEmpty)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.portfolioInvalidUrl)));
      return;
    }
    try {
      final preferences = await SharedPreferences.getInstance();
      if (choice.isEmpty) {
        await preferences.remove(_portfolioPreference);
      } else {
        await preferences.setString(_portfolioPreference, choice);
      }
      if (mounted)
        setState(() => _portfolioUrl = choice.isEmpty ? null : choice);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(strings.portfolioError('$error'))),
        );
      }
    }
  }

  Future<void> _openPortfolio() async {
    final strings = AppLocalizations.of(context)!;
    final url = _builtInPortfolioUrl.isNotEmpty
        ? _builtInPortfolioUrl
        : _portfolioUrl;
    if (url == null || url.isEmpty) {
      await _configurePortfolioUrl();
      return;
    }
    try {
      final uri = Uri.parse(url);
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(strings.portfolioError(strings.portfolioInvalidUrl)),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(strings.portfolioError('$error'))),
        );
      }
    }
  }

  Future<void> _chooseCreation() async {
    final strings = AppLocalizations.of(context)!;
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.note_add_outlined),
                title: Text(strings.blankProject),
                subtitle: Text(strings.blankProjectHint),
                onTap: () => Navigator.pop(context, 'blank'),
              ),
              ListTile(
                leading: const Icon(Icons.document_scanner_outlined),
                title: Text(strings.fromVisual),
                subtitle: Text(strings.fromVisualHint),
                onTap: () => Navigator.pop(context, 'visual'),
              ),
              ListTile(
                leading: const Icon(Icons.menu_book_outlined),
                title: Text(strings.fromMemory),
                subtitle: Text(strings.fromMemoryHint),
                onTap: () => Navigator.pop(context, 'memory'),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;
    switch (choice) {
      case 'blank':
        await _create();
      case 'visual':
        await _createFromVisualFiles();
      case 'memory':
        await _createFromMemory();
    }
  }

  Future<void> _createFromMemory() async {
    final strings = AppLocalizations.of(context)!;
    final db = ref.read(databaseProvider);
    String? projectId;
    try {
      final projects = ref.read(projectRepositoryProvider);
      projectId = await showDialog<String>(
        context: context,
        builder: (_) => CreateProjectDialog(
          onCreate:
              ({
                required name,
                required sourceLanguage,
                required targetLanguage,
                description,
              }) => projects.create(
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                description: description,
                initialDocumentTitle: strings.defaultDocumentTitle,
              ),
        ),
      );
      if (projectId == null || !mounted) return;
      final id = projectId;
      final project = await (db.select(
        db.projects,
      )..where((item) => item.id.equals(id))).getSingle();
      final picked = await pickTranslationMemory(
        project.sourceLanguage,
        project.targetLanguage,
        strings,
      );
      if (!mounted) return;
      if (picked == null) {
        _showError(strings.memoryNotSelected);
        context.go('/project/$id');
        return;
      }
      await withImportProgress(context, (report) async {
        report(ImportProgress(strings.importingMemory));
        await importProjectMemory(
          db,
          projectId: id,
          fileName: picked.fileName,
          rows: picked.rows,
          onProgress: (phase) => report(
            ImportProgress(switch (phase) {
              ProjectMemoryImportPhase.importingMemory =>
                strings.importingTranslationMemory,
              ProjectMemoryImportPhase.creatingSegments =>
                strings.creatingSegmentsProgress,
            }),
          ),
        );
      });
      if (mounted) context.go('/project/$id');
    } catch (error) {
      if (!mounted) return;
      _showError(
        projectId == null
            ? error
            : strings.createdButMemoryFailed(
                localizeResourceError(strings, error),
              ),
      );
      if (projectId != null) context.go('/project/$projectId');
    }
  }

  Future<void> _create() async {
    final strings = AppLocalizations.of(context)!;
    final repo = ref.read(projectRepositoryProvider);
    final id = await showDialog<String>(
      context: context,
      builder: (_) => CreateProjectDialog(
        onCreate:
            ({
              required name,
              required sourceLanguage,
              required targetLanguage,
              description,
            }) => repo.create(
              name: name,
              sourceLanguage: sourceLanguage,
              targetLanguage: targetLanguage,
              description: description,
              initialDocumentTitle: strings.defaultDocumentTitle,
            ),
      ),
    );
    if (mounted && id != null) context.go('/project/$id');
  }

  Future<void> _createFromVisualFiles() async {
    final strings = AppLocalizations.of(context)!;
    final files = await FilePicker.pickFiles(
      dialogTitle: strings.selectProjectVisualFiles,
      type: FileType.custom,
      allowedExtensions: const [
        'png',
        'jpg',
        'jpeg',
        'cbz',
        'zip',
        'pdf',
        'docx',
        'tex',
      ],
    );
    if (files.isEmpty || !mounted) return;

    final projects = ref.read(projectRepositoryProvider);
    String? projectId;
    try {
      projectId = await showDialog<String>(
        context: context,
        builder: (_) => CreateProjectDialog(
          onCreate:
              ({
                required name,
                required sourceLanguage,
                required targetLanguage,
                description,
              }) => projects.create(
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                description: description,
                initialDocumentTitle: strings.defaultDocumentTitle,
              ),
        ),
      );
      if (projectId == null || !mounted) return;

      final createdProjectId = projectId;
      final database = ref.read(databaseProvider);
      final firstDocument =
          await (database.select(database.documents)..where(
                (document) => document.projectId.equals(createdProjectId),
              ))
              .getSingle();
      final documentRepository = ref.read(documentRepositoryProvider);
      final visuals = ref.read(visualAssetRepositoryProvider);
      if (!mounted) return;
      await withImportProgress(context, (report) async {
        for (var index = 0; index < files.length; index++) {
          final pickedFile = files[index];
          final title = pickedFile.name.contains('.')
              ? pickedFile.name.substring(0, pickedFile.name.lastIndexOf('.'))
              : pickedFile.name;
          final documentId = index == 0
              ? firstDocument.id
              : await documentRepository.create(
                  projectId: createdProjectId,
                  title: title,
                );
          await documentRepository.rename(documentId, title);
          final extension = pickedFile.name.split('.').last.toLowerCase();
          if (extension == 'tex') {
            await visuals.importTexFile(
              projectId: createdProjectId,
              documentId: documentId,
              filePath: pickedFile.path ??
                  (throw StateError(strings.fileReadError(pickedFile.name))),
            );
          } else {
            final size = await pickedFile.length();
            if (size != null && size > VisualAssetRepository.maxInputBytes) {
              throw FormatException(strings.namedFileTooLarge(pickedFile.name));
            }
            await visuals.importFile(
              projectId: createdProjectId,
              documentId: documentId,
              fileName: pickedFile.name,
              bytes: await pickedFile.readAsBytes(),
              onProgress: (phase, current, total) => report(
                ImportProgress(
                  localizeVisualImportPhase(strings, phase),
                  current,
                  total,
                ),
              ),
            );
          }
        }
      });
      final documents =
          await (database.select(database.documents)..where(
                (document) => document.projectId.equals(createdProjectId),
              ))
              .get();
      if (!mounted) return;
      await extractVisualSegments(
        context,
        ref,
        projectId: createdProjectId,
        documentIds: [for (final document in documents) document.id],
      );
      if (mounted) context.go('/project/$projectId');
    } catch (error) {
      if (!mounted) return;
      if (projectId != null) context.go('/project/$projectId');
      _showError(
        projectId == null
            ? error
            : strings.createdButFilesFailed(
                localizeVisualError(strings, error),
              ),
      );
    }
  }

  Future<void> _createBackup() async {
    final strings = AppLocalizations.of(context)!;
    try {
      final bytes = await ref
          .read(projectBackupRepositoryProvider)
          .createBackup();
      await FilePicker.saveFile(
        dialogTitle: strings.saveKotobaBackup,
        fileName: 'kotoba-backup.kotobabackup',
        bytes: bytes,
        mimeType: 'application/zip',
      );
    } catch (error) {
      if (mounted) _showError(error);
    }
  }

  Future<void> _restoreBackup() async {
    final strings = AppLocalizations.of(context)!;
    final result = await FilePicker.pickFiles(
      dialogTitle: strings.selectKotobaBackup,
      type: FileType.custom,
      allowedExtensions: const ['kotobabackup'],
    );
    if (result.isEmpty || !mounted) return;
    final file = result.single;
    Uint8List bytes;
    try {
      bytes = await file.readAsBytes();
    } catch (error) {
      if (mounted) _showError(error);
      return;
    }
    if (!mounted) return;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.restoreLibrary),
        content: Text(strings.restoreLibraryWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(strings.validateAndRestore),
          ),
        ],
      ),
    );
    if (accepted != true || !mounted) return;
    try {
      await ref.read(projectBackupRepositoryProvider).restoreBackup(bytes);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(strings.libraryRestored)));
      }
    } catch (error) {
      if (mounted) _showError(error);
    }
  }

  Future<void> _rename(Project project) async {
    final strings = AppLocalizations.of(context)!;
    var typedName = project.name;
    final newName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.renameProject),
        content: TextFormField(
          initialValue: project.name,
          autofocus: true,
          maxLength: 160,
          onChanged: (value) => typedName = value,
          decoration: InputDecoration(labelText: strings.name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, typedName.trim()),
            child: Text(strings.save),
          ),
        ],
      ),
    );
    if (newName == null || newName.isEmpty) return;
    try {
      await ref.read(projectRepositoryProvider).rename(project.id, newName);
    } catch (error) {
      if (mounted) _showError(error);
    }
  }

  Future<void> _delete(Project project) async {
    final strings = AppLocalizations.of(context)!;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.deleteProjectPermanently),
        content: Text(strings.deleteProjectWarning(project.name)),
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
    if (accepted != true) return;
    try {
      await ref.read(projectRepositoryProvider).delete(project.id);
    } catch (error) {
      if (mounted) _showError(error);
    }
  }

  void _showError(Object error) {
    final strings = AppLocalizations.of(context)!;
    final message = error is LogoFormatException
        ? switch (error.problem) {
            LogoProblem.unsupportedFormat => strings.logoUnsupportedFormat,
            LogoProblem.missingOrLarge => strings.logoMissingOrLarge,
            LogoProblem.invalidPreference => strings.logoInvalidPreference,
          }
        : error is VisualProblem || error is VisualCleanupError
        ? localizeVisualError(strings, error)
        : error is ProjectArgumentError
        ? localizeProjectError(strings, error)
        : localizeBackupError(strings, error);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _selectLogo() async {
    final strings = AppLocalizations.of(context)!;
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['png', 'jpg', 'jpeg', 'webp'],
      );
      if (result.isEmpty) return;
      if (kIsWeb) {
        await AppLogoStore.setFromBytes(
          result.first.name,
          await result.first.readAsBytes(),
        );
      } else {
        final selectedPath = result.first.path;
        if (selectedPath == null) {
          throw StateError(strings.selectedFileAccessError);
        }
        await AppLogoStore.setFromFile(selectedPath);
      }
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(strings.logoUpdated)));
      }
    } catch (error) {
      if (mounted) _showError(error);
    }
  }

  Future<void> _resetLogo() async {
    final strings = AppLocalizations.of(context)!;
    try {
      await AppLogoStore.clear();
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(strings.logoRestored)));
      }
    } catch (error) {
      if (mounted) _showError(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final projects = ref.watch(projectsProvider);
    final theme = Theme.of(context);
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              KotobaLogo(size: 32),
              SizedBox(width: 10),
              Text('Kotoba'),
            ],
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            tooltip: strings.languageMenu,
            icon: const Icon(Icons.language),
            onSelected: (code) async {
              try {
                await AppLocaleStore.setLanguage(code);
              } catch (error) {
                if (context.mounted) {
                  final detail = error is LocaleStoreError
                      ? switch (error.problem) {
                          LocaleStoreProblem.notInitialized =>
                            strings.localeNotInitialized,
                          LocaleStoreProblem.writeFailed =>
                            strings.localeWriteFailed,
                        }
                      : '$error';
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(strings.languageSaveError(detail))),
                  );
                }
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'es', child: Text(strings.spanish)),
              PopupMenuItem(value: 'en', child: Text(strings.englishPartial)),
            ],
          ),
          PopupMenuButton<String>(
            tooltip: strings.about,
            icon: const Icon(Icons.info_outline),
            onSelected: (action) {
              if (action == 'choose') _selectLogo();
              if (action == 'reset') _resetLogo();
              if (action == 'portfolio') _openPortfolio();
              if (action == 'configurePortfolio') _configurePortfolioUrl();
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'portfolio',
                child: ListTile(
                  leading: const Icon(Icons.open_in_new),
                  title: Text(strings.portfolio),
                ),
              ),
              if (_builtInPortfolioUrl.isEmpty)
                PopupMenuItem(
                  value: 'configurePortfolio',
                  child: ListTile(
                    leading: const Icon(Icons.link),
                    title: Text(strings.configurePortfolio),
                  ),
                ),
              PopupMenuItem(
                value: 'choose',
                child: ListTile(
                  leading: const Icon(Icons.image_outlined),
                  title: Text(strings.chooseLogo),
                ),
              ),
              PopupMenuItem(
                value: 'reset',
                child: ListTile(
                  leading: const Icon(Icons.restart_alt),
                  title: Text(strings.resetLogo),
                ),
              ),
            ],
          ),
          PopupMenuButton<String>(
            tooltip: strings.backupMenu,
            icon: const Icon(Icons.backup_outlined),
            onSelected: (action) {
              if (action == 'create') _createBackup();
              if (action == 'restore') _restoreBackup();
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'create',
                child: ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: Text(strings.createBackup),
                ),
              ),
              PopupMenuItem(
                value: 'restore',
                child: ListTile(
                  leading: const Icon(Icons.upload_file_outlined),
                  title: Text(strings.restoreBackup),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: MediaQuery.sizeOf(context).width < 560
                ? IconButton.filled(
                    tooltip: strings.newProject,
                    onPressed: _chooseCreation,
                    icon: const Icon(Icons.add),
                  )
                : FilledButton.icon(
                    onPressed: _chooseCreation,
                    icon: const Icon(Icons.add),
                    label: Text(strings.newProject),
                  ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (context, constraints) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: constraints.maxHeight > 160
                            ? constraints.maxHeight - 160
                            : constraints.maxHeight / 2,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              strings.workspaceTitle,
                              style: theme.textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              strings.offlineDescription,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              onChanged: (value) => setState(
                                () => _search = value.toLowerCase().trim(),
                              ),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.search),
                                labelText: strings.searchProjects,
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                    child: projects.when(
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (error, _) =>
                          Center(child: Text(strings.libraryError('$error'))),
                      data: (all) {
                        final filtered = all
                            .where(
                              (p) => p.name.toLowerCase().contains(_search),
                            )
                            .toList();
                        if (filtered.isEmpty) {
                          return Center(
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.library_books_outlined,
                                    size: 50,
                                    color: theme.colorScheme.primary,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    all.isEmpty
                                        ? strings.noProjects
                                        : strings.noResults,
                                  ),
                                  if (all.isEmpty) ...[
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      width: 360,
                                      child: Text(
                                        strings.emptyLibraryHint,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    FilledButton.icon(
                                      onPressed: _chooseCreation,
                                      icon: const Icon(Icons.add),
                                      label: Text(strings.firstProject),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          );
                        }
                        return LayoutBuilder(
                          builder: (context, constraints) {
                            final columns = constraints.maxWidth > 920
                                ? 3
                                : constraints.maxWidth > 580
                                ? 2
                                : 1;
                            return GridView.builder(
                              itemCount: filtered.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    mainAxisExtent: 190 *
                                        (MediaQuery.textScalerOf(context)
                                                .scale(16) /
                                            16)
                                            .clamp(1.0, double.infinity),
                                  ),
                              itemBuilder: (context, index) {
                                final project = filtered[index];
                                return Card(
                                  clipBehavior: Clip.antiAlias,
                                  child: InkWell(
                                    onTap: () =>
                                        context.go('/project/${project.id}'),
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.folder_open_outlined,
                                                size: 22,
                                              ),
                                              const Spacer(),
                                              IconButton(
                                                tooltip: strings.rename,
                                                onPressed: () =>
                                                    _rename(project),
                                                icon: const Icon(
                                                  Icons.edit_outlined,
                                                  size: 20,
                                                ),
                                              ),
                                              IconButton(
                                                tooltip: strings.delete,
                                                onPressed: () =>
                                                    _delete(project),
                                                icon: const Icon(
                                                  Icons.delete_outline,
                                                  size: 20,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            project.name,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '${project.sourceLanguage}  →  ${project.targetLanguage}',
                                          ),
                                          const Spacer(),
                                          Text(
                                            strings.updatedAt(
                                              DateTime.fromMillisecondsSinceEpoch(
                                                project.updatedAt,
                                              ).toLocal().toString().substring(
                                                0,
                                                16,
                                              ),
                                            ),
                                            style: theme.textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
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
  }
}
