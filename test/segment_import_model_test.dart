import 'package:excel_community/excel_community.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/editor/domain/segment_import_model.dart';
import 'package:kotoba/features/editor/domain/segment_file_parser.dart';

void main() {
  test(
    'recognizes the manga workbook source and final translation columns',
    () {
      expect(SegmentColumnRole.infer('Japonés'), SegmentColumnRole.source);
      expect(
        SegmentColumnRole.infer('Traducción Final'),
        SegmentColumnRole.translation,
      );
    },
  );

  test('recognizes author-specific proposals and notes', () {
    expect(SegmentColumnRole.infer('Propuesta 青い'), SegmentColumnRole.proposal);
    expect(
      SegmentColumnRole.infer('Propuesta: Elena'),
      SegmentColumnRole.proposal,
    );
    expect(SegmentColumnRole.infer('Notas エリダ二'), SegmentColumnRole.note);
    expect(SegmentColumnRole.infer('Observaciones 誠二'), SegmentColumnRole.note);
    expect(
      SegmentColumnRole.infer(
        'Traducción oficial en inglés (En caso de dudas)',
      ),
      SegmentColumnRole.proposal,
    );
  });

  test('keeps manga location and character fields mapped', () {
    expect(SegmentColumnRole.infer('Tomo'), SegmentColumnRole.volume);
    expect(SegmentColumnRole.infer('Capítulo'), SegmentColumnRole.chapter);
    expect(SegmentColumnRole.infer('Página'), SegmentColumnRole.page);
    expect(SegmentColumnRole.infer('Globo'), SegmentColumnRole.bubble);
    expect(SegmentColumnRole.infer('Personaje'), SegmentColumnRole.character);
  });

  test('parses a manga-style 15-column workbook with a source column', () {
    final workbook = Excel.createExcel();
    final sheet = workbook['Capítulo 1'];
    const headers = [
      'Tomo',
      'Capítulo',
      'Página',
      'Globo',
      'Japonés',
      'Propuesta 青い',
      'Propuesta エリダ二',
      'Propuesta ミリオ',
      'Observaciones 誠二',
      'Traducción oficial en inglés (En caso de dudas)',
      'Traducción Final',
      'Notas 青い',
      'Notas エリダ二',
      'Notas ミリオ',
      'Personaje',
    ];
    const row = [
      '1',
      '1',
      '5',
      '1',
      'こんにちは',
      'Hola',
      '',
      '',
      '',
      'Hello',
      'Hola',
      '',
      '',
      '',
      'Saeko',
    ];
    for (var index = 0; index < headers.length; index++) {
      sheet.updateCell(
        CellIndex.indexByColumnRow(columnIndex: index, rowIndex: 0),
        TextCellValue(headers[index]),
      );
      sheet.updateCell(
        CellIndex.indexByColumnRow(columnIndex: index, rowIndex: 1),
        TextCellValue(row[index]),
      );
    }

    final parsed = SegmentFileParser.parseWorkbook(
      'manga.xlsx',
      workbook.save()!,
    );
    final roles = parsed.rows.first.map(SegmentColumnRole.infer).toList();

    expect(roles, [
      SegmentColumnRole.volume,
      SegmentColumnRole.chapter,
      SegmentColumnRole.page,
      SegmentColumnRole.bubble,
      SegmentColumnRole.source,
      SegmentColumnRole.proposal,
      SegmentColumnRole.proposal,
      SegmentColumnRole.proposal,
      SegmentColumnRole.note,
      SegmentColumnRole.proposal,
      SegmentColumnRole.translation,
      SegmentColumnRole.note,
      SegmentColumnRole.note,
      SegmentColumnRole.note,
      SegmentColumnRole.character,
    ]);
    expect(parsed.rows[1][4], 'こんにちは');
    expect(parsed.rows[1][10], 'Hola');
  });
}
