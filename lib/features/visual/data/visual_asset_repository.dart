import 'dart:io';
import 'dart:convert';
import 'dart:math' as math;

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as image;
import 'package:path_provider/path_provider.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/kotoba_database.dart';
import '../../../core/database/browser_media_store.dart';
import 'visual_problem.dart';
import 'pdf_embedded_text.dart';

enum VisualImportPhase {
  extractingImages,
  extractingPages,
  validatingPages,
  savingPages,
  extractingPdf,
}

class VisualAssetRepository {
  VisualAssetRepository(
    this.db, {
    Future<Directory> Function()? supportDirectory,
  }) : _supportDirectory = supportDirectory ?? getApplicationSupportDirectory;

  final KotobaDatabase db;
  final Future<Directory> Function() _supportDirectory;
  static const _uuid = Uuid();

  static const maxInputBytes = 128 * 1024 * 1024;
  static const maxPageBytes = 50 * 1024 * 1024;
  static const maxTotalPageBytes = 512 * 1024 * 1024;
  static const maxPages = 1000;
  static const maxPixels = 100000000;
  static const maxRenderedPdfPixels = 12000000;
  static const maxPdfDimension = 3000;

  Future<List<MediaAsset>> assetsForDocument(String documentId) =>
      (db.select(db.mediaAssets)
            ..where((asset) => asset.documentId.equals(documentId))
            ..orderBy([(asset) => OrderingTerm.asc(asset.pageIndex)]))
          .get();

  Future<List<MediaAsset>> assetsForProject(String projectId) =>
      (db.select(db.mediaAssets)
            ..where((asset) => asset.projectId.equals(projectId))
            ..orderBy([(asset) => OrderingTerm.asc(asset.createdAt)]))
          .get();

  Future<List<VisualRegion>> regionsForAsset(String assetId) =>
      (db.select(db.visualRegions)
            ..where((region) => region.assetId.equals(assetId))
            ..orderBy([(region) => OrderingTerm.asc(region.position)]))
          .get();

  Future<({MediaAsset asset, VisualRegion region})?> visualContextForSegment(
    String segmentId,
  ) async {
    final query =
        db.select(db.segmentVisualLinks).join([
            innerJoin(
              db.visualRegions,
              db.visualRegions.id.equalsExp(db.segmentVisualLinks.regionId),
            ),
            innerJoin(
              db.mediaAssets,
              db.mediaAssets.id.equalsExp(db.visualRegions.assetId),
            ),
          ])
          ..where(db.segmentVisualLinks.segmentId.equals(segmentId))
          ..limit(1);
    final row = (await query.get()).firstOrNull;
    if (row == null) return null;
    return (
      asset: row.readTable(db.mediaAssets),
      region: row.readTable(db.visualRegions),
    );
  }

  Future<List<Segment>> segmentsForRegion(String regionId) async {
    final query =
        db.select(db.segments).join([
            innerJoin(
              db.segmentVisualLinks,
              db.segmentVisualLinks.segmentId.equalsExp(db.segments.id),
            ),
          ])
          ..where(
            db.segmentVisualLinks.regionId.equals(regionId) &
                db.segments.isActive.equals(true),
          )
          ..orderBy([OrderingTerm.asc(db.segmentVisualLinks.position)]);
    final rows = await query.get();
    return rows.map((row) => row.readTable(db.segments)).toList();
  }

  Future<List<MediaAsset>> importFile({
    required String projectId,
    required String documentId,
    required String fileName,
    required Uint8List bytes,
    void Function(VisualImportPhase phase, int? current, int? total)?
    onProgress,
  }) async {
    if (bytes.isEmpty || bytes.length > maxInputBytes) {
      throw VisualArgumentError(
        VisualProblemKind.inputSize,
        'El archivo debe pesar entre 1 byte y 128 MB.',
      );
    }
    final lowerName = fileName.toLowerCase();
    final isArchive =
        lowerName.endsWith('.cbz') ||
        lowerName.endsWith('.zip') ||
        lowerName.endsWith('.docx');
    final isPdf = lowerName.endsWith('.pdf');
    final extension = lowerName.split('.').last;
    if (!isArchive &&
        !isPdf &&
        extension != 'png' &&
        extension != 'jpg' &&
        extension != 'jpeg') {
      throw VisualArgumentError(
        VisualProblemKind.unsupportedFile,
        'Usa imagenes PNG/JPG, ZIP/CBZ, PDF o DOCX.',
      );
    }

    Directory? pdfTempDirectory;
    try {
      if (isPdf && !kIsWeb) {
        pdfTempDirectory = await (await _supportDirectory()).createTemp(
          'kotoba_pdf_',
        );
      }
      onProgress?.call(
        isArchive
            ? VisualImportPhase.extractingImages
            : VisualImportPhase.extractingPages,
        null,
        null,
      );
      final pages = isArchive
          ? (await compute<Uint8List, List<Map<String, Object?>>>(
                  _extractCbzPages,
                  bytes,
                ))
                .map(
                  (page) => _VisualPage(
                    fileName: page['fileName']! as String,
                    bytes: page['bytes']! as Uint8List,
                    extension: page['extension']! as String,
                  ),
                )
                .toList()
          : isPdf
          ? await _extractPdfPages(
              bytes,
              fileName,
              pdfTempDirectory,
              onProgress,
            )
          : [_VisualPage(fileName: fileName, bytes: bytes)];
      if (pages.isEmpty) {
        throw const VisualFormatException(
          VisualProblemKind.noPages,
          'El archivo no contiene paginas o imagenes PNG/JPG compatibles.',
        );
      }
      if (pages.length > maxPages) {
        throw const VisualFormatException(
          VisualProblemKind.pageCount,
          'El paquete supera el maximo de 1000 paginas.',
        );
      }

      var totalBytes = 0;
      final validatedPages = <_ValidatedPage>[];
      for (var index = 0; index < pages.length; index++) {
        final page = pages[index];
        onProgress?.call(
          VisualImportPhase.validatingPages,
          index,
          pages.length,
        );
        final pageBytes = await page.readBytes();
        if (pageBytes.isEmpty || pageBytes.length > maxPageBytes) {
          throw VisualFormatException(
            VisualProblemKind.pageSize,
            'La pagina ${page.fileName} supera el limite de 50 MB.',
            value: page.fileName,
          );
        }
        totalBytes += pageBytes.length;
        if (totalBytes > maxTotalPageBytes) {
          throw const VisualFormatException(
            VisualProblemKind.totalPagesSize,
            'Las paginas descomprimidas superan el limite de 512 MB.',
          );
        }
        final metadata =
            await compute<Map<String, Object?>, Map<String, Object?>>(
              _validateImagePage,
              {'fileName': page.fileName, 'bytes': pageBytes},
            );
        validatedPages.add(
          _ValidatedPage(
            fileName: page.fileName,
            bytes: page.file == null ? pageBytes : null,
            file: page.file,
            extension: metadata['extension']! as String,
            width: metadata['width']! as int,
            height: metadata['height']! as int,
            hash: metadata['hash']! as String,
            embeddedText: page.embeddedText,
          ),
        );
      }
      onProgress?.call(
        VisualImportPhase.validatingPages,
        pages.length,
        pages.length,
      );

      final existingHashes = <String>{};
      for (final page in validatedPages) {
        final existing =
            await (db.select(db.mediaAssets)
                  ..where(
                    (asset) =>
                        asset.documentId.equals(documentId) &
                        asset.sha256.equals(page.hash),
                  )
                  ..limit(1))
                .getSingleOrNull();
        if (existing != null) existingHashes.add(page.hash);
      }
      final pagesToWrite = validatedPages
          .where((page) => !existingHashes.contains(page.hash))
          .toList();
      if (pagesToWrite.isEmpty) {
        throw VisualStateError(
          VisualProblemKind.duplicatePages,
          'Todas las paginas de este archivo ya estan en el proyecto.',
        );
      }

      final storageDirectory = kIsWeb
          ? null
          : Directory(
              '${(await _supportDirectory()).path}${Platform.pathSeparator}kotoba_media',
            );
      if (storageDirectory != null) {
        await storageDirectory.create(recursive: true);
      }
      final writtenFiles = <File>[];
      final records = <MediaAssetsCompanion>[];
      final browserFiles = <String, Uint8List>{};
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      final existingAssets = await assetsForDocument(documentId);
      final firstPageIndex =
          existingAssets.fold<int>(
            -1,
            (maximum, asset) =>
                asset.pageIndex > maximum ? asset.pageIndex : maximum,
          ) +
          1;
      try {
        for (var index = 0; index < pagesToWrite.length; index++) {
          onProgress?.call(
            VisualImportPhase.savingPages,
            index,
            pagesToWrite.length,
          );
          final page = pagesToWrite[index];
          final id = _uuid.v4();
          final storageName = '$id.${page.extension}';
          final pageBytes = page.bytes ?? await page.file!.readAsBytes();
          if (storageDirectory == null) {
            browserFiles[id] = pageBytes;
          } else {
            final file = File(
              '${storageDirectory.path}${Platform.pathSeparator}$storageName',
            );
            final temporary = File('${file.path}.part');
            writtenFiles.add(temporary);
            await temporary.writeAsBytes(pageBytes, flush: true);
            await temporary.rename(file.path);
            writtenFiles.add(file);
          }
          records.add(
            MediaAssetsCompanion.insert(
              id: id,
              projectId: projectId,
              documentId: Value(documentId),
              originalName: page.fileName,
              storageName: storageName,
              sha256: page.hash,
              mediaType:
                  'image/${page.extension == 'jpg' ? 'jpeg' : page.extension}',
              sourceKind: Value(isPdf ? 'pdf' : 'image'),
              pageIndex: firstPageIndex + index,
              width: page.width,
              height: page.height,
              embeddedText: Value(page.embeddedText),
              createdAt: now,
            ),
          );
        }
        onProgress?.call(
          VisualImportPhase.savingPages,
          pagesToWrite.length,
          pagesToWrite.length,
        );
        await db.transaction(() async {
          await db.batch((batch) => batch.insertAll(db.mediaAssets, records));
          final store = BrowserMediaStore(db);
          for (final entry in browserFiles.entries) {
            await store.write(entry.key, entry.value);
          }
        });
      } catch (error) {
        try {
          for (final file in writtenFiles) {
            if (await file.exists()) await file.delete();
          }
        } catch (cleanupError) {
          throw VisualCleanupError(error, cleanupError);
        }
        rethrow;
      }
      return await assetsForDocument(documentId);
    } finally {
      if (pdfTempDirectory != null && await pdfTempDirectory.exists()) {
        await pdfTempDirectory.delete(recursive: true);
      }
    }
  }

  Future<List<MediaAsset>> importTexFile({
    required String projectId,
    required String documentId,
    required String filePath,
  }) async {
    final texFile = File(filePath);
    if (await texFile.length() > maxInputBytes) {
      throw const VisualFormatException(
        VisualProblemKind.texSize,
        'El archivo TEX supera el limite de 128 MB.',
      );
    }
    final texPath = await texFile.resolveSymbolicLinks();
    final rootPath = await Directory(
      File(texPath).parent.path,
    ).resolveSymbolicLinks();
    final source = await File(texPath).readAsString();
    final includes = RegExp(
      r'\\includegraphics(?:\[[^\]]*\])?\{([^}]+)\}',
    ).allMatches(source);
    final references = includes.map((match) => match.group(1)!.trim()).toSet();
    if (references.isEmpty) {
      throw const VisualFormatException(
        VisualProblemKind.texNoReferences,
        'El archivo TEX no contiene comandos includegraphics.',
      );
    }
    if (references.length > maxPages) {
      throw const VisualFormatException(
        VisualProblemKind.texReferenceCount,
        'El archivo TEX referencia mas de 1000 imagenes.',
      );
    }

    final archive = Archive();
    final usedNames = <String>{};
    var totalImageBytes = 0;
    for (final reference in references) {
      final normalized = reference.replaceAll('\\', Platform.pathSeparator);
      if (File(normalized).isAbsolute ||
          normalized.split(Platform.pathSeparator).contains('..')) {
        throw VisualFormatException(
          VisualProblemKind.texUnsafeReference,
          'Referencia de imagen TEX no segura: $reference',
          value: reference,
        );
      }
      final candidates =
          RegExp(r'\.(png|jpe?g)$', caseSensitive: false).hasMatch(normalized)
          ? [normalized]
          : [
              for (final extension in const ['.png', '.jpg', '.jpeg'])
                '$normalized$extension',
            ];
      File? imageFile;
      for (final candidate in candidates) {
        final file = File('$rootPath${Platform.pathSeparator}$candidate');
        if (await file.exists()) {
          imageFile = file;
          break;
        }
      }
      if (imageFile == null) {
        throw VisualFormatException(
          VisualProblemKind.texMissingImage,
          'No se encontro la imagen TEX: $reference',
          value: reference,
        );
      }
      final resolved = await imageFile.resolveSymbolicLinks();
      final rootPrefix = '$rootPath${Platform.pathSeparator}';
      if (!resolved.toLowerCase().startsWith(rootPrefix.toLowerCase())) {
        throw VisualFormatException(
          VisualProblemKind.texOutsideFolder,
          'La imagen TEX sale de su carpeta: $reference',
          value: reference,
        );
      }
      var name = imageFile.uri.pathSegments.last;
      final stem = name.contains('.')
          ? name.substring(0, name.lastIndexOf('.'))
          : name;
      final suffix = name.contains('.')
          ? name.substring(name.lastIndexOf('.'))
          : '';
      var index = 1;
      while (!usedNames.add(name.toLowerCase())) {
        name = '$stem-$index$suffix';
        index++;
      }
      final imageSize = await imageFile.length();
      if (imageSize <= 0 || imageSize > maxPageBytes) {
        throw VisualFormatException(
          VisualProblemKind.texImageSize,
          'La imagen TEX $reference supera el limite de 50 MB.',
          value: reference,
        );
      }
      totalImageBytes += imageSize;
      if (totalImageBytes > maxTotalPageBytes) {
        throw const VisualFormatException(
          VisualProblemKind.texTotalSize,
          'Las imagenes referenciadas superan el limite de 512 MB.',
        );
      }
      final data = await imageFile.readAsBytes();
      archive.addFile(ArchiveFile(name, data.length, data));
    }

    final encoded = ZipEncoder().encode(archive);
    if (encoded.length > maxInputBytes) {
      throw const VisualFormatException(
        VisualProblemKind.texPackageSize,
        'El paquete de imagenes TEX supera el limite de 128 MB.',
      );
    }
    return importFile(
      projectId: projectId,
      documentId: documentId,
      fileName: 'tex-images.cbz',
      bytes: Uint8List.fromList(encoded),
    );
  }

  Future<void> deleteAsset(MediaAsset asset) async {
    if (kIsWeb) {
      await (db.delete(
        db.mediaAssets,
      )..where((item) => item.id.equals(asset.id))).go();
      return;
    }
    final storageDirectory = Directory(
      '${(await _supportDirectory()).path}${Platform.pathSeparator}kotoba_media',
    );
    final file = File(
      '${storageDirectory.path}${Platform.pathSeparator}${asset.storageName}',
    );
    await db.transaction(() async {
      await (db.delete(
        db.mediaAssets,
      )..where((item) => item.id.equals(asset.id))).go();
      if (await file.exists()) await file.delete();
    });
  }

  Future<String> createRegion({
    required String assetId,
    required double left,
    required double top,
    required double width,
    required double height,
    String? name,
    List<({double x, double y})>? polygon,
  }) async {
    _validateRegion(left, top, width, height, polygon);
    final id = _uuid.v4();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final maxPosition = db.visualRegions.position.max();
    final row =
        await (db.selectOnly(db.visualRegions)
              ..addColumns([maxPosition])
              ..where(db.visualRegions.assetId.equals(assetId)))
            .getSingle();
    await db
        .into(db.visualRegions)
        .insert(
          VisualRegionsCompanion.insert(
            id: id,
            assetId: assetId,
            name: Value(_cleanOptional(name)),
            left: left,
            top: top,
            width: width,
            height: height,
            polygon: Value(_encodePolygon(polygon)),
            position: (row.read(maxPosition) ?? -1) + 1,
            createdAt: now,
          ),
        );
    return id;
  }

  static String? _encodePolygon(List<({double x, double y})>? polygon) =>
      polygon == null
      ? null
      : jsonEncode([
          for (final point in polygon) [point.x, point.y],
        ]);

  static void _validateRegion(
    double left,
    double top,
    double width,
    double height,
    List<({double x, double y})>? polygon,
  ) {
    if (![
      left,
      top,
      width,
      height,
    ].every((value) => value.isFinite && value >= 0 && value <= 1)) {
      throw VisualArgumentError(
        VisualProblemKind.regionOutsidePage,
        'La region debe estar dentro de la pagina.',
      );
    }
    if (width < 0.003 ||
        height < 0.003 ||
        left + width > 1 ||
        top + height > 1) {
      throw VisualArgumentError(
        VisualProblemKind.regionTooSmall,
        'La region es demasiado pequena o sale de la pagina.',
      );
    }
    if (polygon != null &&
        (polygon.length < 3 ||
            polygon.length > 10000 ||
            polygon.any(
              (point) =>
                  !point.x.isFinite ||
                  !point.y.isFinite ||
                  point.x < left ||
                  point.x > left + width + 1e-12 ||
                  point.y < top ||
                  point.y > top + height + 1e-12,
            ))) {
      throw VisualArgumentError(
        VisualProblemKind.invalidContour,
        'El contorno de la region no es valido.',
      );
    }
    if (polygon != null) {
      var twiceArea = 0.0;
      for (var index = 0; index < polygon.length; index++) {
        final current = polygon[index];
        final next = polygon[(index + 1) % polygon.length];
        twiceArea += current.x * next.y - next.x * current.y;
      }
      if (twiceArea.abs() < 0.000002) {
        throw VisualArgumentError(
          VisualProblemKind.contourArea,
          'El contorno debe encerrar una superficie.',
        );
      }
    }
  }

  Future<void> updateRegionPolygon(
    String regionId,
    List<({double x, double y})> polygon,
  ) async {
    if (polygon.length < 3 || polygon.length > 10000) {
      throw VisualArgumentError(
        VisualProblemKind.invalidContour,
        'El contorno de la region no es valido.',
      );
    }
    if (polygon.any(
      (point) =>
          !point.x.isFinite ||
          !point.y.isFinite ||
          point.x < 0 ||
          point.x > 1 ||
          point.y < 0 ||
          point.y > 1,
    )) {
      throw VisualArgumentError(
        VisualProblemKind.contourOutsidePage,
        'El contorno debe estar dentro de la pagina.',
      );
    }
    final left = polygon.map((point) => point.x).reduce(math.min);
    final top = polygon.map((point) => point.y).reduce(math.min);
    final right = polygon.map((point) => point.x).reduce(math.max);
    final bottom = polygon.map((point) => point.y).reduce(math.max);
    final width = right - left;
    final height = bottom - top;
    _validateRegion(left, top, width, height, polygon);
    await db.transaction(() async {
      final region = await (db.select(
        db.visualRegions,
      )..where((item) => item.id.equals(regionId))).getSingle();
      if (region.polygon == null) {
        throw VisualStateError(
          VisualProblemKind.noContour,
          'La region no tiene un contorno de forma libre.',
        );
      }
      final asset = await (db.select(
        db.mediaAssets,
      )..where((item) => item.id.equals(region.assetId))).getSingle();
      await (db.update(
        db.visualRegions,
      )..where((item) => item.id.equals(regionId))).write(
        VisualRegionsCompanion(
          left: Value(left),
          top: Value(top),
          width: Value(width),
          height: Value(height),
          polygon: Value(_encodePolygon(polygon)),
        ),
      );
      await (db.update(
        db.projects,
      )..where((project) => project.id.equals(asset.projectId))).write(
        ProjectsCompanion(
          updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
        ),
      );
    });
  }

  Future<void> deleteRegion(String regionId) async {
    await (db.delete(
      db.visualRegions,
    )..where((region) => region.id.equals(regionId))).go();
  }

  Future<void> setSegmentsForRegion(
    String regionId,
    List<String> segmentIds,
  ) async {
    final region = await (db.select(
      db.visualRegions,
    )..where((item) => item.id.equals(regionId))).getSingle();
    final asset = await (db.select(
      db.mediaAssets,
    )..where((item) => item.id.equals(region.assetId))).getSingle();
    final uniqueIds = segmentIds.toSet().toList();
    for (final id in uniqueIds) {
      final segment =
          await (db.select(db.segments)..where(
                (item) => item.id.equals(id) & item.isActive.equals(true),
              ))
              .getSingleOrNull();
      if (segment == null || segment.documentId != asset.documentId) {
        throw VisualArgumentError(
          VisualProblemKind.invalidRegionLink,
          'Vincula la region solo con segmentos activos del mismo documento.',
        );
      }
    }
    await db.transaction(() async {
      await (db.delete(
        db.segmentVisualLinks,
      )..where((link) => link.regionId.equals(regionId))).go();
      for (var index = 0; index < uniqueIds.length; index++) {
        await db
            .into(db.segmentVisualLinks)
            .insert(
              SegmentVisualLinksCompanion.insert(
                segmentId: uniqueIds[index],
                regionId: regionId,
                position: index,
              ),
            );
      }
      await (db.update(
        db.projects,
      )..where((project) => project.id.equals(asset.projectId))).write(
        ProjectsCompanion(
          updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
        ),
      );
    });
  }

  Future<String> managedPath(MediaAsset asset) async {
    final directory = await _supportDirectory();
    return '${directory.path}${Platform.pathSeparator}kotoba_media'
        '${Platform.pathSeparator}${asset.storageName}';
  }

  Future<Uint8List> readAssetBytes(MediaAsset asset) async {
    if (kIsWeb) return BrowserMediaStore(db).read(asset.id);
    return File(await managedPath(asset)).readAsBytes();
  }

  static String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

Future<List<_VisualPage>> _extractPdfPages(
  Uint8List bytes,
  String fileName,
  Directory? outputDirectory,
  void Function(VisualImportPhase phase, int? current, int? total)? onProgress,
) async {
  final document = await PdfDocument.openData(bytes, sourceName: fileName);
  try {
    if (document.pages.isEmpty) {
      throw const VisualFormatException(
        VisualProblemKind.pdfNoPages,
        'El PDF no contiene paginas.',
      );
    }
    if (document.pages.length > VisualAssetRepository.maxPages) {
      throw const VisualFormatException(
        VisualProblemKind.pdfPageCount,
        'El PDF supera el maximo de 1000 paginas.',
      );
    }
    final stem = fileName.contains('.')
        ? fileName.substring(0, fileName.lastIndexOf('.'))
        : fileName;
    final pages = <_VisualPage>[];
    var totalBytes = 0;
    for (final page in document.pages) {
      onProgress?.call(
        VisualImportPhase.extractingPdf,
        page.pageNumber - 1,
        document.pages.length,
      );
      if (!page.width.isFinite ||
          !page.height.isFinite ||
          page.width <= 0 ||
          page.height <= 0) {
        throw VisualFormatException(
          VisualProblemKind.pdfInvalidDimensions,
          'Dimensiones invalidas en la pagina ${page.pageNumber}.',
          value: '${page.pageNumber}',
        );
      }
      final scale = math.min(
        2.0,
        math.min(
          VisualAssetRepository.maxPdfDimension /
              math.max(page.width, page.height),
          math.sqrt(
            VisualAssetRepository.maxRenderedPdfPixels /
                (page.width * page.height),
          ),
        ),
      );
      final width = math.max(1, (page.width * scale).round());
      final height = math.max(1, (page.height * scale).round());
      final rendered = await page.render(
        width: width,
        height: height,
        fullWidth: width.toDouble(),
        fullHeight: height.toDouble(),
      );
      if (rendered == null) {
        throw VisualFormatException(
          VisualProblemKind.pdfRender,
          'No se pudo renderizar la pagina ${page.pageNumber}.',
          value: '${page.pageNumber}',
        );
      }
      try {
        final structured = await page.loadStructuredText();
        final embeddedText = encodePdfTextLines(
          extractPdfTextLines(
            structured,
            pageWidth: page.width,
            pageHeight: page.height,
            imageWidth: rendered.width,
            imageHeight: rendered.height,
            coordinatesSupported: page.rotation.index == 0,
          ),
        );
        final encoded = await compute(_encodePdfPage, (
          pixels: Uint8List.fromList(rendered.pixels),
          width: rendered.width,
          height: rendered.height,
        ));
        if (encoded.length > VisualAssetRepository.maxPageBytes) {
          throw VisualFormatException(
            VisualProblemKind.pageSize,
            'La pagina ${page.pageNumber} supera el limite de 50 MB.',
            value: '${page.pageNumber}',
          );
        }
        totalBytes += encoded.length;
        if (totalBytes > VisualAssetRepository.maxTotalPageBytes) {
          throw const VisualFormatException(
            VisualProblemKind.totalPagesSize,
            'Las paginas descomprimidas superan el limite de 512 MB.',
          );
        }
        final pageName =
            '$stem-page-${page.pageNumber.toString().padLeft(4, '0')}.png';
        final pageFile = outputDirectory == null
            ? null
            : File('${outputDirectory.path}${Platform.pathSeparator}$pageName');
        if (pageFile != null) await pageFile.writeAsBytes(encoded, flush: true);
        pages.add(
          _VisualPage(
            fileName: pageName,
            file: pageFile,
            bytes: pageFile == null ? encoded : null,
            extension: 'png',
            embeddedText: embeddedText,
          ),
        );
      } finally {
        rendered.dispose();
      }
    }
    onProgress?.call(
      VisualImportPhase.extractingPdf,
      document.pages.length,
      document.pages.length,
    );
    return pages;
  } finally {
    await document.dispose();
  }
}

Uint8List _encodePdfPage(({Uint8List pixels, int width, int height}) page) {
  final decoded = image.Image.fromBytes(
    width: page.width,
    height: page.height,
    bytes: page.pixels.buffer,
    numChannels: 4,
    order: image.ChannelOrder.bgra,
  );
  return Uint8List.fromList(image.encodePng(decoded));
}

List<Map<String, Object?>> _extractCbzPages(Uint8List bytes) {
  final archive = ZipDecoder().decodeBytes(
    bytes,
    verify: true,
    throwOnError: true,
  );
  if (archive.files.length > VisualAssetRepository.maxPages * 4) {
    throw const VisualFormatException(
      VisualProblemKind.archiveFileCount,
      'El paquete contiene demasiados archivos.',
    );
  }
  var totalDeclaredSize = 0;
  final pages = <Map<String, Object?>>[];
  for (final file in archive.files) {
    final path = file.name.replaceAll('\\', '/');
    final parts = path.split('/');
    if (path.startsWith('/') ||
        parts.any((part) => part == '..' || part == '.') ||
        file.isSymbolicLink ||
        file.isHardLink) {
      throw VisualFormatException(
        VisualProblemKind.archiveUnsafePath,
        'El paquete contiene una ruta no segura: ${file.name}',
        value: file.name,
      );
    }
    if (!file.isFile) continue;
    final extension = path.split('.').last.toLowerCase();
    if (extension != 'png' && extension != 'jpg' && extension != 'jpeg') {
      continue;
    }
    if (file.size <= 0 || file.size > VisualAssetRepository.maxPageBytes) {
      throw VisualFormatException(
        VisualProblemKind.archivePageSize,
        'La pagina ${file.name} tiene un tamano no valido.',
        value: file.name,
      );
    }
    totalDeclaredSize += file.size;
    if (totalDeclaredSize > VisualAssetRepository.maxTotalPageBytes) {
      throw const VisualFormatException(
        VisualProblemKind.archiveTotalSize,
        'El contenido descomprimido supera el limite de 512 MB.',
      );
    }
    final data = file.readBytes();
    if (data == null) {
      throw VisualFormatException(
        VisualProblemKind.archiveExtract,
        'No se pudo extraer ${file.name}.',
        value: file.name,
      );
    }
    pages.add({
      'fileName': path.split('/').last,
      'extension': extension,
      'bytes': data,
    });
  }
  pages.sort((left, right) {
    String normalize(String value) => value.toLowerCase().replaceAllMapped(
      RegExp(r'\d+'),
      (match) => match[0]!.padLeft(12, '0'),
    );
    return normalize(
      left['fileName']! as String,
    ).compareTo(normalize(right['fileName']! as String));
  });
  return pages;
}

Map<String, Object?> _validateImagePage(Map<String, Object?> input) {
  final fileName = input['fileName']! as String;
  final bytes = input['bytes']! as Uint8List;
  final decoder = image.findDecoderForData(bytes);
  final info = decoder?.startDecode(bytes);
  if (decoder == null || info == null) {
    throw VisualFormatException(
      VisualProblemKind.invalidImage,
      '$fileName no es una imagen PNG/JPG valida.',
      value: fileName,
    );
  }
  if (info.width <= 0 ||
      info.height <= 0 ||
      info.width * info.height > VisualAssetRepository.maxPixels) {
    throw VisualFormatException(
      VisualProblemKind.imagePixelLimit,
      '$fileName supera el limite de pixeles.',
      value: fileName,
    );
  }
  if (decoder.decodeFrame(0) == null) {
    throw VisualFormatException(
      VisualProblemKind.imageDecode,
      '$fileName no se pudo decodificar.',
      value: fileName,
    );
  }
  final extension = switch (decoder.format) {
    image.ImageFormat.png => 'png',
    image.ImageFormat.jpg => 'jpg',
    _ => throw VisualFormatException(
      VisualProblemKind.imageFormat,
      '$fileName no usa el formato PNG o JPG admitido.',
      value: fileName,
    ),
  };
  return {
    'extension': extension,
    'width': info.width,
    'height': info.height,
    'hash': sha256.convert(bytes).toString(),
  };
}

class _VisualPage {
  const _VisualPage({
    required this.fileName,
    this.bytes,
    this.file,
    this.extension,
    this.embeddedText,
  });

  final String fileName;
  final Uint8List? bytes;
  final File? file;
  final String? extension;
  final String? embeddedText;

  Future<Uint8List> readBytes() async => bytes ?? await file!.readAsBytes();
}

class _ValidatedPage {
  const _ValidatedPage({
    required this.fileName,
    required this.bytes,
    required this.file,
    required this.extension,
    required this.width,
    required this.height,
    required this.hash,
    required this.embeddedText,
  });

  final String fileName;
  final Uint8List? bytes;
  final File? file;
  final String extension;
  final int width;
  final int height;
  final String hash;
  final String? embeddedText;
}
