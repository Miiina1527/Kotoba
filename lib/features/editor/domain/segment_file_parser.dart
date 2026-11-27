import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:excel_community/excel_community.dart';

import '../../resources/domain/cat_exchange.dart';
import 'segment_file_problem.dart';

enum SegmentFileWarningKind {
  unevenColumns,
  invalidUtf8,
  textAfterQuote,
  unclosedQuote,
  rowColumns,
  sourceLanguage,
  targetLanguage,
  duplicates,
  conflicts,
  catExchange,
}

class SegmentFileWarning {
  const SegmentFileWarning(
    this.kind, {
    this.row,
    this.columns,
    this.expectedColumns,
    this.count,
    this.fileLanguage,
    this.projectLanguage,
    this.catWarning,
  });

  final SegmentFileWarningKind kind;
  final int? row;
  final int? columns;
  final int? expectedColumns;
  final int? count;
  final String? fileLanguage;
  final String? projectLanguage;
  final CatExchangeWarning? catWarning;

  String get description => switch (kind) {
    SegmentFileWarningKind.unevenColumns =>
      'Hay filas con distinto numero de columnas; se completaran durante la vista previa.',
    SegmentFileWarningKind.invalidUtf8 =>
      'Se encontraron caracteres que no pudieron decodificarse como UTF-8.',
    SegmentFileWarningKind.textAfterQuote =>
      'Se encontro texto despues de cerrar una celda entre comillas.',
    SegmentFileWarningKind.unclosedQuote =>
      'Hay una comilla sin cerrar; el resto del archivo se importara como parte de esa celda.',
    SegmentFileWarningKind.rowColumns =>
      'La fila $row tiene $columns columnas; se completara hasta $expectedColumns.',
    SegmentFileWarningKind.sourceLanguage =>
      'El idioma fuente XLIFF ($fileLanguage) no coincide con el proyecto ($projectLanguage).',
    SegmentFileWarningKind.targetLanguage =>
      'El idioma destino XLIFF ($fileLanguage) no coincide con el proyecto ($projectLanguage).',
    SegmentFileWarningKind.duplicates =>
      'Pares exactos duplicados en el archivo: $count.',
    SegmentFileWarningKind.conflicts =>
      'Conflictos de traducción detectados: $count; se conservarán las variantes.',
    SegmentFileWarningKind.catExchange => catWarning!.description,
  };
}

class SegmentFileData {
  const SegmentFileData({
    required this.rows,
    required this.columnCount,
    required this.isPlainText,
    this.issues = const [],
    this.sheetName,
    this.sheetNames = const [],
    this.totalRows,
    this.hasMoreRows = false,
  });

  final List<List<String>> rows;
  final int columnCount;
  final bool isPlainText;
  final List<SegmentFileWarning> issues;
  List<String> get warnings => [for (final issue in issues) issue.description];
  final String? sheetName;
  final List<String> sheetNames;
  final int? totalRows;
  final bool hasMoreRows;
}

class SegmentFileParser {
  static const maxColumns = 128;
  static const maxRows = 25000;
  static const previewRowLimit = 5;

  static bool _sameLanguage(String left, String right) {
    final normalizedLeft = left.trim().toLowerCase();
    final normalizedRight = right.trim().toLowerCase();
    return normalizedLeft == normalizedRight ||
        normalizedLeft.split('-').first == normalizedRight.split('-').first;
  }

  static Future<SegmentFileData> previewFile(
    String fileName,
    String path, {
    int previewRows = previewRowLimit,
  }) async {
    final extension = fileName.toLowerCase().split('.').last;
    if (extension == 'txt') {
      final rows = <List<String>>[];
      var totalRows = 0;
      await for (final line
          in File(path)
              .openRead()
              .transform(const Utf8Decoder(allowMalformed: true))
              .transform(const LineSplitter())) {
        final cleanLine = totalRows == 0
            ? line.replaceFirst('\uFEFF', '')
            : line;
        if (cleanLine.trim().isEmpty) continue;
        totalRows++;
        if (totalRows > maxRows) {
          throw SegmentFileException(
            SegmentFileProblemKind.fileRows,
            'El archivo supera el maximo de $maxRows filas.',
            value: maxRows,
          );
        }
        if (rows.length < previewRows) rows.add([cleanLine]);
      }
      return SegmentFileData(
        rows: rows,
        columnCount: 1,
        isPlainText: true,
        totalRows: totalRows,
        hasMoreRows: totalRows > rows.length,
      );
    }

    final delimiter = extension == 'tsv' ? '\t' : ',';
    final issues = <SegmentFileWarning>[];
    final rows = <List<String>>[];
    var totalRows = 0;
    var columnCount = 0;
    int? firstColumnCount;
    await for (final row in streamDelimited(
      File(path).openRead(),
      delimiter,
      issues: issues,
    )) {
      totalRows++;
      firstColumnCount ??= row.length;
      if (row.length != firstColumnCount) {
        if (!issues.any(
          (issue) => issue.kind == SegmentFileWarningKind.unevenColumns,
        )) {
          issues.add(
            const SegmentFileWarning(SegmentFileWarningKind.unevenColumns),
          );
        }
      }
      columnCount = row.length > columnCount ? row.length : columnCount;
      if (rows.length < previewRows + 1) rows.add(row);
    }
    final normalizedRows = rows
        .map(
          (row) => row.length == columnCount
              ? row
              : [...row, ...List.filled(columnCount - row.length, '')],
        )
        .toList(growable: false);
    return SegmentFileData(
      rows: normalizedRows,
      columnCount: columnCount,
      isPlainText: false,
      issues: _uniqueWarnings(issues),
      totalRows: totalRows,
      hasMoreRows: totalRows > normalizedRows.length,
    );
  }

  static Stream<List<String>> streamFileRows(
    String fileName,
    String path,
  ) async* {
    final extension = fileName.toLowerCase().split('.').last;
    if (extension == 'txt') {
      var rowCount = 0;
      await for (final line
          in File(path)
              .openRead()
              .transform(const Utf8Decoder(allowMalformed: true))
              .transform(const LineSplitter())) {
        final cleanLine = rowCount == 0
            ? line.replaceFirst('\uFEFF', '')
            : line;
        if (cleanLine.trim().isEmpty) continue;
        rowCount++;
        if (rowCount > maxRows) {
          throw SegmentFileException(
            SegmentFileProblemKind.fileRows,
            'El archivo supera el maximo de $maxRows filas.',
            value: maxRows,
          );
        }
        yield [cleanLine];
      }
      return;
    }
    final delimiter = extension == 'tsv' ? '\t' : ',';
    yield* streamDelimited(File(path).openRead(), delimiter);
  }

  static Stream<List<String>> streamDelimited(
    Stream<List<int>> bytes,
    String delimiter, {
    List<String>? warnings,
    List<SegmentFileWarning>? issues,
  }) async* {
    var row = <String>[];
    final field = StringBuffer();
    var inQuotes = false;
    var afterQuote = false;
    var atFieldStart = true;
    var rowCount = 0;
    var isFirstChar = true;
    var warnedAboutEncoding = false;

    void warn(SegmentFileWarning issue) {
      warnings?.add(issue.description);
      issues?.add(issue);
    }

    void endField() {
      row.add(field.toString());
      field.clear();
      atFieldStart = true;
      afterQuote = false;
      if (row.length > maxColumns) {
        throw SegmentFileException(
          SegmentFileProblemKind.fileColumns,
          'El archivo supera el maximo de $maxColumns columnas.',
          value: maxColumns,
        );
      }
    }

    List<String>? endRow() {
      endField();
      if (!row.any((value) => value.trim().isNotEmpty)) {
        row = <String>[];
        return null;
      }
      final completed = row;
      row = <String>[];
      rowCount++;
      if (rowCount > maxRows) {
        throw SegmentFileException(
          SegmentFileProblemKind.fileRows,
          'El archivo supera el maximo de $maxRows filas.',
          value: maxRows,
        );
      }
      return completed;
    }

    final iterator = StreamIterator<String>(
      const Utf8Decoder(allowMalformed: true).bind(bytes),
    );
    var hasChunk = await iterator.moveNext();
    var carry = '';
    while (hasChunk) {
      final chunk = '$carry${iterator.current}';
      hasChunk = await iterator.moveNext();
      final limit = hasChunk ? chunk.length - 1 : chunk.length;
      var consumedCarry = false;
      for (var index = 0; index < limit; index++) {
        final char = chunk[index];
        if (char == '\uFFFD' && !warnedAboutEncoding) {
          warn(const SegmentFileWarning(SegmentFileWarningKind.invalidUtf8));
          warnedAboutEncoding = true;
        }
        if (isFirstChar) {
          isFirstChar = false;
          if (char == '\uFEFF') continue;
        }
        if (inQuotes) {
          if (char == '"') {
            if (index + 1 < chunk.length && chunk[index + 1] == '"') {
              field.write('"');
              index++;
              consumedCarry = hasChunk && index == chunk.length - 1;
            } else {
              inQuotes = false;
              afterQuote = true;
            }
          } else {
            field.write(char);
          }
          continue;
        }

        if (char == '"' && atFieldStart) {
          inQuotes = true;
          atFieldStart = false;
        } else if (char == delimiter) {
          endField();
        } else if (char == '\n' || char == '\r') {
          if (char == '\r' &&
              index + 1 < chunk.length &&
              chunk[index + 1] == '\n') {
            index++;
            consumedCarry = hasChunk && index == chunk.length - 1;
          }
          final completed = endRow();
          if (completed != null) yield completed;
        } else {
          if (afterQuote && char.trim().isNotEmpty) {
            warn(
              const SegmentFileWarning(SegmentFileWarningKind.textAfterQuote),
            );
            afterQuote = false;
          }
          field.write(char);
          atFieldStart = false;
        }
      }
      carry = hasChunk && !consumedCarry ? chunk.substring(limit) : '';
    }
    if (inQuotes) {
      warn(const SegmentFileWarning(SegmentFileWarningKind.unclosedQuote));
    }
    if (field.isNotEmpty || row.isNotEmpty) {
      final completed = endRow();
      if (completed != null) yield completed;
    }
  }

  static SegmentFileData parse(
    String fileName,
    String input, {
    String? sourceLanguage,
    String? targetLanguage,
  }) {
    final text = input.startsWith('\uFEFF') ? input.substring(1) : input;
    final extension = fileName.toLowerCase().split('.').last;
    if (extension == 'xlf' || extension == 'xliff') {
      final exchange = CatExchange.parse(
        text,
        CatExchangeFormat.xliff,
        sourceLanguage: sourceLanguage,
        targetLanguage: targetLanguage,
      );
      if (exchange.units.length > maxRows) {
        throw SegmentFileException(
          SegmentFileProblemKind.fileUnits,
          'El archivo supera el maximo de $maxRows unidades.',
          value: maxRows,
        );
      }
      final issues = [
        for (final issue in exchange.issues)
          SegmentFileWarning(
            SegmentFileWarningKind.catExchange,
            catWarning: issue,
          ),
      ];
      if (sourceLanguage != null &&
          exchange.sourceLanguage != null &&
          !_sameLanguage(exchange.sourceLanguage!, sourceLanguage)) {
        issues.add(
          SegmentFileWarning(
            SegmentFileWarningKind.sourceLanguage,
            fileLanguage: exchange.sourceLanguage,
            projectLanguage: sourceLanguage,
          ),
        );
      }
      if (targetLanguage != null &&
          exchange.targetLanguage != null &&
          !_sameLanguage(exchange.targetLanguage!, targetLanguage)) {
        issues.add(
          SegmentFileWarning(
            SegmentFileWarningKind.targetLanguage,
            fileLanguage: exchange.targetLanguage,
            projectLanguage: targetLanguage,
          ),
        );
      }
      return SegmentFileData(
        rows: [
          const ['source', 'translation'],
          for (final unit in exchange.units) [unit.source, unit.target],
        ],
        columnCount: 2,
        isPlainText: false,
        issues: [
          ...issues,
          if (exchange.duplicateCount > 0)
            SegmentFileWarning(
              SegmentFileWarningKind.duplicates,
              count: exchange.duplicateCount,
            ),
          if (exchange.conflictCount > 0)
            SegmentFileWarning(
              SegmentFileWarningKind.conflicts,
              count: exchange.conflictCount,
            ),
        ],
        totalRows: exchange.units.length + 1,
      );
    }
    if (extension == 'txt') {
      final rows = text
          .split(RegExp(r'\r\n|\n|\r'))
          .where((line) => line.trim().isNotEmpty)
          .map((line) => [line])
          .toList(growable: false);
      if (rows.length > maxRows) {
        throw SegmentFileException(
          SegmentFileProblemKind.fileRows,
          'El archivo supera el maximo de $maxRows filas.',
          value: maxRows,
        );
      }
      return SegmentFileData(
        rows: rows,
        columnCount: 1,
        isPlainText: true,
        totalRows: rows.length,
      );
    }

    final delimiter = extension == 'tsv' ? '\t' : ',';
    final parsed = _parseDelimited(text, delimiter);
    if (parsed.rows.length > maxRows) {
      throw SegmentFileException(
        SegmentFileProblemKind.fileRows,
        'El archivo supera el maximo de $maxRows filas.',
        value: maxRows,
      );
    }
    return SegmentFileData(
      rows: parsed.rows,
      columnCount: parsed.columnCount,
      isPlainText: false,
      issues: parsed.issues,
      totalRows: parsed.rows.length,
    );
  }

  static SegmentFileData parseWorkbook(
    String fileName,
    List<int> bytes, {
    String? sheetName,
  }) {
    final extension = fileName.toLowerCase().split('.').last;
    if (extension != 'xlsx' && extension != 'xls') {
      throw SegmentFileException(
        SegmentFileProblemKind.unsupportedSpreadsheet,
        'Formato de hoja de cálculo no admitido: .$extension',
        value: extension,
      );
    }
    final workbook = Excel.decodeBytes(bytes);
    final sheetNames = workbook.tables.keys.toList(growable: false);
    if (sheetNames.isEmpty) {
      throw const SegmentFileException(
        SegmentFileProblemKind.noSheets,
        'El libro no contiene hojas de cálculo.',
      );
    }
    final selectedSheet = sheetName ?? sheetNames.first;
    if (!workbook.tables.containsKey(selectedSheet)) {
      throw SegmentFileException(
        SegmentFileProblemKind.missingSheet,
        'No se encontró la hoja "$selectedSheet".',
        value: selectedSheet,
      );
    }
    final sheet = workbook[selectedSheet];
    if (sheet.maxRows > maxRows) {
      throw SegmentFileException(
        SegmentFileProblemKind.sheetRows,
        'La hoja supera el máximo de $maxRows filas.',
        value: maxRows,
      );
    }
    if (sheet.maxColumns > maxColumns) {
      throw SegmentFileException(
        SegmentFileProblemKind.sheetColumns,
        'La hoja supera el máximo de $maxColumns columnas.',
        value: maxColumns,
      );
    }
    final rows = sheet.rows
        .map(
          (row) => row
              .map((cell) => cell?.displayText ?? '')
              .toList(growable: false),
        )
        .where((row) => row.any((value) => value.trim().isNotEmpty))
        .toList(growable: false);
    final columnCount = rows.fold<int>(
      0,
      (count, row) => row.length > count ? row.length : count,
    );
    final normalizedRows = rows
        .map(
          (row) => row.length == columnCount
              ? row
              : [...row, ...List.filled(columnCount - row.length, '')],
        )
        .toList(growable: false);
    return SegmentFileData(
      rows: normalizedRows,
      columnCount: columnCount,
      isPlainText: false,
      sheetName: selectedSheet,
      sheetNames: sheetNames,
      totalRows: normalizedRows.length,
    );
  }

  static List<SegmentFileWarning> _uniqueWarnings(
    List<SegmentFileWarning> issues,
  ) {
    final seen =
        <
          (
            SegmentFileWarningKind,
            int?,
            int?,
            int?,
            int?,
            String?,
            String?,
            CatExchangeWarning?,
          )
        >{};
    return issues
        .where(
          (issue) => seen.add((
            issue.kind,
            issue.row,
            issue.columns,
            issue.expectedColumns,
            issue.count,
            issue.fileLanguage,
            issue.projectLanguage,
            issue.catWarning,
          )),
        )
        .toList();
  }

  static ({
    List<List<String>> rows,
    int columnCount,
    List<SegmentFileWarning> issues,
  })
  _parseDelimited(String text, String delimiter) {
    final rows = <List<String>>[];
    final issues = <SegmentFileWarning>[];
    final row = <String>[];
    final field = StringBuffer();
    var inQuotes = false;
    var afterQuote = false;
    var atFieldStart = true;

    void endField() {
      row.add(field.toString());
      field.clear();
      atFieldStart = true;
      afterQuote = false;
      if (row.length > maxColumns) {
        throw SegmentFileException(
          SegmentFileProblemKind.fileColumns,
          'El archivo supera el maximo de $maxColumns columnas.',
          value: maxColumns,
        );
      }
    }

    void endRow() {
      endField();
      if (row.any((value) => value.trim().isNotEmpty)) {
        rows.add(List<String>.of(row));
      }
      row.clear();
    }

    for (var index = 0; index < text.length; index++) {
      final char = text[index];
      if (inQuotes) {
        if (char == '"') {
          if (index + 1 < text.length && text[index + 1] == '"') {
            field.write('"');
            index++;
          } else {
            inQuotes = false;
            afterQuote = true;
          }
        } else {
          field.write(char);
        }
        continue;
      }

      if (char == '"' && atFieldStart) {
        inQuotes = true;
        atFieldStart = false;
      } else if (char == delimiter) {
        endField();
      } else if (char == '\n' || char == '\r') {
        if (char == '\r' &&
            index + 1 < text.length &&
            text[index + 1] == '\n') {
          index++;
        }
        endRow();
      } else {
        if (afterQuote && char.trim().isNotEmpty) {
          issues.add(
            const SegmentFileWarning(SegmentFileWarningKind.textAfterQuote),
          );
          afterQuote = false;
        }
        field.write(char);
        atFieldStart = false;
      }
    }
    if (inQuotes) {
      issues.add(
        const SegmentFileWarning(SegmentFileWarningKind.unclosedQuote),
      );
    }
    if (field.isNotEmpty || row.isNotEmpty) {
      endRow();
    }

    final columnCount = rows.fold<int>(
      0,
      (count, current) => current.length > count ? current.length : count,
    );
    for (var index = 0; index < rows.length; index++) {
      if (rows[index].length != columnCount) {
        issues.add(
          SegmentFileWarning(
            SegmentFileWarningKind.rowColumns,
            row: index + 1,
            columns: rows[index].length,
            expectedColumns: columnCount,
          ),
        );
        rows[index] = [
          ...rows[index],
          ...List.filled(columnCount - rows[index].length, ''),
        ];
      }
    }
    return (
      rows: rows,
      columnCount: columnCount,
      issues: _uniqueWarnings(issues),
    );
  }
}
