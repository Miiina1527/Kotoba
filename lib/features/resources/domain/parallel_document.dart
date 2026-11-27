import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

import 'parallel_text.dart';
import 'parallel_problem.dart';

enum ParallelWarningKind { docxLimitations, pdfLimitations, pdfMissingText }

class ParallelWarning {
  const ParallelWarning(this.kind, {this.pages = const []});

  final ParallelWarningKind kind;
  final List<int> pages;

  String get description => switch (kind) {
    ParallelWarningKind.docxLimitations =>
      'DOCX: solo se extraen párrafos del cuerpo y tablas; se omiten formato, '
          'encabezados, pies, notas, cuadros de texto, imágenes y otros objetos. '
          'Revisa el texto y su orden antes de importar.',
    ParallelWarningKind.pdfLimitations =>
      'PDF: se importan líneas de texto seleccionable en el orden de extracción, '
          'que puede diferir del orden de lectura, especialmente en columnas y tablas. '
          'El texto en imágenes no se reconoce; revisa todas las páginas y pares.',
    ParallelWarningKind.pdfMissingText =>
      'Páginas sin texto seleccionable: ${pages.join(', ')}. '
          'Pueden contener imágenes con texto que se omitirá.',
  };
}

class ParallelDocument {
  const ParallelDocument({required this.units, required this.issues});

  final List<String> units;
  final List<ParallelWarning> issues;
  List<String> get warnings => [for (final issue in issues) issue.description];

  static const maxDocxBytes = 16 * 1024 * 1024;
  static const maxDocumentXmlBytes = 8 * 1024 * 1024;
  static const _namespaces = {
    'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
    'http://purl.oclc.org/ooxml/wordprocessingml/main',
  };

  static ParallelDocument parse(String name, Uint8List bytes) {
    final extension = name.toLowerCase().split('.').last;
    if (extension == 'txt') {
      return ParallelDocument(
        units: ParallelText.parse(bytes),
        issues: const [],
      );
    }
    if (extension != 'docx') {
      throw const ParallelFormatException(
        ParallelProblemKind.unsupportedFile,
        'Selecciona un archivo TXT o DOCX.',
      );
    }
    if (bytes.length > maxDocxBytes) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxSize,
        'El archivo DOCX supera 16 MB.',
      );
    }
    final directory = ZipDirectory();
    final stream = InputMemoryStream(bytes)..byteOrder = ByteOrder.littleEndian;
    var fileCount = 0;
    var mainCount = 0;
    for (final header in directory.headers(
      stream,
      verify: true,
      files: false,
    )) {
      if (++fileCount > 2000) {
        throw const ParallelFormatException(
          ParallelProblemKind.docxFiles,
          'El DOCX contiene demasiados archivos.',
        );
      }
      final mode = header.externalFileAttributes >> 16;
      if (header.versionMadeBy >> 8 == 3 && mode & 0xf000 == 0xa000) {
        throw const ParallelFormatException(
          ParallelProblemKind.docxLinks,
          'El DOCX contiene enlaces no admitidos.',
        );
      }
      if (header.filename == 'word/document.xml') {
        mainCount++;
        if (header.uncompressedSize <= 0 ||
            header.uncompressedSize > maxDocumentXmlBytes) {
          throw const ParallelFormatException(
            ParallelProblemKind.docxXmlSize,
            'El texto descomprimido del DOCX supera 8 MB o está vacío.',
          );
        }
      }
    }
    if (mainCount != 1) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxMainCount,
        'El DOCX no contiene un documento principal único.',
      );
    }
    final archive = ZipDecoder().decodeBytes(
      bytes,
      verify: true,
      throwOnError: true,
    );
    if (archive.files.length > 2000) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxFiles,
        'El DOCX contiene demasiados archivos.',
      );
    }
    final candidates = archive.files
        .where(
          (file) =>
              file.name == 'word/document.xml' &&
              file.isFile &&
              !file.isSymbolicLink &&
              !file.isHardLink,
        )
        .toList();
    if (candidates.length != 1) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxMainInvalid,
        'El DOCX no contiene un documento principal válido.',
      );
    }
    final part = candidates.single;
    if (part.size <= 0 || part.size > maxDocumentXmlBytes) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxXmlSize,
        'El texto descomprimido del DOCX supera 8 MB o está vacío.',
      );
    }
    final data = part.readBytes();
    if (data == null || data.length != part.size) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxRead,
        'No se pudo leer el documento principal del DOCX.',
      );
    }
    final document = XmlDocument.parse(
      utf8.decode(data, allowMalformed: false),
    );
    if (document.children.any((node) => node is XmlDoctype)) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxDoctype,
        'El DOCX contiene una declaración XML no admitida.',
      );
    }
    final root = document.rootElement;
    bool word(XmlElement e, String name) =>
        e.name.local == name && _namespaces.contains(e.name.namespaceUri);
    if (!word(root, 'document')) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxInvalid,
        'El documento principal del DOCX no es válido.',
      );
    }
    final bodies = root.childElements
        .where((element) => word(element, 'body'))
        .toList();
    if (bodies.length != 1) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxBody,
        'El DOCX no contiene un cuerpo válido.',
      );
    }
    final body = bodies.single;
    final elements = body.descendants.whereType<XmlElement>();
    if (elements.any(
      (e) =>
          _namespaces.contains(e.name.namespaceUri) &&
          const {'ins', 'del', 'moveFrom', 'moveTo'}.contains(e.name.local),
    )) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxTrackedChanges,
        'El DOCX contiene cambios controlados; acéptalos o recházalos en Word antes de importarlo.',
      );
    }
    final units = <String>[];
    for (final paragraph in body.descendants.whereType<XmlElement>().where(
      (e) => word(e, 'p'),
    )) {
      if (paragraph.ancestors.whereType<XmlElement>().any(
        (e) => word(e, 'p'),
      )) {
        continue;
      }
      final output = StringBuffer();
      for (final node in paragraph.descendants.whereType<XmlElement>()) {
        if (node.ancestors
            .whereType<XmlElement>()
            .takeWhile((e) => e != paragraph)
            .any((e) => word(e, 'p'))) {
          continue;
        }
        if (word(node, 't')) {
          output.write(node.innerText);
        } else if (word(node, 'tab')) {
          output.write('\t');
        } else if (word(node, 'br') || word(node, 'cr')) {
          output.write('\n');
        }
      }
      final text = output.toString();
      if (text.trim().isNotEmpty) units.add(text);
      if (units.length > ParallelText.maxUnits) {
        throw const ParallelFormatException(
          ParallelProblemKind.docxParagraphLimit,
          'Cada archivo admite hasta 5000 párrafos no vacíos.',
        );
      }
    }
    if (units.isEmpty) {
      throw const ParallelFormatException(
        ParallelProblemKind.docxNoParagraphs,
        'El DOCX no contiene párrafos de texto legible.',
      );
    }
    return ParallelDocument(
      units: units,
      issues: const [ParallelWarning(ParallelWarningKind.docxLimitations)],
    );
  }
}
