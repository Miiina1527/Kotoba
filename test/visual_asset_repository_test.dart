import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/database/browser_media_store.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/data/document_repository.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/features/visual/data/visual_asset_repository.dart';
import 'package:kotoba/features/visual/data/visual_problem.dart';
import 'package:kotoba/features/visual/presentation/visual_import_localization.dart';
import 'package:kotoba/l10n/generated/app_localizations_en.dart';
import 'package:pdfrx/pdfrx.dart';

void main() {
  setUpAll(() async {
    Pdfrx.cacheDirectoryPath = Directory.systemTemp.path;
    await pdfrxFlutterInitialize();
  });

  late KotobaDatabase db;
  late ProjectRepository projects;
  late SegmentRepository segments;
  late VisualAssetRepository visuals;
  late Directory supportDirectory;
  late String projectId;
  late String documentId;

  setUp(() async {
    db = KotobaDatabase(NativeDatabase.memory());
    projects = ProjectRepository(db);
    segments = SegmentRepository(db);
    supportDirectory = await Directory.systemTemp.createTemp('kotoba-visual-');
    visuals = VisualAssetRepository(
      db,
      supportDirectory: () async => supportDirectory,
    );
    projectId = await projects.create(
      name: 'Proyecto visual',
      sourceLanguage: 'ja',
      targetLanguage: 'es',
    );
    documentId = (await db.select(db.documents).getSingle()).id;
  });

  tearDown(() async {
    await db.close();
    await supportDirectory.delete(recursive: true);
  });

  test(
    'el error de imagen inválida conserva su tipo y nombre entre isolates',
    () async {
      try {
        await visuals.importFile(
          projectId: projectId,
          documentId: documentId,
          fileName: 'broken.png',
          bytes: Uint8List.fromList([1, 2, 3]),
        );
        fail('La imagen inválida debía rechazarse');
      } on VisualFormatException catch (error) {
        expect(error.kind, VisualProblemKind.invalidImage);
        expect(
          localizeVisualError(AppLocalizationsEn(), error),
          'broken.png is not a valid PNG/JPG image.',
        );
      }
      expect(await visuals.assetsForDocument(documentId), isEmpty);
    },
  );

  Uint8List png(int color) {
    final decoded = image.Image(width: 4, height: 6);
    image.fill(
      decoded,
      color: image.ColorRgb8(
        (color >> 16) & 0xff,
        (color >> 8) & 0xff,
        color & 0xff,
      ),
    );
    return Uint8List.fromList(image.encodePng(decoded));
  }

  test('almacenamiento web conserva bytes y los borra con el proyecto', () async {
    final bytes = png(0x123456);
    final asset = (await visuals.importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'pagina.png',
      bytes: bytes,
    )).single;
    final store = BrowserMediaStore(db);
    await store.initialize();
    await store.write(asset.id, bytes);
    expect(await store.read(asset.id), bytes);
    await projects.delete(projectId);
    await expectLater(store.read(asset.id), throwsStateError);
  });

  Uint8List pdfWithPages(int pageCount, {bool withText = false}) {
    final content = withText
        ? 'BT /F1 12 Tf 10 150 Td (Hello readable PDF) Tj ET'
        : '0.9 0.9 0.9 rg\n0 0 100 200 re f';
    final pageIds = List.generate(pageCount, (index) => index + 3);
    final contentStartId = pageCount + 3;
    final objects = <String>[
      '<< /Type /Catalog /Pages 2 0 R >>',
      '<< /Type /Pages /Kids [${pageIds.map((id) => '$id 0 R').join(' ')}] '
          '/Count $pageCount >>',
      for (var index = 0; index < pageCount; index++)
        '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 100 200] '
            '/Contents ${contentStartId + index} 0 R '
            '/Resources << /Font << /F1 ${contentStartId + pageCount} 0 R >> >> >>',
      for (var index = 0; index < pageCount; index++)
        '<< /Length ${content.length} >>\nstream\n$content\nendstream',
      '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>',
    ];
    final pdf = StringBuffer('%PDF-1.4\n');
    final offsets = <int>[];
    for (var index = 0; index < objects.length; index++) {
      offsets.add(utf8.encode(pdf.toString()).length);
      pdf
        ..write('${index + 1} 0 obj\n')
        ..write('${objects[index]}\nendobj\n');
    }
    final xrefOffset = utf8.encode(pdf.toString()).length;
    pdf
      ..write('xref\n0 ${objects.length + 1}\n')
      ..write('0000000000 65535 f \n');
    for (final offset in offsets) {
      pdf.write('${offset.toString().padLeft(10, '0')} 00000 n \n');
    }
    pdf
      ..write('trailer\n<< /Size ${objects.length + 1} /Root 1 0 R >>\n')
      ..write('startxref\n$xrefOffset\n%%EOF');
    return Uint8List.fromList(utf8.encode(pdf.toString()));
  }

  test('CBZ importa imagenes ordenadas en almacenamiento gestionado', () async {
    final page10 = png(0xff00ff00);
    final page2 = png(0xffff0000);
    final archive = Archive()
      ..addFile(ArchiveFile('volume/page10.png', page10.length, page10))
      ..addFile(ArchiveFile('volume/page2.png', page2.length, page2));
    final bytes = ZipEncoder().encode(archive);
    final imported = await visuals.importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'volume.cbz',
      bytes: Uint8List.fromList(bytes),
    );

    expect(imported.map((asset) => asset.originalName), [
      'page2.png',
      'page10.png',
    ]);
    expect(imported.map((asset) => asset.pageIndex), [0, 1]);
    expect(imported.first.width, 4);
    expect(imported.first.height, 6);
    expect(
      await File(await visuals.managedPath(imported.first)).exists(),
      isTrue,
    );
  });

  test('DOCX extrae imagenes visuales de su directorio media', () async {
    final page = png(0xff336699);
    final archive = Archive()
      ..addFile(ArchiveFile('word/media/image1.png', page.length, page));
    final imported = await visuals.importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'comic.docx',
      bytes: Uint8List.fromList(ZipEncoder().encode(archive)),
    );

    expect(imported.single.originalName, 'image1.png');
    expect(imported.single.width, 4);
    expect(imported.single.height, 6);
  });

  test('PDF rasteriza sus paginas con dimensiones limitadas', () async {
    final progress = <(VisualImportPhase, int?, int?)>[];
    final imported = await visuals.importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'comic.pdf',
      bytes: pdfWithPages(1),
      onProgress: (phase, current, total) =>
          progress.add((phase, current, total)),
    );

    expect(imported.single.originalName, 'comic-page-0001.png');
    expect(imported.single.width, 200);
    expect(imported.single.height, 400);
    expect(progress, contains((VisualImportPhase.extractingPdf, 1, 1)));
    expect(
      progress.any((event) => event.$1 == VisualImportPhase.savingPages),
      isTrue,
    );
  });

  test('conserva texto seleccionable del PDF y sus coordenadas', () async {
    final imported = await visuals.importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'text.pdf',
      bytes: pdfWithPages(1, withText: true),
    );
    final encoded = imported.single.embeddedText;
    expect(encoded, isNotNull);
    final entries = jsonDecode(encoded!) as List<dynamic>;
    expect(entries.single['text'], 'Hello readable PDF');
    final box = entries.single['box'] as List<dynamic>;
    expect(box, hasLength(4));
    expect(box[0], greaterThanOrEqualTo(0));
    expect(box[1], greaterThanOrEqualTo(0));
    expect(box[0] + box[2], lessThanOrEqualTo(imported.single.width));
    expect(box[1] + box[3], lessThanOrEqualTo(imported.single.height));
  });

  test('la misma página se puede usar en capítulos distintos', () async {
    final secondDocument = await DocumentRepository(
      db,
    ).create(projectId: projectId, title: 'Capítulo 2');
    final bytes = png(0xff336699);
    for (final id in [documentId, secondDocument]) {
      await visuals.importFile(
        projectId: projectId,
        documentId: id,
        fileName: 'page.png',
        bytes: bytes,
      );
    }
    expect(await visuals.assetsForDocument(documentId), hasLength(1));
    expect(await visuals.assetsForDocument(secondDocument), hasLength(1));
    await expectLater(
      visuals.importFile(
        projectId: projectId,
        documentId: documentId,
        fileName: 'page.png',
        bytes: bytes,
      ),
      throwsStateError,
    );
  });

  test(
    'PDF de mas de 100 paginas se importa por pagina y limpia temporales',
    () async {
      final imported = await visuals.importFile(
        projectId: projectId,
        documentId: documentId,
        fileName: 'capitulo.pdf',
        bytes: pdfWithPages(105),
      );

      expect(imported, hasLength(105));
      expect(imported.first.originalName, 'capitulo-page-0001.png');
      expect(imported.last.originalName, 'capitulo-page-0105.png');
      expect(
        await supportDirectory
            .list()
            .where(
              (entry) =>
                  entry is Directory && entry.path.contains('kotoba_pdf_'),
            )
            .toList(),
        isEmpty,
      );
    },
  );

  test('TEX importa solo imagenes locales referenciadas', () async {
    final texDirectory = await Directory.systemTemp.createTemp('kotoba-tex-');
    addTearDown(() => texDirectory.delete(recursive: true));
    final imageFile = File('${texDirectory.path}\\panel.png');
    await imageFile.writeAsBytes(png(0xffabcdef));
    final texFile = File('${texDirectory.path}\\comic.tex');
    await texFile.writeAsString(r'\includegraphics{panel}');

    final imported = await visuals.importTexFile(
      projectId: projectId,
      documentId: documentId,
      filePath: texFile.path,
    );

    expect(imported.single.originalName, 'panel.png');
    expect(imported.single.width, 4);
  });

  test('importa coordenadas OCR y crea region vinculada al segmento', () async {
    final assets = await visuals.importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'page.png',
      bytes: png(0xffabcdef),
    );
    await segments.importSegments(documentId, const [
      SegmentImportRow(
        source: 'Texto del globo',
        metadata: {'page': '1'},
        boundingBox: (x: 0.1, y: 0.2, width: 0.4, height: 0.3),
      ),
    ], provenance: 'file:ocr.csv');

    final segment = await (db.select(
      db.segments,
    )..where((item) => item.sourceText.equals('Texto del globo'))).getSingle();
    final region = await db.select(db.visualRegions).getSingle();
    final link = await db.select(db.segmentVisualLinks).getSingle();
    expect(region.assetId, assets.single.id);
    expect(region.left, 0.1);
    expect(region.top, 0.2);
    expect(region.width, 0.4);
    expect(region.height, 0.3);
    expect(link.segmentId, segment.id);
    expect(link.regionId, region.id);
  });

  test('guarda contornos libres y rechaza puntos fuera de la region', () async {
    final asset = (await visuals.importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'page.png',
      bytes: png(0xffabcdef),
    )).single;
    final id = await visuals.createRegion(
      assetId: asset.id,
      left: 0.1,
      top: 0.2,
      width: 0.4,
      height: 0.3,
      polygon: const [(x: 0.1, y: 0.2), (x: 0.5, y: 0.2), (x: 0.3, y: 0.5)],
    );
    final region = (await visuals.regionsForAsset(asset.id)).single;
    expect(region.id, id);
    expect(jsonDecode(region.polygon!), [
      [0.1, 0.2],
      [0.5, 0.2],
      [0.3, 0.5],
    ]);
    await expectLater(
      visuals.createRegion(
        assetId: asset.id,
        left: 0.1,
        top: 0.2,
        width: 0.4,
        height: 0.3,
        polygon: const [(x: 0.1, y: 0.2), (x: 0.9, y: 0.2), (x: 0.3, y: 0.5)],
      ),
      throwsArgumentError,
    );
  });

  test(
    'editar contorno conserva vínculos y rechaza geometría inválida',
    () async {
      final asset = (await visuals.importFile(
        projectId: projectId,
        documentId: documentId,
        fileName: 'page.png',
        bytes: png(0xffabcdef),
      )).single;
      await segments.addSegments(documentId, ['Original']);
      final segment = await db.select(db.segments).getSingle();
      final id = await visuals.createRegion(
        assetId: asset.id,
        left: 0.1,
        top: 0.1,
        width: 0.5,
        height: 0.5,
        name: 'Globo',
        polygon: const [(x: 0.1, y: 0.1), (x: 0.6, y: 0.1), (x: 0.3, y: 0.6)],
      );
      await visuals.setSegmentsForRegion(id, [segment.id]);
      await visuals.updateRegionPolygon(id, const [
        (x: 0.2, y: 0.2),
        (x: 0.8, y: 0.2),
        (x: 0.5, y: 0.9),
      ]);
      final updated = (await visuals.regionsForAsset(asset.id)).single;
      expect(updated.id, id);
      expect(updated.name, 'Globo');
      expect(updated.left, 0.2);
      expect(updated.width, closeTo(0.6, 1e-10));
      expect(updated.height, closeTo(0.7, 1e-10));
      expect((await visuals.segmentsForRegion(id)).single.id, segment.id);
      for (final invalid in [
        <({double x, double y})>[],
        [(x: 0.2, y: 0.2), (x: 1.1, y: 0.2), (x: 0.5, y: 0.9)],
        [(x: 0.2, y: 0.2), (x: 0.3, y: 0.3), (x: 0.4, y: 0.4)],
      ]) {
        await expectLater(
          visuals.updateRegionPolygon(id, invalid),
          throwsArgumentError,
        );
      }
      expect(
        (await visuals.regionsForAsset(asset.id)).single.polygon,
        updated.polygon,
      );
      final rectangle = await visuals.createRegion(
        assetId: asset.id,
        left: 0.1,
        top: 0.1,
        width: 0.5,
        height: 0.5,
      );
      await expectLater(
        visuals.updateRegionPolygon(rectangle, const [
          (x: 0.1, y: 0.1),
          (x: 0.6, y: 0.1),
          (x: 0.3, y: 0.6),
        ]),
        throwsStateError,
      );
    },
  );

  test(
    'rechaza rutas de escape y no escribe archivos fuera del directorio',
    () async {
      final bytes = png(0xff123456);
      final archive = Archive()
        ..addFile(ArchiveFile('../escape.png', bytes.length, bytes));
      final cbz = ZipEncoder().encode(archive);

      await expectLater(
        visuals.importFile(
          projectId: projectId,
          documentId: documentId,
          fileName: 'unsafe.cbz',
          bytes: Uint8List.fromList(cbz),
        ),
        throwsFormatException,
      );
      expect(await db.select(db.mediaAssets).get(), isEmpty);
      expect(
        await File('${supportDirectory.path}\\escape.png').exists(),
        isFalse,
      );
    },
  );

  test(
    'regiones normalizadas se vinculan en orden y se limpian con el asset',
    () async {
      await segments.addSegments(documentId, ['Panel uno', 'Panel dos']);
      final sourceSegments = await db.select(db.segments).get();
      final assets = await visuals.importFile(
        projectId: projectId,
        documentId: documentId,
        fileName: 'page.png',
        bytes: png(0xffabcdef),
      );
      final regionId = await visuals.createRegion(
        assetId: assets.single.id,
        left: 0.1,
        top: 0.2,
        width: 0.4,
        height: 0.3,
        name: 'Globo',
      );
      await visuals.setSegmentsForRegion(regionId, [
        sourceSegments.last.id,
        sourceSegments.first.id,
      ]);
      final visualContext = await visuals.visualContextForSegment(
        sourceSegments.first.id,
      );
      expect(visualContext?.asset.id, assets.single.id);
      expect(visualContext?.region.id, regionId);
      expect(
        (await visuals.segmentsForRegion(
          regionId,
        )).map((segment) => segment.sourceText),
        ['Panel dos', 'Panel uno'],
      );
      await expectLater(
        visuals.createRegion(
          assetId: assets.single.id,
          left: 0.9,
          top: 0.9,
          width: 0.3,
          height: 0.3,
        ),
        throwsArgumentError,
      );

      await visuals.deleteAsset(assets.single);
      expect(await db.select(db.visualRegions).get(), isEmpty);
      expect(await db.select(db.segmentVisualLinks).get(), isEmpty);
      expect(
        await File(await visuals.managedPath(assets.single)).exists(),
        isFalse,
      );
    },
  );
}
