import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../domain/script_exporter.dart';

class ScriptExportRequest {
  const ScriptExportRequest({required this.format, required this.fields});

  final ScriptExportFormat format;
  final ScriptExportFields fields;

  String extensionFor({String? importedDelimiter}) => switch (format) {
    ScriptExportFormat.txt => 'txt',
    ScriptExportFormat.csv => 'csv',
    ScriptExportFormat.tsv ||
    ScriptExportFormat.clipStudioScript ||
    ScriptExportFormat.photoshopScript => 'tsv',
    ScriptExportFormat.xliff => 'xlf',
    ScriptExportFormat.imported => importedDelimiter == '\t' ? 'tsv' : 'csv',
  };
}

class ScriptExportDialog extends StatefulWidget {
  const ScriptExportDialog({
    super.key,
    required this.segmentCount,
    this.hasImportTemplate = false,
  });

  final int segmentCount;
  final bool hasImportTemplate;

  @override
  State<ScriptExportDialog> createState() => _ScriptExportDialogState();
}

class _ScriptExportDialogState extends State<ScriptExportDialog> {
  ScriptExportFormat _format = ScriptExportFormat.txt;
  bool _source = true;
  bool _translation = true;
  bool _status = false;

  void _submit() {
    if (_format != ScriptExportFormat.xliff && !_source && !_translation) {
      return;
    }
    Navigator.pop(
      context,
      ScriptExportRequest(
        format: _format,
        fields: ScriptExportFields(
          source: _source,
          translation: _translation,
          status: _status,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.exportScript),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(strings.visibleSegments(widget.segmentCount)),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<ScriptExportFormat>(
              initialValue: _format,
              isExpanded: true,
              decoration: InputDecoration(labelText: strings.format),
              items: [
                for (final format in ScriptExportFormat.values)
                  if (format != ScriptExportFormat.imported ||
                      widget.hasImportTemplate)
                    DropdownMenuItem(
                      value: format,
                      child: Text(_formatLabel(format, strings)),
                    ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _format = value);
              },
            ),
            if (_format != ScriptExportFormat.xliff) ...[
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(strings.sourceText),
                value: _source,
                onChanged: (value) => setState(() => _source = value ?? false),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(strings.currentTranslation),
                value: _translation,
                onChanged: (value) =>
                    setState(() => _translation = value ?? false),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(strings.segmentStatus),
                value: _status,
                onChanged: (value) => setState(() => _status = value ?? false),
              ),
            ] else
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(strings.xliffTextOnlyExportWarning),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed:
              _format == ScriptExportFormat.xliff || _source || _translation
              ? _submit
              : null,
          child: Text(strings.saveFile),
        ),
      ],
    );
  }

  String _formatLabel(ScriptExportFormat format, AppLocalizations strings) =>
      switch (format) {
        ScriptExportFormat.txt => 'TXT',
        ScriptExportFormat.csv => strings.customCsv,
        ScriptExportFormat.tsv => strings.customTsv,
        ScriptExportFormat.imported => strings.importedStructure,
        ScriptExportFormat.xliff => 'XLIFF 2.0',
        ScriptExportFormat.photoshopScript => strings.photoshopTsv,
        ScriptExportFormat.clipStudioScript => 'Clip Studio Paint · TSV',
      };
}
