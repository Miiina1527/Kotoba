import 'dart:convert';

import '../../../core/database/kotoba_database.dart';
import '../../resources/domain/cat_exchange.dart';
import 'segment_import_model.dart';

enum ScriptExportFormat {
  txt,
  csv,
  tsv,
  imported,
  xliff,
  photoshopScript,
  clipStudioScript,
}

enum ScriptExportProblem { noContent, missingLanguages, missingTemplate }

class ScriptExportException extends ArgumentError {
  ScriptExportException(this.problem, super.message);
  final ScriptExportProblem problem;
}

class ScriptExportFields {
  const ScriptExportFields({
    this.source = true,
    this.translation = true,
    this.status = false,
  });

  final bool source;
  final bool translation;
  final bool status;

  bool get hasContent => source || translation;
}

String exportSegments(
  List<Segment> segments, {
  required ScriptExportFormat format,
  required ScriptExportFields fields,
  SegmentImportTemplate? template,
  String? sourceLanguage,
  String? targetLanguage,
  String sourceLabel = 'Fuente',
  String translationLabel = 'Traduccion',
  String statusLabel = 'Estado',
  String Function(SegmentColumnRole)? roleLabel,
}) {
  if (format != ScriptExportFormat.xliff && !fields.hasContent) {
    throw ScriptExportException(
      ScriptExportProblem.noContent,
      'Selecciona al menos la fuente o la traduccion.',
    );
  }
  if (format == ScriptExportFormat.xliff) {
    if (sourceLanguage == null || targetLanguage == null) {
      throw ScriptExportException(
        ScriptExportProblem.missingLanguages,
        'XLIFF requiere los idiomas del proyecto.',
      );
    }
    return CatExchange.exportXliff(
      [
        for (final segment in segments)
          CatExchangeUnit(
            source: segment.sourceText,
            target: segment.draftText,
          ),
      ],
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
    );
  }
  if (format == ScriptExportFormat.imported) {
    if (template == null) {
      throw ScriptExportException(
        ScriptExportProblem.missingTemplate,
        'No hay una estructura de importación guardada.',
      );
    }
    return _exportImportedSegments(segments, template, roleLabel);
  }
  if (format == ScriptExportFormat.photoshopScript ||
      format == ScriptExportFormat.clipStudioScript) {
    return _exportArtScript(segments, format);
  }
  final columns = [
    if (fields.source) sourceLabel,
    if (fields.translation) translationLabel,
    if (fields.status) statusLabel,
  ];
  final rows = [
    for (final segment in segments)
      [
        if (fields.source) segment.sourceText,
        if (fields.translation) segment.draftText,
        if (fields.status) segment.status,
      ],
  ];
  if (format == ScriptExportFormat.txt) {
    return [
      for (var index = 0; index < segments.length; index++)
        [
          '#${index + 1}',
          for (var column = 0; column < columns.length; column++)
            '${columns[column]}: ${rows[index][column]}',
        ].join('\n'),
    ].join('\n\n');
  }
  final delimiter = format == ScriptExportFormat.csv ? ',' : '\t';
  String escape(String value) => '"${value.replaceAll('"', '""')}"';
  return [
    columns.map(escape).join(delimiter),
    for (final row in rows) row.map(escape).join(delimiter),
  ].join('\r\n');
}

String _exportImportedSegments(
  List<Segment> segments,
  SegmentImportTemplate template,
  String Function(SegmentColumnRole)? roleLabel,
) {
  final headers = [
    for (var index = 0; index < template.roles.length; index++)
      template.headers[index].isEmpty
          ? (roleLabel?.call(template.roles[index]) ??
                template.roles[index].label)
          : template.headers[index],
  ];
  final rows = [
    for (final segment in segments)
      [
        for (var column = 0; column < template.roles.length; column++)
          _valueForRole(segment, template.roles[column], column),
      ],
  ];
  String escape(String value) {
    if (!value.contains(template.delimiter) &&
        !value.contains('"') &&
        !value.contains('\n') &&
        !value.contains('\r')) {
      return value;
    }
    return '"${value.replaceAll('"', '""')}"';
  }

  return [
    if (template.hasHeader) headers.map(escape).join(template.delimiter),
    for (final row in rows) row.map(escape).join(template.delimiter),
  ].join('\r\n');
}

String _valueForRole(Segment segment, SegmentColumnRole role, int column) {
  final metadata = _metadata(segment);
  final imported = metadata['importedColumns'];
  switch (role) {
    case SegmentColumnRole.source:
      return segment.sourceText;
    case SegmentColumnRole.translation:
      return segment.draftText;
    case SegmentColumnRole.volume:
      return _metadataValue(metadata['volume']);
    case SegmentColumnRole.chapter:
      return _metadataValue(metadata['chapter']);
    case SegmentColumnRole.page:
      return _metadataValue(metadata['page']);
    case SegmentColumnRole.bubble:
      return _metadataValue(metadata['bubble']);
    case SegmentColumnRole.x:
    case SegmentColumnRole.y:
    case SegmentColumnRole.width:
    case SegmentColumnRole.height:
      final box = metadata['ocr'];
      final key = switch (role) {
        SegmentColumnRole.x => 'x',
        SegmentColumnRole.y => 'y',
        SegmentColumnRole.width => 'width',
        SegmentColumnRole.height => 'height',
        _ => '',
      };
      return box is Map ? _metadataValue(box[key]) : '';
    case SegmentColumnRole.ignored:
    case SegmentColumnRole.proposal:
    case SegmentColumnRole.note:
    case SegmentColumnRole.character:
      return imported is List && column < imported.length
          ? _metadataValue(imported[column])
          : '';
  }
}

String _metadataValue(Object? value) {
  if (value == null) return '';
  if (value is List) return value.map(_metadataValue).join(' | ');
  if (value is Map) return value.toString();
  return value.toString();
}

Map<String, dynamic> _metadata(Segment segment) {
  try {
    final metadata = jsonDecode(segment.metadata);
    return metadata is Map<String, dynamic> ? metadata : const {};
  } on FormatException {
    return const {};
  }
}

String _exportArtScript(List<Segment> segments, ScriptExportFormat format) {
  final columns = format == ScriptExportFormat.photoshopScript
      ? const ['Page', 'Text', 'Translation', 'X', 'Y', 'Width', 'Height']
      : const [
          'Page',
          'Source',
          'Translation',
          'Character',
          'X',
          'Y',
          'Width',
          'Height',
        ];
  final rows = [
    for (final segment in segments)
      () {
        final metadata = _metadata(segment);
        final box = metadata['ocr'] is Map
            ? metadata['ocr'] as Map
            : const <Object?, Object?>{};
        final location = [
          _metadataValue(metadata['page']),
          segment.sourceText,
          segment.draftText,
          if (format == ScriptExportFormat.clipStudioScript)
            _metadataValue(metadata['character']),
          _metadataValue(box['x']),
          _metadataValue(box['y']),
          _metadataValue(box['width']),
          _metadataValue(box['height']),
        ];
        return location;
      }(),
  ];
  String escape(String value) =>
      value.replaceAll('\t', ' ').replaceAll(RegExp(r'[\r\n]+'), ' ');
  return [
    columns.join('\t'),
    for (final row in rows) row.map(escape).join('\t'),
  ].join('\r\n');
}
