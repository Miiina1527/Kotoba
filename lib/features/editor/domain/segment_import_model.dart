import 'dart:convert';

class SegmentImportCancelled implements Exception {
  const SegmentImportCancelled();

  @override
  String toString() => 'La importación se canceló y no se guardaron cambios.';
}

enum SegmentTemplateProblem { invalid, incomplete }

class SegmentTemplateException extends FormatException {
  const SegmentTemplateException(this.problem, super.message);
  final SegmentTemplateProblem problem;
}

enum SegmentColumnRole {
  ignored,
  source,
  translation,
  volume,
  chapter,
  page,
  bubble,
  proposal,
  note,
  character,
  x,
  y,
  width,
  height;

  String get label => switch (this) {
    ignored => 'Ignorar',
    source => 'Texto de origen',
    translation => 'Traducción actual',
    volume => 'Tomo',
    chapter => 'Capítulo',
    page => 'Página',
    bubble => 'Globo',
    proposal => 'Propuesta',
    note => 'Nota',
    character => 'Personaje',
    x => 'Coordenada X',
    y => 'Coordenada Y',
    width => 'Ancho OCR',
    height => 'Alto OCR',
  };

  static SegmentColumnRole infer(String header) {
    final normalized = header.toLowerCase().trim().replaceAll(
      RegExp(r'[\s_-]+'),
      '',
    );
    final ascii = normalized
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ñ', 'n');
    if (ascii.startsWith('propuesta') ||
        ascii.startsWith('proposal') ||
        ascii.startsWith('suggestion') ||
        ascii.startsWith('traduccionoficial') ||
        ascii.startsWith('officialtranslation')) {
      return proposal;
    }
    if (ascii.startsWith('nota') ||
        ascii.startsWith('note') ||
        ascii.startsWith('observacion') ||
        ascii.startsWith('comment')) {
      return note;
    }
    return switch (ascii) {
      'source' ||
      'sourcetext' ||
      'original' ||
      'origen' ||
      'fuente' ||
      'japones' ||
      'japanese' ||
      'nihongo' ||
      'textojapones' ||
      'japanesetext' => source,
      'translation' ||
      'target' ||
      'targettext' ||
      'traduccion' ||
      'traduccionfinal' ||
      'traducciondefinitiva' ||
      'finaltranslation' ||
      'translationfinal' ||
      'draft' => translation,
      'volume' || 'tomo' || 'volumen' => volume,
      'chapter' || 'capitulo' => chapter,
      'page' || 'pagina' || 'pagenumber' || 'page_number' => page,
      'bubble' || 'balloon' || 'globo' => bubble,
      'character' || 'personaje' => character,
      'x' || 'left' => x,
      'y' || 'top' => y,
      'w' || 'width' || 'ancho' => width,
      'h' || 'height' || 'alto' => height,
      _ => ignored,
    };
  }
}

class SegmentImportTemplate {
  const SegmentImportTemplate({
    required this.headers,
    required this.roles,
    required this.hasHeader,
    required this.delimiter,
  });

  final List<String> headers;
  final List<SegmentColumnRole> roles;
  final bool hasHeader;
  final String delimiter;

  String encode() => jsonEncode({
    'headers': headers,
    'roles': roles.map((role) => role.name).toList(),
    'hasHeader': hasHeader,
    'delimiter': delimiter,
  });

  static SegmentImportTemplate? decode(String? value) {
    if (value == null || value.isEmpty) return null;
    final decoded = jsonDecode(value);
    if (decoded is! Map<String, dynamic>) {
      throw const SegmentTemplateException(
        SegmentTemplateProblem.invalid,
        'La plantilla de importación no es válida.',
      );
    }
    final headers = decoded['headers'];
    final roles = decoded['roles'];
    final delimiter = decoded['delimiter'];
    if (headers is! List ||
        roles is! List ||
        delimiter is! String ||
        headers.any((value) => value is! String) ||
        roles.any((value) => value is! String) ||
        headers.length != roles.length ||
        (delimiter != ',' && delimiter != '\t')) {
      throw const SegmentTemplateException(
        SegmentTemplateProblem.incomplete,
        'La plantilla de importación está incompleta.',
      );
    }
    return SegmentImportTemplate(
      headers: headers.cast<String>(),
      roles: roles.map((role) {
        return SegmentColumnRole.values.firstWhere(
          (item) => item.name == role,
          orElse: () => SegmentColumnRole.ignored,
        );
      }).toList(),
      hasHeader: decoded['hasHeader'] == true,
      delimiter: delimiter,
    );
  }
}
