import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/resources/domain/parallel_document.dart';

Uint8List docx(
  String body, {
  String namespace =
      'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
}) {
  final xml = utf8.encode(
    '<w:document xmlns:w="$namespace"><w:body>$body</w:body></w:document>',
  );
  return Uint8List.fromList(
    ZipEncoder().encode(
      Archive()..addFile(ArchiveFile('word/document.xml', xml.length, xml)),
    ),
  );
}

void main() {
  test('extrae párrafos, tablas y saltos sin duplicar cuadros de texto', () {
    final document = ParallelDocument.parse(
      'SOURCE.DOCX',
      docx('''
      <w:p><w:r><w:t xml:space="preserve">Hello </w:t></w:r>
      <w:hyperlink><w:r><w:t>world</w:t><w:tab/><w:t>again</w:t><w:br/><w:t>end</w:t></w:r></w:hyperlink>
      <w:r><w:drawing><w:txbxContent><w:p><w:r><w:t>hidden box</w:t></w:r></w:p></w:txbxContent></w:drawing></w:r></w:p>
      <w:tbl><w:tr><w:tc><w:p><w:r><w:t>Table</w:t></w:r></w:p></w:tc></w:tr></w:tbl>
      <w:p><w:r><w:t>   </w:t></w:r></w:p>
    '''),
    );
    expect(document.units, ['Hello world\tagain\nend', 'Table']);
    expect(document.warnings.single, contains('cuadros de texto'));
  });

  test('admite namespace estricto y rechaza cambios controlados', () {
    final input = docx(
      '<w:p><w:r><w:t>ok</w:t></w:r></w:p>',
      namespace: 'http://purl.oclc.org/ooxml/wordprocessingml/main',
    );
    expect(ParallelDocument.parse('file.docx', input).units, ['ok']);
    expect(
      () => ParallelDocument.parse(
        'file.docx',
        docx('<w:p><w:del><w:r><w:delText>old</w:delText></w:r></w:del></w:p>'),
      ),
      throwsFormatException,
    );
    expect(
      () => ParallelDocument.parse('file.docx', Uint8List.fromList([1, 2, 3])),
      throwsA(anything),
    );
    expect(
      () => ParallelDocument.parse('file.pdf', input),
      throwsFormatException,
    );
    expect(
      () => ParallelDocument.parse('file.docx', docx('<w:p/>')),
      throwsFormatException,
    );
    expect(
      () => ParallelDocument.parse(
        'file.docx',
        Uint8List(ParallelDocument.maxDocxBytes + 1),
      ),
      throwsFormatException,
    );
    expect(
      () => ParallelDocument.parse(
        'file.docx',
        docx(List.filled(5001, '<w:p><w:r><w:t>x</w:t></w:r></w:p>').join()),
      ),
      throwsFormatException,
    );
  });
}
