import 'dart:convert';
import 'dart:typed_data';

import 'package:xml/xml.dart';

enum CatExchangeFormat { tmx, tbx, xliff }

class CatExchangeEmptyException extends FormatException {
  CatExchangeEmptyException(this.format)
    : super(
        'El archivo ${format.name.toUpperCase()} no tiene unidades bilingües utilizables.',
      );
  final CatExchangeFormat format;
}

enum CatExchangeWarning {
  tmxMetadata,
  tmxInline,
  tbxMetadata,
  xliffMetadata;

  String get description => switch (this) {
    tmxMetadata =>
      'TMX: se importan texto fuente y traducción; propiedades, '
          'contextos y estados de otros CAT no se conservan.',
    tmxInline =>
      'TMX: se detectaron etiquetas inline. No se conservan ni se protegen; '
          'sus códigos internos pueden aparecer como texto. No uses esta '
          'importación si necesitas recuperar el formato o las etiquetas.',
    tbxMetadata =>
      'TBX: solo se importan primer término por idioma y notas; '
          'identificadores, contextos y demás propiedades se descartan.',
    xliffMetadata =>
      'XLIFF: se conservan fuente y traducción; notas, estados, '
          'segmentación avanzada y etiquetas inline no se importan. '
          'Los códigos internos de las etiquetas pueden aparecer como texto. '
          'No uses esta importación si necesitas recuperar el formato o las etiquetas.',
  };
}

class CatExchangeUnit {
  const CatExchangeUnit({
    required this.source,
    required this.target,
    this.note,
  });

  final String source;
  final String target;
  final String? note;
}

class CatExchangeDocument {
  const CatExchangeDocument({
    required this.format,
    required this.units,
    this.sourceLanguage,
    this.targetLanguage,
    this.issues = const [],
    this.duplicateCount = 0,
    this.conflictCount = 0,
  });

  final CatExchangeFormat format;
  final List<CatExchangeUnit> units;
  final String? sourceLanguage;
  final String? targetLanguage;
  final List<CatExchangeWarning> issues;
  List<String> get warnings => [for (final issue in issues) issue.description];
  final int duplicateCount;
  final int conflictCount;

  bool get hasWarnings =>
      warnings.isNotEmpty || duplicateCount > 0 || conflictCount > 0;
}

class CatExchange {
  static const _xmlNamespace = 'http://www.w3.org/XML/1998/namespace';

  static String decodeTmxBytes(Uint8List bytes) {
    if (bytes.length < 2) return utf8.decode(bytes);
    final littleEndian =
        (bytes[0] == 0xff && bytes[1] == 0xfe) ||
        (bytes[0] == 0x3c && bytes[1] == 0);
    final bigEndian =
        (bytes[0] == 0xfe && bytes[1] == 0xff) ||
        (bytes[0] == 0 && bytes[1] == 0x3c);
    if (!littleEndian && !bigEndian) return utf8.decode(bytes);
    if (bytes.length.isOdd) throw const FormatException('UTF-16 incompleto');
    final hasBom = bytes[0] == 0xff || bytes[0] == 0xfe;
    final units = <int>[];
    for (var index = hasBom ? 2 : 0; index < bytes.length; index += 2) {
      units.add(
        littleEndian
            ? bytes[index] | (bytes[index + 1] << 8)
            : (bytes[index] << 8) | bytes[index + 1],
      );
    }
    for (var index = 0; index < units.length; index++) {
      final unit = units[index];
      if (unit >= 0xd800 && unit <= 0xdbff) {
        if (++index >= units.length ||
            units[index] < 0xdc00 ||
            units[index] > 0xdfff) {
          throw const FormatException('UTF-16 inválido');
        }
      } else if (unit >= 0xdc00 && unit <= 0xdfff) {
        throw const FormatException('UTF-16 inválido');
      }
    }
    return String.fromCharCodes(units);
  }

  static CatExchangeDocument parse(
    String content,
    CatExchangeFormat format, {
    String? sourceLanguage,
    String? targetLanguage,
  }) {
    final document = XmlDocument.parse(content);
    final result = switch (format) {
      CatExchangeFormat.tmx => _parseTmx(
        document,
        sourceLanguage: sourceLanguage,
        targetLanguage: targetLanguage,
      ),
      CatExchangeFormat.tbx => _parseTbx(
        document,
        sourceLanguage: sourceLanguage,
        targetLanguage: targetLanguage,
      ),
      CatExchangeFormat.xliff => _parseXliff(document),
    };
    if (result.units.isEmpty) {
      throw CatExchangeEmptyException(format);
    }
    return _withConflictReport(result);
  }

  static String exportTmx(
    Iterable<CatExchangeUnit> units, {
    required String sourceLanguage,
    required String targetLanguage,
  }) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8"');
    builder.element(
      'tmx',
      attributes: {'version': '1.4'},
      nest: () {
        builder.element(
          'header',
          attributes: {
            'creationtool': 'Kotoba',
            'creationtoolversion': '0.1.0',
            'segtype': 'sentence',
            'o-tmf': 'Kotoba',
            'adminlang': sourceLanguage,
            'srclang': sourceLanguage,
            'datatype': 'PlainText',
          },
        );
        builder.element(
          'body',
          nest: () {
            for (final unit in units.where(_isBilingual)) {
              builder.element(
                'tu',
                nest: () {
                  _writeTuv(builder, sourceLanguage, unit.source);
                  _writeTuv(builder, targetLanguage, unit.target);
                },
              );
            }
          },
        );
      },
    );
    return builder.buildDocument().toXmlString(pretty: true);
  }

  static String exportTbx(
    Iterable<CatExchangeUnit> units, {
    required String sourceLanguage,
    required String targetLanguage,
  }) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8"');
    builder.element(
      'martif',
      attributes: {'type': 'TBX-Basic'},
      nest: () {
        builder.element(
          'martifHeader',
          nest: () {
            builder.element(
              'fileDesc',
              nest: () {
                builder.element(
                  'titleStmt',
                  nest: () {
                    builder.element(
                      'title',
                      nest: () => builder.text('Kotoba glossary'),
                    );
                  },
                );
              },
            );
            builder.element(
              'encodingDesc',
              nest: () {
                builder.element(
                  'p',
                  attributes: {'type': 'DCT'},
                  nest: () => builder.text('TBX-Basic'),
                );
              },
            );
          },
        );
        builder.element(
          'text',
          nest: () {
            builder.element(
              'body',
              nest: () {
                for (final unit in units.where(_isBilingual)) {
                  builder.element(
                    'termEntry',
                    nest: () {
                      for (final language in [
                        (sourceLanguage, unit.source),
                        (targetLanguage, unit.target),
                      ]) {
                        builder.element(
                          'langSet',
                          attributes: {'xml:lang': language.$1},
                          nest: () {
                            builder.element(
                              'tig',
                              nest: () {
                                builder.element(
                                  'term',
                                  nest: () => builder.text(language.$2),
                                );
                              },
                            );
                          },
                        );
                      }
                      if (unit.note case final note?
                          when note.trim().isNotEmpty) {
                        builder.element('note', nest: () => builder.text(note));
                      }
                    },
                  );
                }
              },
            );
          },
        );
      },
    );
    return builder.buildDocument().toXmlString(pretty: true);
  }

  static String exportXliff(
    Iterable<CatExchangeUnit> units, {
    required String sourceLanguage,
    required String targetLanguage,
  }) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8"');
    builder.element(
      'xliff',
      attributes: {
        'version': '2.0',
        'srcLang': sourceLanguage,
        'trgLang': targetLanguage,
        'xmlns': 'urn:oasis:names:tc:xliff:document:2.0',
      },
      nest: () {
        builder.element(
          'file',
          attributes: {'id': 'kotoba'},
          nest: () {
            var index = 0;
            for (final unit in units) {
              index++;
              builder.element(
                'unit',
                attributes: {'id': '$index'},
                nest: () {
                  builder.element(
                    'segment',
                    nest: () {
                      builder.element(
                        'source',
                        nest: () => builder.text(unit.source),
                      );
                      builder.element(
                        'target',
                        nest: () => builder.text(unit.target),
                      );
                    },
                  );
                },
              );
            }
          },
        );
      },
    );
    return builder.buildDocument().toXmlString(pretty: true);
  }

  static CatExchangeDocument _parseTmx(
    XmlDocument document, {
    required String? sourceLanguage,
    required String? targetLanguage,
  }) {
    final root = document.rootElement;
    final header = _firstDescendant(root, 'header');
    final declaredSource =
        _attribute(header, 'srclang') ?? sourceLanguage ?? '';
    final units = <CatExchangeUnit>[];
    String? detectedTarget;
    var hasInlineMarkup = false;
    for (final tu in _descendants(root, 'tu')) {
      final variants = <String, String>{};
      for (final tuv in _children(tu, 'tuv')) {
        final language = _attribute(tuv, 'lang') ?? '';
        final seg = _firstDescendant(tuv, 'seg');
        if (language.isNotEmpty && seg != null) {
          if (seg.childElements.isNotEmpty) hasInlineMarkup = true;
          variants[language.toLowerCase()] = seg.innerText.trim();
        }
      }
      final sourceKey = _matchingLanguage(
        variants.keys,
        sourceLanguage ?? declaredSource,
      );
      final chosenSource = sourceKey ?? variants.keys.firstOrNull;
      if (chosenSource == null) continue;
      final targetKey =
          _matchingLanguage(variants.keys, targetLanguage) ??
          variants.keys.where((key) => key != chosenSource).firstOrNull;
      if (targetKey == null) continue;
      detectedTarget ??= targetKey;
      units.add(
        CatExchangeUnit(
          source: variants[chosenSource]!,
          target: variants[targetKey]!,
        ),
      );
    }
    return CatExchangeDocument(
      format: CatExchangeFormat.tmx,
      units: units,
      sourceLanguage: declaredSource.isEmpty ? sourceLanguage : declaredSource,
      targetLanguage: detectedTarget ?? targetLanguage,
      issues: [
        CatExchangeWarning.tmxMetadata,
        if (hasInlineMarkup) CatExchangeWarning.tmxInline,
      ],
    );
  }

  static CatExchangeDocument _parseTbx(
    XmlDocument document, {
    required String? sourceLanguage,
    required String? targetLanguage,
  }) {
    final units = <CatExchangeUnit>[];
    final concepts = [
      ..._descendants(document.rootElement, 'termEntry'),
      ..._descendants(document.rootElement, 'conceptEntry'),
    ];
    for (final concept in concepts) {
      final terms = <String, String>{};
      for (final langSec in [
        ..._descendants(concept, 'langSet'),
        ..._descendants(concept, 'langSec'),
      ]) {
        final language = _attribute(langSec, 'lang') ?? '';
        final term = _firstDescendant(langSec, 'term');
        if (language.isNotEmpty && term != null) {
          terms.putIfAbsent(
            language.toLowerCase(),
            () => term.innerText.trim(),
          );
        }
      }
      final sourceKey =
          _matchingLanguage(terms.keys, sourceLanguage) ??
          terms.keys.firstOrNull;
      final targetKey =
          _matchingLanguage(terms.keys, targetLanguage) ??
          terms.keys.where((key) => key != sourceKey).firstOrNull;
      if (sourceKey == null || targetKey == null) continue;
      final note = _firstDescendant(concept, 'note')?.innerText.trim();
      units.add(
        CatExchangeUnit(
          source: terms[sourceKey]!,
          target: terms[targetKey]!,
          note: note?.isEmpty == true ? null : note,
        ),
      );
    }
    return CatExchangeDocument(
      format: CatExchangeFormat.tbx,
      units: units,
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
      issues: const [CatExchangeWarning.tbxMetadata],
    );
  }

  static CatExchangeDocument _parseXliff(XmlDocument document) {
    final root = document.rootElement;
    final version = _attribute(root, 'version') ?? '';
    final sourceLanguage =
        _attribute(root, 'srcLang') ?? _attribute(root, 'source-language');
    final targetLanguage =
        _attribute(root, 'trgLang') ?? _attribute(root, 'target-language');
    final units = <CatExchangeUnit>[];
    if (version.startsWith('2')) {
      for (final segment in _descendants(root, 'segment')) {
        final source = _firstChild(segment, 'source');
        final target = _firstChild(segment, 'target');
        if (source != null) {
          units.add(
            CatExchangeUnit(
              source: source.innerText.trim(),
              target: target?.innerText.trim() ?? '',
            ),
          );
        }
      }
    } else {
      for (final unit in _descendants(root, 'trans-unit')) {
        final source = _firstChild(unit, 'source');
        final target = _firstChild(unit, 'target');
        if (source != null) {
          units.add(
            CatExchangeUnit(
              source: source.innerText.trim(),
              target: target?.innerText.trim() ?? '',
            ),
          );
        }
      }
    }
    return CatExchangeDocument(
      format: CatExchangeFormat.xliff,
      units: units,
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
      issues: const [CatExchangeWarning.xliffMetadata],
    );
  }

  static CatExchangeDocument _withConflictReport(CatExchangeDocument document) {
    final seenPairs = <String>{};
    final targetsBySource = <String, Set<String>>{};
    var duplicates = 0;
    for (final unit in document.units) {
      final source = _normalize(unit.source);
      final target = _normalize(unit.target);
      if (source.isEmpty || target.isEmpty) continue;
      if (!seenPairs.add('$source\u0000$target')) duplicates++;
      targetsBySource.putIfAbsent(source, () => <String>{}).add(target);
    }
    final conflicts = targetsBySource.values
        .where((targets) => targets.length > 1)
        .length;
    return CatExchangeDocument(
      format: document.format,
      units: document.units,
      sourceLanguage: document.sourceLanguage,
      targetLanguage: document.targetLanguage,
      issues: document.issues,
      duplicateCount: duplicates,
      conflictCount: conflicts,
    );
  }

  static void _writeTuv(XmlBuilder builder, String language, String value) {
    builder.element(
      'tuv',
      attributes: {'xml:lang': language},
      nest: () {
        builder.element('seg', nest: () => builder.text(value));
      },
    );
  }

  static bool _isBilingual(CatExchangeUnit unit) =>
      unit.source.trim().isNotEmpty && unit.target.trim().isNotEmpty;

  static String _normalize(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  static String? _matchingLanguage(Iterable<String> languages, String? wanted) {
    if (wanted == null || wanted.trim().isEmpty) return null;
    final normalized = wanted.trim().toLowerCase();
    return languages
        .where(
          (language) =>
              language == normalized ||
              language.split('-').first == normalized.split('-').first,
        )
        .firstOrNull;
  }

  static String? _attribute(XmlElement? element, String name) {
    if (element == null) return null;
    return element.getAttribute(name) ??
        (name == 'lang'
            ? element.getAttribute('lang', namespaceUri: _xmlNamespace)
            : null);
  }

  static Iterable<XmlElement> _descendants(XmlElement root, String name) =>
      root.descendantElements.where((element) => element.localName == name);

  static XmlElement? _firstDescendant(XmlElement root, String name) =>
      _descendants(root, name).firstOrNull;

  static XmlElement? _firstChild(XmlElement root, String name) => root.children
      .whereType<XmlElement>()
      .where((element) => element.localName == name)
      .firstOrNull;

  static Iterable<XmlElement> _children(XmlElement root, String name) => root
      .children
      .whereType<XmlElement>()
      .where((element) => element.localName == name);
}
