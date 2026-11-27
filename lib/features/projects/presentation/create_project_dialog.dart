import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'project_error_localization.dart';

class CreateProjectDialog extends StatefulWidget {
  const CreateProjectDialog({super.key, required this.onCreate});

  final Future<String> Function({
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
    String? description,
  })
  onCreate;

  @override
  State<CreateProjectDialog> createState() => _CreateProjectDialogState();
}

class _CreateProjectDialogState extends State<CreateProjectDialog> {
  final _name = TextEditingController();
  final _description = TextEditingController();
  String _sourceLanguage = 'ja';
  String _targetLanguage = 'es';
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final id = await widget.onCreate(
        name: _name.text,
        sourceLanguage: _sourceLanguage,
        targetLanguage: _targetLanguage,
        description: _description.text,
      );
      if (mounted) Navigator.of(context).pop(id);
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeProjectError(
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
    return AlertDialog(
      title: Text(strings.projectCreateTitle),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _name,
                autofocus: true,
                maxLength: 160,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: strings.projectName),
                onSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final fields = [
                    Expanded(
                      child: _LanguagePickerField(
                        key: const ValueKey('source-language'),
                        label: strings.sourceLanguage,
                        initialValue: _sourceLanguage,
                        onChanged: (value) =>
                            setState(() => _sourceLanguage = value),
                      ),
                    ),
                    const SizedBox(width: 12, height: 12),
                    Expanded(
                      child: _LanguagePickerField(
                        key: const ValueKey('target-language'),
                        label: strings.targetLanguage,
                        initialValue: _targetLanguage,
                        onChanged: (value) =>
                            setState(() => _targetLanguage = value),
                      ),
                    ),
                  ];
                  if (constraints.maxWidth < 380) {
                    return Column(
                      children: [
                        _LanguagePickerField(
                          key: const ValueKey('source-language'),
                          label: strings.sourceLanguage,
                          initialValue: _sourceLanguage,
                          onChanged: (value) =>
                              setState(() => _sourceLanguage = value),
                        ),
                        const SizedBox(height: 12),
                        _LanguagePickerField(
                          key: const ValueKey('target-language'),
                          label: strings.targetLanguage,
                          initialValue: _targetLanguage,
                          onChanged: (value) =>
                              setState(() => _targetLanguage = value),
                        ),
                      ],
                    );
                  }
                  return Row(children: fields);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _description,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: strings.optionalDescription,
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: Text(_busy ? strings.creating : strings.create),
        ),
      ],
    );
  }
}

class _LanguageOption {
  _LanguageOption(this.value, String nativeName, String translatedName)
    : label = nativeName == translatedName
          ? nativeName
          : '$nativeName · $translatedName';

  final String value;
  final String label;
}

class _LanguagePickerField extends StatelessWidget {
  const _LanguagePickerField({
    super.key,
    required this.label,
    required this.initialValue,
    required this.onChanged,
  });

  final String label;
  final String initialValue;
  final ValueChanged<String> onChanged;

  List<_LanguageOption> _languages(AppLocalizations strings) => [
    _LanguageOption('ja', '日本語', strings.languageJapanese),
    _LanguageOption('es', 'Español', strings.languageSpanish),
    _LanguageOption('en', 'English', strings.languageEnglish),
    _LanguageOption('zh', '中文', strings.languageChinese),
    _LanguageOption('ko', '한국어', strings.languageKorean),
    _LanguageOption('pt', 'Português', strings.languagePortuguese),
    _LanguageOption('fr', 'Français', strings.languageFrench),
    _LanguageOption('de', 'Deutsch', strings.languageGerman),
    _LanguageOption('it', 'Italiano', strings.languageItalian),
    _LanguageOption('ru', 'Русский', strings.languageRussian),
    _LanguageOption('ar', 'العربية', strings.languageArabic),
    _LanguageOption('th', 'ไทย', strings.languageThai),
    _LanguageOption('vi', 'Tiếng Việt', strings.languageVietnamese),
    _LanguageOption('hi', 'हिन्दी', strings.languageHindi),
  ];

  @override
  Widget build(BuildContext context) {
    final languages = _languages(AppLocalizations.of(context)!);
    final selected = languages.where(
      (language) => language.value == initialValue,
    );
    final option = selected.isEmpty ? null : selected.first;
    return OutlinedButton(
      onPressed: () async {
        final value = await showDialog<String>(
          context: context,
          builder: (_) =>
              _LanguageSelectionDialog(label: label, languages: languages),
        );
        if (value != null) onChanged(value);
      },
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        alignment: Alignment.centerLeft,
      ),
      child: Row(
        children: [
          const Icon(Icons.language),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelSmall),
                Text(
                  option == null
                      ? initialValue
                      : '${option.label} (${option.value})',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }
}

class _LanguageSelectionDialog extends StatefulWidget {
  const _LanguageSelectionDialog({
    required this.label,
    required this.languages,
  });

  final String label;
  final List<_LanguageOption> languages;

  @override
  State<_LanguageSelectionDialog> createState() =>
      _LanguageSelectionDialogState();
}

class _LanguageSelectionDialogState extends State<_LanguageSelectionDialog> {
  String _query = '';

  Future<void> _addCustomLanguage() async {
    final language = await showDialog<String>(
      context: context,
      builder: (_) => const _CustomLanguageDialog(),
    );
    if (language != null && mounted) Navigator.of(context).pop(language);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final query = _query.trim().toLowerCase();
    final matches = widget.languages.where(
      (language) =>
          language.value.toLowerCase().contains(query) ||
          language.label.toLowerCase().contains(query),
    );
    return AlertDialog(
      title: Text(widget.label),
      content: SizedBox(
        width: 380,
        height: 420,
        child: Column(
          children: [
            TextField(
              key: const ValueKey('language-search'),
              autofocus: true,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                labelText: strings.searchLanguage,
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: [
                  for (final language in matches)
                    ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(language.label),
                      subtitle: Text(language.value),
                      onTap: () => Navigator.of(context).pop(language.value),
                    ),
                  ListTile(
                    leading: const Icon(Icons.add_circle_outline),
                    title: Text(strings.addCustomLanguage),
                    subtitle: _query.trim().isEmpty
                        ? null
                        : Text(strings.useLanguage(_query.trim())),
                    onTap: _addCustomLanguage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
      ],
    );
  }
}

class _CustomLanguageDialog extends StatefulWidget {
  const _CustomLanguageDialog();

  @override
  State<_CustomLanguageDialog> createState() => _CustomLanguageDialogState();
}

class _CustomLanguageDialogState extends State<_CustomLanguageDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.addCustomLanguage),
      content: TextField(
        key: const ValueKey('custom-language-input'),
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(
          labelText: strings.languageNameOrCode,
          hintText: 'náhuatl, nah, es-MX, 沖縄語',
        ),
        onSubmitted: (_) => _submit(context),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () => _submit(context),
          child: Text(strings.add),
        ),
      ],
    );
  }

  void _submit(BuildContext context) {
    final value = _controller.text.trim();
    if (value.isNotEmpty) Navigator.of(context).pop(value);
  }
}
