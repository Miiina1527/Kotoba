import 'package:xml/xml.dart';

import 'xliff_problem.dart';

enum XliffValidationErrorKind {
  protectedContent,
  invalidMarker,
  identifierTooLong,
  unknownTag,
  incorrectClosing,
  duplicateTag,
  duplicatePair,
  incorrectPairClosing,
  unclosedTag,
  missingTags,
}

class XliffValidationException extends FormatException {
  XliffValidationException(this.kind, {this.value, this.segment})
    : super(
        '${segment == null ? '' : 'Segmento $segment: '}${switch (kind) {
          XliffValidationErrorKind.protectedContent => 'El contenido protegido del tag $value no se puede modificar.',
          XliffValidationErrorKind.invalidMarker => 'Marcador de tag inválido.',
          XliffValidationErrorKind.identifierTooLong => 'El identificador del tag es demasiado largo.',
          XliffValidationErrorKind.unknownTag => 'Tag desconocido: $value.',
          XliffValidationErrorKind.incorrectClosing => 'Cierre de tag incorrecto: $value.',
          XliffValidationErrorKind.duplicateTag => 'Tag duplicado: $value.',
          XliffValidationErrorKind.duplicatePair => 'Par de tags duplicado: $value.',
          XliffValidationErrorKind.incorrectPairClosing => 'Cierre de par incorrecto: $value.',
          XliffValidationErrorKind.unclosedTag => 'Falta cerrar un tag.',
          XliffValidationErrorKind.missingTags => 'Faltan tags del texto original.',
        }}',
      );

  final XliffValidationErrorKind kind;
  final Object? value;
  final int? segment;

  XliffValidationException forSegment(int number) =>
      XliffValidationException(kind, value: value, segment: number);
}

/// A conservative XLIFF editor that retains the original XML structure.
class XliffTaggedDocument {
  XliffTaggedDocument._(
    this._document,
    this.segments,
    this._namespace,
    this._elementName,
    this.sourceLanguage,
    this.targetLanguage,
  );

  final XmlDocument _document;
  final List<XliffTaggedSegment> segments;
  final String _namespace;
  final String _elementName;
  final String? sourceLanguage;
  final String? targetLanguage;

  bool get hasOpaqueSubflows => segments.any(
    (segment) => segment.translatable && segment.hasOpaqueSubflows,
  );

  static const _namespace2 = 'urn:oasis:names:tc:xliff:document:2.0';
  static const _namespace1 = 'urn:oasis:names:tc:xliff:document:1.2';
  static final _marker = RegExp(r'\[\[KOTOBA:(\d+)(:end)?\]\]');
  static const _reserved = '[[KOTOBA:';

  static XliffTaggedDocument parse(String xml) {
    final document = XmlDocument.parse(xml);
    final encoding = document.children
        .whereType<XmlDeclaration>()
        .firstOrNull
        ?.encoding;
    if (encoding != null && encoding.toLowerCase() != 'utf-8') {
      throw const XliffFormatException(
        XliffProblemKind.encoding,
        'El XLIFF debe declarar codificación UTF-8.',
      );
    }
    final root = document.rootElement;
    final version = root.getAttribute('version');
    final isV2 = version == '2.0' && root.namespaceUri == _namespace2;
    final isV1 = version == '1.2' && root.namespaceUri == _namespace1;
    if (root.localName != 'xliff' || (!isV1 && !isV2)) {
      throw const XliffFormatException(
        XliffProblemKind.version,
        'Solo se admiten XLIFF 1.2 y 2.0 con su namespace oficial.',
      );
    }
    final namespace = isV2 ? _namespace2 : _namespace1;
    final elementName = isV2 ? 'segment' : 'trans-unit';
    String? sourceLanguage = root.getAttribute('srcLang');
    String? targetLanguage = root.getAttribute('trgLang');
    if (isV1) {
      final files = root.descendantElements.where(
        (node) => node.namespaceUri == namespace && node.localName == 'file',
      );
      final sourceLanguages = files
          .map((node) => node.getAttribute('source-language'))
          .toSet();
      final targetLanguages = files
          .map((node) => node.getAttribute('target-language'))
          .toSet();
      if (sourceLanguages.length != 1 || targetLanguages.length != 1) {
        throw const XliffFormatException(
          XliffProblemKind.fileLanguages,
          'Los archivos XLIFF deben tener los mismos idiomas.',
        );
      }
      sourceLanguage = sourceLanguages.single;
      targetLanguage = targetLanguages.single;
    }
    final segments = <XliffTaggedSegment>[];
    for (final element in root.descendantElements.where(
      (element) =>
          element.localName == elementName && element.namespaceUri == namespace,
    )) {
      if (isV1 && _children(element, 'seg-source', namespace).isNotEmpty) {
        throw const XliffFormatException(
          XliffProblemKind.segmentedSource,
          'XLIFF 1.2 segmentado con seg-source aún no es compatible.',
        );
      }
      final sources = _children(element, 'source', namespace);
      final targets = _children(element, 'target', namespace);
      if (sources.length != 1 || targets.length > 1) {
        throw const XliffFormatException(
          XliffProblemKind.invalidSegment,
          'Segmento XLIFF con source o target inválido.',
        );
      }
      final segment = XliffTaggedSegment._(
        sources.single,
        targets.firstOrNull,
        namespace,
      );
      segment._initialize();
      segments.add(segment);
    }
    if (segments.isEmpty) {
      throw const XliffFormatException(
        XliffProblemKind.noSegments,
        'El XLIFF no contiene segmentos.',
      );
    }
    return XliffTaggedDocument._(
      document,
      List.unmodifiable(segments),
      namespace,
      elementName,
      sourceLanguage,
      targetLanguage,
    );
  }

  /// Produces a modified copy, keeping unrelated document content and metadata.
  /// Keys are zero-based segment indexes; omitted segments are not changed.
  String export(Map<int, String> translations) {
    final copy = _document.copy();
    final copySegments = copy.rootElement.descendantElements
        .where(
          (element) =>
              element.localName == _elementName &&
              element.namespaceUri == _namespace,
        )
        .toList();
    for (final entry in translations.entries) {
      if (entry.key < 0 || entry.key >= segments.length) {
        throw RangeError.index(entry.key, segments);
      }
      final segment = segments[entry.key];
      if (!segment.translatable) {
        throw const XliffFormatException(
          XliffProblemKind.nonTranslatable,
          'El segmento está marcado como no traducible.',
        );
      }
      segment.validate(entry.value);
      final children = segment._buildTarget(entry.value);
      final copySegment = copySegments[entry.key];
      if (_namespace == _namespace2 && entry.value != segment.target) {
        copySegment.setAttribute('state', 'initial');
        copySegment.removeAttribute('subState');
      }
      final targets = _children(copySegment, 'target', _namespace);
      late final XmlElement target;
      if (targets.isEmpty) {
        final source = _children(copySegment, 'source', _namespace).single;
        target = XmlElement(
          XmlName.parts('target', prefix: source.name.prefix),
          source.attributes
              .where(
                (attribute) =>
                    attribute.name.qualified == 'xmlns' ||
                    attribute.name.prefix == 'xmlns',
              )
              .map((attribute) => attribute.copy()),
          children,
          false,
        );
        copySegment.children.insert(
          copySegment.children.indexOf(source) + 1,
          target,
        );
      } else {
        target = targets.single;
        target.children
          ..clear()
          ..addAll(children);
      }
      if (_namespace == _namespace1 && entry.value != segment.target) {
        target.setAttribute('state', 'needs-translation');
        target.removeAttribute('state-qualifier');
      }
    }
    return copy.toXmlString();
  }

  static List<XmlElement> _children(
    XmlElement element,
    String localName,
    String namespace,
  ) => element.childElements
      .where(
        (child) =>
            child.localName == localName && child.namespaceUri == namespace,
      )
      .toList();
}

class XliffTaggedSegment {
  XliffTaggedSegment._(this._source, this._target, this._namespace);

  final XmlElement _source;
  final XmlElement? _target;
  final String _namespace;
  final Map<String, _Tag> _byId = {};
  final Map<int, _Tag> _byNumber = {};
  late final String source;
  late final String target;

  bool get hasOpaqueSubflows {
    bool containsSubflow(XmlElement element) => element.descendantElements.any(
      (child) => child.namespaceUri == _namespace && child.localName == 'sub',
    );
    return containsSubflow(_source) ||
        (_target != null && containsSubflow(_target));
  }

  bool get translatable {
    XmlNode? ancestor = _source;
    while (ancestor != null) {
      if (ancestor is XmlElement &&
          ancestor.getAttribute('translate') == 'no') {
        return false;
      }
      ancestor = ancestor.parent;
    }
    return true;
  }

  List<String> get markers => [
    for (final tag in _byNumber.values) ...[
      tag.open,
      if (tag.paired) tag.close,
    ],
  ];

  void validate(String text) {
    _buildTarget(text);
    if (text == target) return;
    final protected = _byNumber.values
        .where(
          (tag) =>
              tag.sourceTemplate.localName == 'mrk' &&
              (_namespace == XliffTaggedDocument._namespace1
                  ? tag.sourceTemplate.getAttribute('mtype') == 'protected'
                  : tag.sourceTemplate.getAttribute('translate') == 'no'),
        )
        .map((tag) => tag.number)
        .toSet();
    if (protected.isEmpty) return;
    final original = _protectedContents(source, protected);
    final translated = _protectedContents(text, protected);
    for (final number in protected) {
      if (original[number] != translated[number]) {
        throw XliffValidationException(
          XliffValidationErrorKind.protectedContent,
          value: number,
        );
      }
    }
  }

  Map<int, String> _protectedContents(String text, Set<int> protected) {
    final starts = <int, int>{};
    final contents = <int, String>{};
    for (final match in XliffTaggedDocument._marker.allMatches(text)) {
      final number = int.tryParse(match.group(1)!);
      if (number == null || !protected.contains(number)) continue;
      if (match.group(2) == null) {
        starts[number] = match.end;
      } else {
        contents[number] = text.substring(starts[number]!, match.start);
      }
    }
    return contents;
  }

  void _initialize() {
    source = _encode(_source, isSource: true);
    _buildTarget(source);
    target = _target == null ? '' : _encode(_target, isSource: false);
  }

  String _encode(XmlElement element, {required bool isSource}) {
    final output = StringBuffer();
    var anonymousMarkerIndex = 0;
    void visit(Iterable<XmlNode> nodes) {
      for (final node in nodes) {
        if (node is XmlText || node is XmlCDATA) {
          final value = node.value ?? '';
          if (value.contains(XliffTaggedDocument._reserved)) {
            throw const XliffFormatException(
              XliffProblemKind.reservedMarker,
              'El texto contiene un marcador reservado de Kotoba.',
            );
          }
          output.write(value);
        } else if (node is XmlElement) {
          final isV2 = _namespace == XliffTaggedDocument._namespace2;
          final allowed = isV2
              ? const {'ph', 'pc', 'sc', 'ec', 'mrk'}
              : const {'ph', 'g', 'x', 'bpt', 'ept', 'bx', 'ex', 'it', 'mrk'};
          if (node.namespaceUri != _namespace ||
              !allowed.contains(node.localName)) {
            throw XliffFormatException(
              XliffProblemKind.unsupportedInline,
              'Código inline XLIFF no compatible: ${node.name}.',
              value: node.name.toString(),
            );
          }
          if (node.getAttribute('canReorder') case final value?
              when value != 'yes') {
            throw const XliffFormatException(
              XliffProblemKind.canReorder,
              'La restricción canReorder aún no es compatible.',
            );
          }
          final marker = node.localName == 'mrk';
          final id = node.localName == 'ec'
              ? node.getAttribute('startRef')
              : marker && !isV2
              ? node.getAttribute('mid')
              : node.getAttribute('id');
          if (id == null && marker && !isV2) {
            if ((node.getAttribute('mtype') ?? '').isEmpty) {
              throw const XliffFormatException(
                XliffProblemKind.markerNeedsMtype,
                'El tag mrk necesita mtype.',
              );
            }
          } else if (id == null || id.isEmpty) {
            throw const XliffFormatException(
              XliffProblemKind.missingInlineId,
              'Código inline sin identificador.',
            );
          }
          if (marker &&
              (node.getAttribute(isV2 ? 'type' : 'mtype') ?? '').isEmpty) {
            throw XliffFormatException(
              XliffProblemKind.markerNeedsType,
              'El tag mrk necesita ${isV2 ? 'type' : 'mtype'}.',
              value: isV2 ? 'type' : 'mtype',
            );
          }
          if ((node.localName == 'sc' || node.localName == 'ec') &&
              node.getAttribute('isolated') == 'yes') {
            throw const XliffFormatException(
              XliffProblemKind.isolatedCodes,
              'Los códigos aislados aún no son compatibles.',
            );
          }
          if (marker &&
              (id == null || id.isEmpty) &&
              anonymousMarkerIndex > 0) {
            throw const XliffFormatException(
              XliffProblemKind.anonymousMarkers,
              'No se admiten varios tags mrk sin identificador en un segmento.',
            );
          }
          final identity = marker && (id == null || id.isEmpty)
              ? 'anonymous-mrk:${anonymousMarkerIndex++}'
              : node.localName == 'ec'
              ? 'ec:$id'
              : 'id:$id';
          final paired =
              node.localName == 'pc' ||
              node.localName == 'g' ||
              node.localName == 'mrk';
          if (!paired &&
              (isV2 || const {'x', 'bx', 'ex'}.contains(node.localName)) &&
              node.children.isNotEmpty) {
            throw const XliffFormatException(
              XliffProblemKind.inlineMustBeEmpty,
              'El código inline debe estar vacío.',
            );
          }
          final opaqueSubflow =
              !isV2 &&
              const {'ph', 'bpt', 'ept', 'it'}.contains(node.localName) &&
              node.childElements.isNotEmpty &&
              node.childElements.every(
                (child) =>
                    child.namespaceUri == _namespace &&
                    child.localName == 'sub' &&
                    child.childElements.isEmpty,
              );
          if (!paired && node.childElements.isNotEmpty && !opaqueSubflow) {
            throw const XliffFormatException(
              XliffProblemKind.unsupportedSubflow,
              'Los subflujos inline aún no son compatibles.',
            );
          }
          if (node.localName == 'it' &&
              !const {'begin', 'end'}.contains(node.getAttribute('pos'))) {
            throw const XliffFormatException(
              XliffProblemKind.invalidItPosition,
              'El tag it necesita pos="begin" o pos="end".',
            );
          }
          final pairKind = switch (node.localName) {
            'bpt' || 'ept' => 'bpt',
            'bx' || 'ex' => 'bx',
            'sc' || 'ec' => 'sc',
            _ => null,
          };
          final rid = pairKind == 'sc'
              ? node.localName == 'sc'
                    ? id
                    : node.getAttribute('startRef')
              : node.getAttribute('rid');
          if (pairKind != null && (rid == null || rid.isEmpty)) {
            throw const XliffFormatException(
              XliffProblemKind.missingPairReference,
              'Los tags emparejados requieren una referencia explícita.',
            );
          }
          late final _Tag tag;
          if (isSource) {
            if (_byId.containsKey(identity)) {
              throw XliffFormatException(
                XliffProblemKind.duplicateInlineId,
                'Identificador inline duplicado: $id.',
                value: id,
              );
            }
            tag = _Tag(
              _byId.length + 1,
              _copyWithNamespaces(node),
              paired,
              pairKind == null ? null : '$pairKind:$rid',
            );
            _byId[identity] = tag;
            _byNumber[tag.number] = tag;
          } else {
            final found = _byId[identity];
            if (found == null ||
                found.sourceTemplate.localName != node.localName ||
                (marker &&
                    found.sourceTemplate.getAttribute(
                          isV2 ? 'type' : 'mtype',
                        ) !=
                        node.getAttribute(isV2 ? 'type' : 'mtype')) ||
                (node.localName == 'it' &&
                    found.sourceTemplate.getAttribute('pos') !=
                        node.getAttribute('pos')) ||
                (pairKind != 'sc' &&
                    found.sourceTemplate.getAttribute('rid') != rid)) {
              throw XliffFormatException(
                XliffProblemKind.unmatchedTarget,
                'Código de destino sin equivalente en origen: $id.',
                value: id,
              );
            }
            tag = found;
            if (tag.targetTemplate != null) {
              throw XliffFormatException(
                XliffProblemKind.duplicateTarget,
                'Código de destino duplicado: $id.',
                value: id,
              );
            }
            tag.targetTemplate = _copyWithNamespaces(node);
          }
          output.write(tag.open);
          if (paired) {
            visit(node.children);
            output.write(tag.close);
          }
        } else {
          throw const XliffFormatException(
            XliffProblemKind.unsupportedInlineNode,
            'Nodo inline XLIFF no compatible.',
          );
        }
      }
    }

    visit(element.children);
    return output.toString();
  }

  XmlElement _copyWithNamespaces(XmlElement node) {
    final copy = node.copy();
    for (final namespace in node.namespaces) {
      if (namespace.prefix == 'xml') continue;
      final name = namespace.prefix.isEmpty
          ? 'xmlns'
          : 'xmlns:${namespace.prefix}';
      copy.setAttribute(name, namespace.uri);
    }
    return copy;
  }

  List<XmlNode> _buildTarget(String text) {
    final root = <XmlNode>[];
    final stack = <({String key, List<XmlNode>? parent})>[];
    var current = root;
    final used = <int>{};
    final usedPairs = <String>{};
    var offset = 0;
    for (final match in XliffTaggedDocument._marker.allMatches(text)) {
      final before = text.substring(offset, match.start);
      if (before.contains(XliffTaggedDocument._reserved)) {
        throw XliffValidationException(XliffValidationErrorKind.invalidMarker);
      }
      if (before.isNotEmpty) current.add(XmlText(before));
      final number = int.tryParse(match.group(1)!);
      if (number == null) {
        throw XliffValidationException(
          XliffValidationErrorKind.identifierTooLong,
        );
      }
      final tag = _byNumber[number];
      if (tag == null) {
        throw XliffValidationException(
          XliffValidationErrorKind.unknownTag,
          value: number,
        );
      }
      if (match.group(2) != null) {
        if (!tag.paired ||
            stack.isEmpty ||
            stack.last.key != 'container:$number') {
          throw XliffValidationException(
            XliffValidationErrorKind.incorrectClosing,
            value: number,
          );
        }
        current = stack.removeLast().parent!;
      } else {
        if (!used.add(number)) {
          throw XliffValidationException(
            XliffValidationErrorKind.duplicateTag,
            value: number,
          );
        }
        final copy = (tag.targetTemplate ?? tag.sourceTemplate).copy();
        if (tag.paired) {
          copy.children.clear();
          current.add(copy);
          stack.add((key: 'container:$number', parent: current));
          current = copy.children;
        } else {
          final pair = tag.pairKey;
          if (pair != null) {
            final start =
                tag.sourceTemplate.localName == 'bpt' ||
                tag.sourceTemplate.localName == 'bx' ||
                tag.sourceTemplate.localName == 'sc';
            if (start) {
              if (!usedPairs.add(pair)) {
                throw XliffValidationException(
                  XliffValidationErrorKind.duplicatePair,
                  value: pair,
                );
              }
              stack.add((key: pair, parent: null));
            } else {
              if (stack.isEmpty || stack.last.key != pair) {
                throw XliffValidationException(
                  XliffValidationErrorKind.incorrectPairClosing,
                  value: pair,
                );
              }
              stack.removeLast();
            }
          }
          current.add(copy);
        }
      }
      offset = match.end;
    }
    final rest = text.substring(offset);
    if (rest.contains(XliffTaggedDocument._reserved)) {
      throw XliffValidationException(XliffValidationErrorKind.invalidMarker);
    }
    if (rest.isNotEmpty) current.add(XmlText(rest));
    if (stack.isNotEmpty) {
      throw XliffValidationException(XliffValidationErrorKind.unclosedTag);
    }
    if (used.length != _byNumber.length) {
      throw XliffValidationException(XliffValidationErrorKind.missingTags);
    }
    return root;
  }
}

class _Tag {
  _Tag(this.number, this.sourceTemplate, this.paired, this.pairKey);

  final int number;
  final XmlElement sourceTemplate;
  final bool paired;
  final String? pairKey;
  XmlElement? targetTemplate;

  String get open => '[[KOTOBA:$number]]';
  String get close => '[[KOTOBA:$number:end]]';
}
