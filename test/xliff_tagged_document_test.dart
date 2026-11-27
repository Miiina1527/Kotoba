import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/editor/domain/xliff_tagged_document.dart';
import 'package:xml/xml.dart';

void main() {
  const input = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0" srcLang="en" trgLang="es">
<file id="f"><unit id="u"><notes><note>Keep me</note></notes>
<originalData><data id="d">&lt;br/&gt;</data></originalData>
<segment id="s"><source>Use <pc id="p" dataRefStart="b" dataRefEnd="e">bold <ph id="x" dataRef="d" canDelete="no"/></pc>.</source>
<target>Usa <pc id="p" dataRefStart="b" dataRefEnd="e">negrita <ph id="x" dataRef="d" canDelete="no"/></pc>.</target></segment>
<segment id="s2"><source>Second</source></segment>
</unit></file></xliff>
''';

  test('preserva el documento y sus códigos al actualizar una traducción', () {
    final document = XliffTaggedDocument.parse(input);
    expect(document.hasOpaqueSubflows, isFalse);
    final segment = document.segments.first;
    expect(
      segment.source,
      'Use [[KOTOBA:1]]bold [[KOTOBA:2]][[KOTOBA:1:end]].',
    );
    expect(
      segment.target,
      'Usa [[KOTOBA:1]]negrita [[KOTOBA:2]][[KOTOBA:1:end]].',
    );
    final output = document.export({
      0: 'Un [[KOTOBA:1]]texto [[KOTOBA:2]]nuevo[[KOTOBA:1:end]] & más.',
      1: 'Segundo',
    });
    final xml = XmlDocument.parse(output);
    expect(xml.findAllElements('note').single.innerText, 'Keep me');
    expect(xml.findAllElements('data').single.innerText, '<br/>');
    final targets = xml.findAllElements('target').toList();
    expect(targets, hasLength(2));
    expect(targets.first.innerText, 'Un texto nuevo & más.');
    expect(
      targets.first.findAllElements('pc').single.getAttribute('dataRefStart'),
      'b',
    );
    expect(
      targets.first.findAllElements('ph').single.getAttribute('canDelete'),
      'no',
    );
    expect(targets.last.innerText, 'Segundo');
    expect(document.segments.last.target, isEmpty);
    expect(
      XliffTaggedDocument.parse(output).segments.first.target,
      'Un [[KOTOBA:1]]texto [[KOTOBA:2]]nuevo[[KOTOBA:1:end]] & más.',
    );
  });

  test(
    'rechaza omisiones, duplicados, cierres incorrectos y marcadores inválidos',
    () {
      final document = XliffTaggedDocument.parse(input);
      for (final value in [
        'Sin códigos',
        '[[KOTOBA:1]][[KOTOBA:2]][[KOTOBA:2]][[KOTOBA:1:end]]',
        '[[KOTOBA:1]][[KOTOBA:1:end]][[KOTOBA:2:end]]',
        '[[KOTOBA:1]][[KOTOBA:2]]',
        '[[KOTOBA:1]][[KOTOBA:2]][[KOTOBA:1:end]][[KOTOBA:999]]',
        '[[KOTOBA:1]][[KOTOBA:2]][[KOTOBA:1:end]][[KOTOBA:mal]]',
      ]) {
        expect(
          () => document.export({0: value}),
          throwsFormatException,
          reason: value,
        );
      }
      expect(() => document.export({2: 'no'}), throwsRangeError);
    },
  );

  test('rechaza estructuras no compatibles sin convertirlas a texto plano', () {
    final unsupported = input.replaceAll('<ph id="x"', '<sc id="x"');
    expect(() => XliffTaggedDocument.parse(unsupported), throwsFormatException);
    expect(
      () => XliffTaggedDocument.parse(
        input.replaceAll('canDelete="no"', 'canReorder="no"'),
      ),
      throwsFormatException,
    );
    expect(
      () => XliffTaggedDocument.parse(
        input.replaceAll('bold ', '[[KOTOBA:foo]]'),
      ),
      throwsFormatException,
    );
    expect(
      () => XliffTaggedDocument.parse('<xliff version="1.2"/>'),
      throwsFormatException,
    );
  });

  test('respeta translate=no y actualiza el estado al cambiar destino', () {
    final locked = input.replaceFirst(
      '<unit id="u">',
      '<unit id="u" translate="no">',
    );
    final lockedDocument = XliffTaggedDocument.parse(locked);
    expect(() => lockedDocument.export({1: 'Segundo'}), throwsFormatException);

    final reviewed = input.replaceFirst(
      '<segment id="s2">',
      '<segment id="s2" state="final" subState="custom:approved">',
    );
    final output = XmlDocument.parse(
      XliffTaggedDocument.parse(reviewed).export({1: 'Segundo'}),
    );
    final segment = output.findAllElements('segment').last;
    expect(segment.getAttribute('state'), 'initial');
    expect(segment.getAttribute('subState'), isNull);
  });

  test('mantiene namespaces declarados localmente al crear target', () {
    const prefixed = '''
<x:xliff xmlns:x="urn:oasis:names:tc:xliff:document:2.0" version="2.0">
<x:file id="f"><x:unit id="u"><x:segment>
<x:source xmlns:z="urn:example">Hello <x:ph id="p" z:custom="value"/></x:source>
</x:segment></x:unit></x:file></x:xliff>
''';
    final document = XliffTaggedDocument.parse(prefixed);
    final result = document.export({0: 'Hola [[KOTOBA:1]]'});
    final parsed = XmlDocument.parse(result);
    final target = parsed.descendantElements.singleWhere(
      (element) => element.localName == 'target',
    );
    final ph = target.childElements.single;
    expect(ph.getAttribute('custom', namespaceUri: 'urn:example'), 'value');
    expect(target.namespaceUri, 'urn:oasis:names:tc:xliff:document:2.0');
  });

  test('XLIFF 1.2 conserva g, x y el código interno de ph', () {
    const input = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" xmlns:v="urn:vendor" version="1.2">
<file original="source.docx" source-language="en" target-language="es">
<header><v:info>keep</v:info></header><body><trans-unit id="u">
<source>Hello <g id="1" ctype="bold"><x id="2" equiv-text="%s"/>world</g><ph id="3">&lt;br/&gt;</ph></source>
<target state="final">Hola <g id="1" ctype="bold"><x id="2" equiv-text="%s"/>mundo</g><ph id="3">&lt;br/&gt;</ph></target>
</trans-unit></body></file></xliff>
''';
    final document = XliffTaggedDocument.parse(input);
    expect(document.sourceLanguage, 'en');
    expect(document.targetLanguage, 'es');
    expect(
      document.segments.single.source,
      'Hello [[KOTOBA:1]][[KOTOBA:2]]world[[KOTOBA:1:end]][[KOTOBA:3]]',
    );
    final output = document.export({
      0: 'Hola [[KOTOBA:1]][[KOTOBA:2]]gente[[KOTOBA:1:end]][[KOTOBA:3]]',
    });
    final xml = XmlDocument.parse(output);
    final target = xml.findAllElements('target').single;
    expect(target.getAttribute('state'), 'needs-translation');
    expect(target.findAllElements('g').single.getAttribute('ctype'), 'bold');
    expect(target.findAllElements('x').single.getAttribute('equiv-text'), '%s');
    expect(target.findAllElements('ph').single.innerText, '<br/>');
    expect(
      xml.descendantElements
          .singleWhere((e) => e.localName == 'info')
          .innerText,
      'keep',
    );
    expect(
      XliffTaggedDocument.parse(output).segments.single.target,
      'Hola [[KOTOBA:1]][[KOTOBA:2]]gente[[KOTOBA:1:end]][[KOTOBA:3]]',
    );
  });

  test('XLIFF 1.2 segmentado y códigos desconocidos se rechazan', () {
    const input = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="1">
<source>Hello</source><target>Hola</target></trans-unit></body></file></xliff>
''';
    expect(
      () => XliffTaggedDocument.parse(
        input.replaceFirst('<target>', '<seg-source/><target>'),
      ),
      throwsFormatException,
    );
    expect(
      () => XliffTaggedDocument.parse(
        input.replaceFirst('Hello', '<bpt id="1">&lt;b&gt;</bpt>Hello'),
      ),
      throwsFormatException,
    );
    expect(
      () => XliffTaggedDocument.parse(
        '<?xml version="1.0" encoding="UTF-16"?>$input',
      ),
      throwsFormatException,
    );
  });

  test('XLIFF 1.2 conserva pares bpt/ept y bx/ex con rid', () {
    const input = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="1">
<source>A <bpt id="1" rid="a">&lt;b&gt;</bpt>B <bx id="2" rid="b"/>C<ex id="3" rid="b"/><ept id="4" rid="a">&lt;/b&gt;</ept>.</source>
</trans-unit></body></file></xliff>
''';
    final document = XliffTaggedDocument.parse(input);
    final source = document.segments.single.source;
    expect(source, 'A [[KOTOBA:1]]B [[KOTOBA:2]]C[[KOTOBA:3]][[KOTOBA:4]].');
    final valid =
        'Un [[KOTOBA:1]]dos [[KOTOBA:2]]tres[[KOTOBA:3]][[KOTOBA:4]].';
    final output = XmlDocument.parse(document.export({0: valid}));
    final target = output.findAllElements('target').single;
    expect(target.innerText, 'Un <b>dos tres</b>.');
    expect(target.findAllElements('bx').single.getAttribute('rid'), 'b');
    expect(target.findAllElements('ept').single.innerText, '</b>');
    expect(
      () => document.export({
        0: '[[KOTOBA:1]][[KOTOBA:2]][[KOTOBA:4]][[KOTOBA:3]]',
      }),
      throwsFormatException,
    );
    expect(
      () => XliffTaggedDocument.parse(input.replaceAll(' rid="a"', '')),
      throwsFormatException,
    );
  });

  test('XLIFF 2 conserva pares sc/ec sin cruces dentro del segmento', () {
    const input = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0" srcLang="en" trgLang="es">
<file id="f"><unit id="u"><segment>
<source>A <sc id="1" dataRef="open"/>B<ec startRef="1" dataRef="close"/> C</source>
</segment></unit></file></xliff>
''';
    final document = XliffTaggedDocument.parse(input);
    expect(document.segments.single.source, 'A [[KOTOBA:1]]B[[KOTOBA:2]] C');
    final result = XmlDocument.parse(
      document.export({0: 'Un [[KOTOBA:1]]dos[[KOTOBA:2]] tres'}),
    );
    final target = result.findAllElements('target').single;
    expect(target.innerText, 'Un dos tres');
    expect(target.findAllElements('sc').single.getAttribute('dataRef'), 'open');
    expect(target.findAllElements('ec').single.getAttribute('startRef'), '1');
    expect(
      () => document.export({0: '[[KOTOBA:2]][[KOTOBA:1]]'}),
      throwsFormatException,
    );
    expect(
      () => XliffTaggedDocument.parse(
        input.replaceFirst('<sc id="1"', '<sc isolated="yes" id="1"'),
      ),
      throwsFormatException,
    );
  });

  test('conserva marcas mrk de XLIFF 1.2 y 2.0 como rangos protegidos', () {
    const examples = [
      '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0" srcLang="en" trgLang="es">
<file id="f"><unit id="u"><segment><source>A <mrk id="m1" type="term">protected <ph id="p"/></mrk>.</source></segment></unit></file></xliff>
''',
      '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="u">
<source>A <mrk mtype="protected">important</mrk>.</source></trans-unit></body></file></xliff>
''',
    ];
    for (final input in examples) {
      final document = XliffTaggedDocument.parse(input);
      expect(document.segments.single.source, startsWith('A [[KOTOBA:1]]'));
      expect(document.segments.single.source, contains('[[KOTOBA:1:end]]'));
      final translated = document.segments.single.source.replaceFirst(
        'protected',
        'protegido',
      );
      final result = document.export({0: translated});
      final parsed = XmlDocument.parse(result);
      final marker = parsed
          .findAllElements('target')
          .single
          .findAllElements('mrk')
          .single;
      expect(marker.innerText, isNotEmpty);
      expect(
        XliffTaggedDocument.parse(result).segments.single.target,
        translated,
      );
    }

    const invalidMarker = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0">
<file id="f"><unit id="u"><segment><source><mrk id="m1" type="term">one</mrk></source>
<target><mrk id="m1" type="other">uno</mrk></target></segment></unit></file></xliff>
''';
    expect(
      () => XliffTaggedDocument.parse(invalidMarker),
      throwsFormatException,
    );
    expect(
      () => XliffTaggedDocument.parse(
        examples.last.replaceFirst(
          'important</mrk>',
          'important</mrk> <mrk mtype="protected">another</mrk>',
        ),
      ),
      throwsFormatException,
    );
  });

  test(
    'impide modificar el contenido protegido y conserva borradores previos',
    () {
      const examples = [
        '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="u">
<source>Before <mrk mtype="protected">fixed <x id="x"/></mrk> after</source>
<target>Antes <mrk mtype="protected">fixed <x id="x"/></mrk> después</target>
</trans-unit></body></file></xliff>
''',
        '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0" srcLang="en" trgLang="es">
<file id="f"><unit id="u"><segment>
<source>Before <mrk id="m" type="term" translate="no">fixed <ph id="x"/></mrk> after</source>
<target>Antes <mrk id="m" type="term" translate="no">fixed <ph id="x"/></mrk> después</target>
</segment></unit></file></xliff>
''',
      ];
      for (final input in examples) {
        final document = XliffTaggedDocument.parse(input);
        final segment = document.segments.single;
        final changed = segment.target.replaceFirst('fixed', 'cambiado');
        expect(() => segment.validate(changed), throwsFormatException);
        expect(() => document.export({0: changed}), throwsFormatException);
        final valid = segment.target.replaceFirst('Antes', 'Al principio');
        expect(() => segment.validate(valid), returnsNormally);
        expect(
          XmlDocument.parse(
            document.export({0: valid}),
          ).findAllElements('target').single.innerText,
          contains('fixed'),
        );

        final targetIndex = input.indexOf('<target>');
        final oldDocument = XliffTaggedDocument.parse(
          input.substring(0, targetIndex) +
              input.substring(targetIndex).replaceFirst('fixed', 'incorrecto'),
        );
        final oldTarget = oldDocument.segments.single.target;
        expect(
          () => oldDocument.segments.single.validate(oldTarget),
          returnsNormally,
        );
        expect(() => oldDocument.export({}), returnsNormally);
        expect(
          () => oldDocument.segments.single.validate(
            oldTarget.replaceFirst('Antes', 'Al principio'),
          ),
          throwsFormatException,
        );
      }
    },
  );

  test('XLIFF 1.2 conserva tags aislados it y valida su posición', () {
    const input = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="1">
<source>Open <it id="7" pos="begin">&lt;b&gt;</it>here</source>
<target>Abre <it id="7" pos="begin">&lt;b&gt;</it>aquí</target>
</trans-unit></body></file></xliff>
''';
    final document = XliffTaggedDocument.parse(input);
    final output = XmlDocument.parse(
      document.export({0: 'Aquí [[KOTOBA:1]]abre'}),
    );
    final tag = output
        .findAllElements('target')
        .single
        .findAllElements('it')
        .single;
    expect(tag.getAttribute('pos'), 'begin');
    expect(tag.innerText, '<b>');
    expect(
      () => XliffTaggedDocument.parse(
        input.replaceFirst('pos="begin"', 'pos="other"'),
      ),
      throwsFormatException,
    );
    expect(
      () => document.export({
        0: '[[KOTOBA:999999999999999999999999999999999999]]',
      }),
      throwsFormatException,
    );
  });

  test('preserva subflujos opacos dentro de códigos XLIFF 1.2', () {
    const input = '''
<xliff xmlns="urn:oasis:names:tc:xliff:document:1.2" version="1.2">
<file source-language="en" target-language="es"><body><trans-unit id="u">
<source>Save <ph id="p"><sub>Ctrl+S</sub></ph></source></trans-unit></body></file></xliff>
''';
    final document = XliffTaggedDocument.parse(input);
    expect(document.hasOpaqueSubflows, isTrue);
    final output = XmlDocument.parse(
      document.export({0: 'Guardar [[KOTOBA:1]]'}),
    );
    expect(
      output
          .findAllElements('target')
          .single
          .findAllElements('ph')
          .single
          .findAllElements('sub')
          .single
          .innerText,
      'Ctrl+S',
    );
    expect(
      () => XliffTaggedDocument.parse(
        input.replaceFirst('<sub>Ctrl+S</sub>', '<unknown>Ctrl+S</unknown>'),
      ),
      throwsFormatException,
    );
  });
}
