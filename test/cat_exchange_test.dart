import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/editor/domain/segment_file_parser.dart';
import 'package:kotoba/features/resources/domain/cat_exchange.dart';

void main() {
  const units = [
    CatExchangeUnit(source: 'こんにちは & 世界', target: 'Hola y mundo'),
    CatExchangeUnit(source: 'さようなら', target: 'Adiós'),
  ];

  test('TMX export/import round trip preserves language pairs', () {
    final serialized = CatExchange.exportTmx(
      units,
      sourceLanguage: 'ja',
      targetLanguage: 'es-MX',
    );
    final imported = CatExchange.parse(
      serialized,
      CatExchangeFormat.tmx,
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );

    expect(imported.units, hasLength(2));
    expect(imported.units.first.source, 'こんにちは & 世界');
    expect(imported.units.first.target, 'Hola y mundo');
    expect(imported.sourceLanguage, 'ja');
    expect(imported.targetLanguage, 'es-mx');
    expect(imported.warnings, isNotEmpty);
  });

  test('TMX UTF-16 imports bilingual text in both byte orders', () {
    final xml = CatExchange.exportTmx(
      units,
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    for (final littleEndian in [true, false]) {
      for (final includeBom in [true, false]) {
        final bytes = Uint8List.fromList([
          if (includeBom) ...(littleEndian ? [0xff, 0xfe] : [0xfe, 0xff]),
          for (final unit in xml.codeUnits)
            ...(littleEndian
                ? [unit & 0xff, unit >> 8]
                : [unit >> 8, unit & 0xff]),
        ]);
        final parsed = CatExchange.parse(
          CatExchange.decodeTmxBytes(bytes),
          CatExchangeFormat.tmx,
          sourceLanguage: 'ja',
          targetLanguage: 'es',
        );
        expect(parsed.units.first.source, 'こんにちは & 世界');
        expect(parsed.units.first.target, 'Hola y mundo');
      }
    }
    expect(
      () => CatExchange.decodeTmxBytes(Uint8List.fromList([0xff, 0xfe, 0])),
      throwsFormatException,
    );
  });

  test('TBX-Basic export/import preserves first term per language', () {
    final serialized = CatExchange.exportTbx(
      const [
        CatExchangeUnit(source: '用語', target: 'término', note: 'Contexto'),
      ],
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    final imported = CatExchange.parse(
      serialized,
      CatExchangeFormat.tbx,
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );

    expect(imported.units.single.source, '用語');
    expect(imported.units.single.target, 'término');
    expect(imported.warnings.single, contains('propiedades'));
  });

  test('XLIFF 2.0 export/import preserves untranslated units', () {
    final serialized = CatExchange.exportXliff(
      const [CatExchangeUnit(source: 'Source', target: '')],
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final imported = CatExchange.parse(serialized, CatExchangeFormat.xliff);

    expect(imported.units.single.source, 'Source');
    expect(imported.units.single.target, isEmpty);
    expect(imported.sourceLanguage, 'en');
    expect(imported.targetLanguage, 'es');
  });

  test('XLIFF 1.2 import reads trans-unit pairs', () {
    const xliff = '''
<xliff version="1.2" source-language="en" target-language="fr">
  <file><body><trans-unit id="1"><source>hello</source><target>bonjour</target></trans-unit></body></file>
</xliff>
''';
    final imported = CatExchange.parse(xliff, CatExchangeFormat.xliff);

    expect(imported.units.single.source, 'hello');
    expect(imported.units.single.target, 'bonjour');
    expect(imported.sourceLanguage, 'en');
    expect(imported.targetLanguage, 'fr');
  });

  test('segment parser maps XLIFF units and reports language mismatches', () {
    const xliff = '''
<xliff version="1.2" source-language="en" target-language="fr">
  <file><body><trans-unit id="1"><source>hello</source><target>bonjour</target></trans-unit></body></file>
</xliff>
''';
    final parsed = SegmentFileParser.parse(
      'document.xlf',
      xliff,
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );

    expect(parsed.rows, [
      ['source', 'translation'],
      ['hello', 'bonjour'],
    ]);
    expect(parsed.warnings, anyElement(contains('no coincide')));
  });

  test('reports exact duplicates and conflicting targets', () {
    const tmx = '''
<tmx version="1.4"><header srclang="en"/><body>
  <tu><tuv xml:lang="en"><seg>hello</seg></tuv><tuv xml:lang="es"><seg>hola</seg></tuv></tu>
  <tu><tuv xml:lang="en"><seg>hello</seg></tuv><tuv xml:lang="es"><seg>hola</seg></tuv></tu>
  <tu><tuv xml:lang="en"><seg>hello</seg></tuv><tuv xml:lang="es"><seg>buenas</seg></tuv></tu>
</body></tmx>
''';
    final imported = CatExchange.parse(tmx, CatExchangeFormat.tmx);

    expect(imported.duplicateCount, 1);
    expect(imported.conflictCount, 1);
  });

  test('advierte si TMX contiene códigos inline que no se conservan', () {
    const tmx = '''
<tmx version="1.4"><header srclang="en"/><body>
  <tu><tuv xml:lang="en"><seg>Hello <bpt i="1">&lt;b&gt;</bpt>world<ept i="1">&lt;/b&gt;</ept><ph x="2"/></seg></tuv>
  <tuv xml:lang="es"><seg>Hola <bpt i="1">&lt;b&gt;</bpt>mundo<ept i="1">&lt;/b&gt;</ept><ph x="2"/></seg></tuv></tu>
</body></tmx>
''';
    final imported = CatExchange.parse(tmx, CatExchangeFormat.tmx);
    expect(imported.warnings, anyElement(contains('etiquetas inline')));
    expect(imported.warnings, anyElement(contains('códigos internos')));
    expect(imported.units.single.source, 'Hello <b>world</b>');
  });

  test('advierte de códigos internos en XLIFF', () {
    const xliff = '''
<xliff version="1.2"><file><body><trans-unit id="1">
<source>Hello <bpt id="1">&lt;b&gt;</bpt>world<ept id="2">&lt;/b&gt;</ept><x id="3"/></source>
<target>Hola</target></trans-unit></body></file></xliff>
''';
    final imported = CatExchange.parse(xliff, CatExchangeFormat.xliff);
    expect(imported.warnings, anyElement(contains('códigos internos')));
    expect(imported.units.single.source, 'Hello <b>world</b>');
  });

  test('rejects well-formed XML without supported bilingual units', () {
    expect(
      () => CatExchange.parse('<tmx><body/></tmx>', CatExchangeFormat.tmx),
      throwsFormatException,
    );
  });
}
