import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'segment_role_localization.dart';
import '../../resources/presentation/cat_warning_localization.dart';
import '../data/segment_repository.dart';
import '../domain/segment_file_parser.dart';
import '../domain/segment_import_model.dart';
import 'segment_file_error_localization.dart';

String _localizeWarning(
  AppLocalizations strings,
  SegmentFileWarning issue,
) => switch (issue.kind) {
  SegmentFileWarningKind.unevenColumns => strings.importUnevenColumns,
  SegmentFileWarningKind.invalidUtf8 => strings.importInvalidUtf8,
  SegmentFileWarningKind.textAfterQuote => strings.importTextAfterQuote,
  SegmentFileWarningKind.unclosedQuote => strings.importUnclosedQuote,
  SegmentFileWarningKind.rowColumns => strings.importRowColumns(
    issue.row!,
    issue.columns!,
    issue.expectedColumns!,
  ),
  SegmentFileWarningKind.sourceLanguage => strings.importSourceLanguageMismatch(
    issue.fileLanguage!,
    issue.projectLanguage!,
  ),
  SegmentFileWarningKind.targetLanguage => strings.importTargetLanguageMismatch(
    issue.fileLanguage!,
    issue.projectLanguage!,
  ),
  SegmentFileWarningKind.duplicates => strings.duplicatesInFile(issue.count!),
  SegmentFileWarningKind.conflicts => strings.conflictsInFile(issue.count!),
  SegmentFileWarningKind.catExchange => localizeCatWarning(
    strings,
    issue.catWarning!,
  ),
};

class SegmentImportDialog extends StatefulWidget {
  const SegmentImportDialog({
    super.key,
    required this.onImport,
    this.sourceLanguage,
    this.targetLanguage,
  });

  final Future<String> Function(
    Stream<SegmentImportRow> rows, {
    required String provenance,
    SegmentImportTemplate? template,
  })
  onImport;
  final String? sourceLanguage;
  final String? targetLanguage;

  @override
  State<SegmentImportDialog> createState() => _SegmentImportDialogState();
}

class _SegmentImportDialogState extends State<SegmentImportDialog> {
  static const _maxFileBytes = 32 * 1024 * 1024;

  SegmentFileData? _data;
  String? _fileName;
  String? _filePath;
  List<int>? _workbookBytes;
  String? _error;
  List<SegmentColumnRole> _roles = [];
  bool _hasHeader = false;
  bool _busy = false;
  bool _cancelRequested = false;
  int _processedRows = 0;

  Future<void> _chooseFile() async {
    final strings = AppLocalizations.of(context)!;
    setState(() {
      _error = null;
      _busy = true;
    });
    try {
      final files = await FilePicker.pickFiles(
        dialogTitle: strings.importTranslationData,
        type: FileType.custom,
        allowedExtensions: const [
          'txt',
          'csv',
          'tsv',
          'xlsx',
          'xls',
          'xlf',
          'xliff',
        ],
      );
      if (files.isEmpty || !mounted) return;
      final file = files.first;
      final length = await file.length();
      if (length != null && length > _maxFileBytes) {
        throw FormatException(strings.importFileTooLarge);
      }
      final isWorkbook = RegExp(
        r'\.(xlsx|xls)$',
        caseSensitive: false,
      ).hasMatch(file.name);
      final isXliff = RegExp(
        r'\.(xlf|xliff)$',
        caseSensitive: false,
      ).hasMatch(file.name);
      final path = file.path;
      final bytes = isWorkbook || isXliff || path == null
          ? await file.readAsBytes()
          : null;
      final decoded = bytes == null || isWorkbook
          ? null
          : utf8.decode(bytes, allowMalformed: true);
      final parsed = isWorkbook
          ? SegmentFileParser.parseWorkbook(file.name, bytes!)
          : isXliff
          ? SegmentFileParser.parse(
              file.name,
              decoded!,
              sourceLanguage: widget.sourceLanguage,
              targetLanguage: widget.targetLanguage,
            )
          : path != null
          ? await SegmentFileParser.previewFile(file.name, path)
          : SegmentFileParser.parse(file.name, decoded!);
      if (!mounted) return;
      _workbookBytes = isWorkbook ? bytes : null;
      _filePath = isWorkbook || isXliff ? null : path;
      _useParsedData(parsed, file.name, decoded: decoded);
    } catch (error) {
      if (mounted) {
        setState(() => _error = localizeSegmentFileError(strings, error));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _useParsedData(
    SegmentFileData parsed,
    String fileName, {
    String? decoded,
  }) {
    final headers = parsed.rows.firstOrNull ?? const <String>[];
    final hasHeader =
        !parsed.isPlainText &&
        headers.any(
          (value) =>
              SegmentColumnRole.infer(value) != SegmentColumnRole.ignored,
        );
    final roles = List<SegmentColumnRole>.generate(
      parsed.columnCount,
      (index) => hasHeader && index < headers.length
          ? SegmentColumnRole.infer(headers[index])
          : SegmentColumnRole.ignored,
    );
    if (!hasHeader && roles.isNotEmpty) {
      roles[0] = SegmentColumnRole.source;
      if (roles.length > 1) roles[1] = SegmentColumnRole.translation;
    }
    _ensureUniquePrimaryRoles(roles, SegmentColumnRole.source);
    _ensureUniquePrimaryRoles(roles, SegmentColumnRole.translation);
    setState(() {
      _data = parsed;
      _fileName = fileName;
      _roles = roles;
      _hasHeader = hasHeader;
      _error = decoded?.contains('\uFFFD') == true
          ? AppLocalizations.of(context)!.invalidUtf8Preview
          : null;
    });
  }

  void _selectSheet(String sheetName) {
    final bytes = _workbookBytes;
    final fileName = _fileName;
    if (bytes == null || fileName == null) return;
    try {
      final parsed = SegmentFileParser.parseWorkbook(
        fileName,
        bytes,
        sheetName: sheetName,
      );
      _useParsedData(parsed, fileName);
    } catch (error) {
      setState(
        () => _error = localizeSegmentFileError(
          AppLocalizations.of(context)!,
          error,
        ),
      );
    }
  }

  void _ensureUniquePrimaryRoles(
    List<SegmentColumnRole> roles,
    SegmentColumnRole role,
  ) {
    var found = false;
    for (var index = 0; index < roles.length; index++) {
      if (roles[index] != role) continue;
      if (found) {
        roles[index] = SegmentColumnRole.ignored;
      } else {
        found = true;
      }
    }
  }

  void _setRole(int column, SegmentColumnRole role) {
    setState(() {
      if (role == SegmentColumnRole.source ||
          role == SegmentColumnRole.translation) {
        for (var index = 0; index < _roles.length; index++) {
          if (_roles[index] == role) _roles[index] = SegmentColumnRole.ignored;
        }
      }
      _roles[column] = role;
      _error = null;
    });
  }

  String _header(int index, SegmentFileData data) {
    if (_hasHeader && data.rows.isNotEmpty) {
      final title = data.rows.first[index].trim();
      if (title.isNotEmpty) return title;
    }
    return AppLocalizations.of(context)!.columnNumber(index + 1);
  }

  Iterable<List<String>> _previewDataRows(SegmentFileData data) =>
      data.rows.skip(_hasHeader ? 1 : 0);

  Stream<List<String>> _rowsForImport(SegmentFileData data) {
    final path = _filePath;
    final workbookBytes = _workbookBytes;
    if (path != null && workbookBytes == null) {
      return SegmentFileParser.streamFileRows(_fileName!, path);
    }
    return Stream<List<String>>.fromIterable(data.rows);
  }

  Stream<SegmentImportRow> _importRows(SegmentFileData data) async* {
    final translation = _roles.indexOf(SegmentColumnRole.translation);
    final source = _roles.indexOf(SegmentColumnRole.source);
    if (source < 0) return;
    String? previousPage;
    var rowNumber = 0;
    await for (final cells in _rowsForImport(data)) {
      if (_cancelRequested) throw const SegmentImportCancelled();
      rowNumber++;
      if (rowNumber % 100 == 0 || rowNumber == data.totalRows) {
        _processedRows = rowNumber;
        if (mounted) setState(() {});
      }
      if (_hasHeader && rowNumber == 1) continue;
      final metadata = <String, Object?>{};
      final proposals = <({String text, String? author})>[];
      final notes = <String>[];
      String? character;
      final values = <SegmentColumnRole, String>{};
      for (var column = 0; column < _roles.length; column++) {
        final value = column < cells.length ? cells[column].trim() : '';
        if (value.isEmpty) continue;
        final role = _roles[column];
        switch (role) {
          case SegmentColumnRole.volume:
            metadata['volume'] = value;
          case SegmentColumnRole.chapter:
            metadata['chapter'] = value;
          case SegmentColumnRole.page:
            previousPage = value;
            metadata['page'] = value;
          case SegmentColumnRole.bubble:
            metadata['bubble'] = value;
          case SegmentColumnRole.proposal:
            proposals.add((
              text: value,
              author: _proposalAuthor(_header(column, data)),
            ));
          case SegmentColumnRole.note:
            notes.add(value);
          case SegmentColumnRole.character:
            character = value;
          case SegmentColumnRole.x ||
              SegmentColumnRole.y ||
              SegmentColumnRole.width ||
              SegmentColumnRole.height:
            values[role] = value;
          case SegmentColumnRole.ignored ||
              SegmentColumnRole.source ||
              SegmentColumnRole.translation:
            break;
        }
      }
      if (!metadata.containsKey('page') && previousPage != null) {
        metadata['page'] = previousPage;
      }
      if (source >= cells.length || cells[source].trim().isEmpty) continue;
      final box = _parseBoundingBox(values);
      yield SegmentImportRow(
        source: cells[source],
        translation: translation >= 0 && translation < cells.length
            ? cells[translation]
            : '',
        metadata: metadata,
        proposals: proposals,
        notes: notes,
        character: character,
        boundingBox: box,
        importedColumns: cells,
      );
    }
  }

  String? _proposalAuthor(String header) {
    final match = RegExp(
      r'^(?:propuesta|proposal|suggestion)(?:\s*[:\-_]\s*|\s+)(.+)$',
      caseSensitive: false,
    ).firstMatch(header.trim());
    if (match != null) return match.group(1)?.trim();
    return RegExp(
          r'^(?:propuesta|proposal|suggestion)$',
          caseSensitive: false,
        ).hasMatch(header.trim())
        ? null
        : header.trim();
  }

  ({double x, double y, double width, double height})? _parseBoundingBox(
    Map<SegmentColumnRole, String> values,
  ) {
    const coordinateRoles = {
      SegmentColumnRole.x,
      SegmentColumnRole.y,
      SegmentColumnRole.width,
      SegmentColumnRole.height,
    };
    if (coordinateRoles.every((role) => !values.containsKey(role))) return null;
    if (!coordinateRoles.every(values.containsKey)) {
      throw FormatException(AppLocalizations.of(context)!.coordinatesNeedFour);
    }
    double read(SegmentColumnRole role) {
      final value = double.tryParse(values[role]!);
      if (value == null || !value.isFinite) {
        throw FormatException(
          AppLocalizations.of(context)!.invalidCoordinate(values[role]!),
        );
      }
      return value;
    }

    return (
      x: read(SegmentColumnRole.x),
      y: read(SegmentColumnRole.y),
      width: read(SegmentColumnRole.width),
      height: read(SegmentColumnRole.height),
    );
  }

  SegmentImportTemplate? _template(SegmentFileData data) {
    if (data.isPlainText ||
        _fileName?.toLowerCase().endsWith('.xlf') == true ||
        _fileName?.toLowerCase().endsWith('.xliff') == true) {
      return null;
    }
    final headers = data.rows.firstOrNull ?? const <String>[];
    return SegmentImportTemplate(
      headers: List.generate(
        data.columnCount,
        (index) => index < headers.length && _hasHeader ? headers[index] : '',
      ),
      roles: List.of(_roles),
      hasHeader: _hasHeader,
      delimiter: _fileName?.toLowerCase().endsWith('.tsv') == true ? '\t' : ',',
    );
  }

  Future<void> _import() async {
    final data = _data;
    if (_busy || data == null || _fileName == null) return;
    if (!_roles.contains(SegmentColumnRole.source)) {
      setState(
        () => _error = AppLocalizations.of(context)!.sourceColumnRequired,
      );
      return;
    }
    setState(() {
      _busy = true;
      _cancelRequested = false;
      _processedRows = 0;
      _error = null;
    });
    try {
      final operationId = await widget.onImport(
        _importRows(data),
        provenance: 'file:$_fileName',
        template: _template(data),
      );
      if (mounted) Navigator.of(context).pop(operationId);
    } on SegmentImportCancelled {
      if (mounted) {
        setState(() => _error = AppLocalizations.of(context)!.importCancelled);
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeSegmentFileError(
            AppLocalizations.of(context)!,
            error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _mappingTable(SegmentFileData data) {
    final strings = AppLocalizations.of(context)!;
    final previewRows = _previewDataRows(data).take(5).toList();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var column = 0; column < data.columnCount; column++)
            SizedBox(
              width: 190,
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<SegmentColumnRole>(
                      key: ValueKey('import-role-$column-${_roles[column]}'),
                      initialValue: _roles[column],
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: _header(column, data),
                        isDense: true,
                      ),
                      items: [
                        for (final role in SegmentColumnRole.values)
                          DropdownMenuItem(
                            value: role,
                            child: Text(
                              localizeSegmentRole(strings, role),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (role) {
                        if (role != null) _setRole(column, role);
                      },
                    ),
                    for (final row in previewRows)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                        child: Text(
                          row[column],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final data = _data;
    final rowCount = data?.totalRows == null
        ? 0
        : (data!.totalRows! - (_hasHeader ? 1 : 0)).clamp(0, data.totalRows!);
    return AlertDialog(
      title: Text(strings.importSegmentsMetadata),
      content: SizedBox(
        width: 760,
        height: 560,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.columnMappingHint),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _busy ? null : _chooseFile,
                icon: const Icon(Icons.upload_file_outlined),
                label: Text(_fileName ?? strings.chooseSegmentFile),
              ),
              if (data != null) ...[
                const SizedBox(height: 8),
                if (data.sheetNames.length > 1)
                  DropdownButtonFormField<String>(
                    key: ValueKey('import-sheet-${data.sheetName}'),
                    initialValue: data.sheetName,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: strings.spreadsheet,
                      isDense: true,
                    ),
                    items: [
                      for (final name in data.sheetNames)
                        DropdownMenuItem(
                          value: name,
                          child: Text(name, overflow: TextOverflow.ellipsis),
                        ),
                    ],
                    onChanged: _busy
                        ? null
                        : (name) {
                            if (name != null) _selectSheet(name);
                          },
                  ),
                if (!data.isPlainText)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(strings.firstRowHeaders),
                    value: _hasHeader,
                    onChanged: (value) => setState(() {
                      _hasHeader = value;
                      if (value && data.rows.isNotEmpty) {
                        _roles = List.generate(
                          data.columnCount,
                          (index) =>
                              SegmentColumnRole.infer(data.rows.first[index]),
                        );
                        _ensureUniquePrimaryRoles(
                          _roles,
                          SegmentColumnRole.source,
                        );
                        _ensureUniquePrimaryRoles(
                          _roles,
                          SegmentColumnRole.translation,
                        );
                      }
                    }),
                  ),
                if (!data.isPlainText) _mappingTable(data),
                const SizedBox(height: 12),
                Text(
                  data.hasMoreRows
                      ? strings.previewRows(
                          data.rows.length - (_hasHeader ? 1 : 0),
                          rowCount,
                        )
                      : strings.rowsRead(rowCount),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                if (_busy) ...[
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: rowCount == 0
                        ? null
                        : (_processedRows / rowCount).clamp(0.0, 1.0),
                  ),
                  Text(strings.processingRow(_processedRows, rowCount)),
                ],
                if (data.issues.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    data.issues
                        .take(8)
                        .map((issue) => _localizeWarning(strings, issue))
                        .join('\n'),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ],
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
        if (_busy)
          TextButton(
            onPressed: () => setState(() => _cancelRequested = true),
            child: Text(strings.cancelImport),
          )
        else
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.close),
          ),
        FilledButton.icon(
          onPressed: _busy || data == null ? null : _import,
          icon: const Icon(Icons.add),
          label: Text(_busy ? strings.importing : strings.import),
        ),
      ],
    );
  }
}
