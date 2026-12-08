import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/projects/data/project_backup_repository.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';

void main() {
  late KotobaDatabase sourceDb;
  late KotobaDatabase restoredDb;
  late Directory supportDirectory;
  late Directory restoredSupportDirectory;
  var sourceClosed = false;
  var restoredDbCreated = false;

  setUp(() async {
    sourceDb = KotobaDatabase(NativeDatabase.memory());
    sourceClosed = false;
    restoredDbCreated = false;
    supportDirectory = await Directory.systemTemp.createTemp('kotoba-backup-');
    restoredSupportDirectory = await Directory.systemTemp.createTemp(
      'kotoba-restore-',
    );
  });

  tearDown(() async {
    if (!sourceClosed) await sourceDb.close();
    if (restoredDbCreated) await restoredDb.close();
    await supportDirectory.delete(recursive: true);
    await restoredSupportDirectory.delete(recursive: true);
  });

  test(
    'respalda y restaura proyectos sin acceder a archivos visuales',
    () async {
      await ProjectRepository(sourceDb).create(
        name: 'Proyecto sin imagenes',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      Future<Directory> unavailableDirectory() async =>
          throw StateError('El sistema de archivos no esta disponible');
      final bytes = await ProjectBackupRepository(
        sourceDb,
        supportDirectory: unavailableDirectory,
      ).createBackup();
      restoredDb = KotobaDatabase(NativeDatabase.memory());
      restoredDbCreated = true;
      final initial = Completer<void>();
      final updated = Completer<void>();
      final subscription = ProjectRepository(restoredDb).watchAll().listen((
        projects,
      ) {
        if (projects.isEmpty && !initial.isCompleted) initial.complete();
        if (projects.isNotEmpty && !updated.isCompleted) updated.complete();
      });
      await initial.future;
      await ProjectBackupRepository(
        restoredDb,
        supportDirectory: unavailableDirectory,
      ).restoreBackup(bytes);
      await updated.future.timeout(const Duration(seconds: 5));
      await subscription.cancel();
      expect(
        (await restoredDb.select(restoredDb.projects).getSingle()).name,
        'Proyecto sin imagenes',
      );
    },
  );

  test(
    'restaura tablas en una biblioteca vacia y no sobrescribe datos',
    () async {
      final projectId = await ProjectRepository(sourceDb).create(
        name: 'Proyecto de respaldo',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final document = await sourceDb.select(sourceDb.documents).getSingle();
      await SegmentRepository(sourceDb).addSegments(document.id, ['Hello, 世界']);
      const storageName = 'visual-test.png';
      final mediaBytes = [1, 2, 3, 4];
      final mediaDirectory = Directory(
        '${supportDirectory.path}${Platform.pathSeparator}kotoba_media',
      )..createSync(recursive: true);
      await File(
        '${mediaDirectory.path}${Platform.pathSeparator}$storageName',
      ).writeAsBytes(mediaBytes);
      await sourceDb
          .into(sourceDb.mediaAssets)
          .insert(
            MediaAssetsCompanion.insert(
              id: 'asset1',
              projectId: projectId,
              documentId: Value(document.id),
              originalName: storageName,
              storageName: storageName,
              sha256: sha256.convert(mediaBytes).toString(),
              mediaType: 'image/png',
              pageIndex: 0,
              width: 2,
              height: 2,
              createdAt: 1,
            ),
          );
      await sourceDb
          .into(sourceDb.visualRegions)
          .insert(
            VisualRegionsCompanion.insert(
              id: 'region1',
              assetId: 'asset1',
              left: 0.1,
              top: 0.2,
              width: 0.4,
              height: 0.3,
              polygon: const Value('[[0.1,0.2],[0.5,0.2],[0.3,0.5]]'),
              position: 0,
              createdAt: 1,
            ),
          );

      final backup = ProjectBackupRepository(
        sourceDb,
        supportDirectory: () async => supportDirectory,
      );
      final bytes = await backup.createBackup();
      await sourceDb.close();
      sourceClosed = true;
      restoredDb = KotobaDatabase(NativeDatabase.memory());
      restoredDbCreated = true;
      final restore = ProjectBackupRepository(
        restoredDb,
        supportDirectory: () async => restoredSupportDirectory,
      );
      await restore.restoreBackup(bytes);

      expect(await restoredDb.select(restoredDb.projects).get(), hasLength(1));
      expect(
        (await restoredDb.select(restoredDb.projects).getSingle()).id,
        projectId,
      );
      expect(
        (await restoredDb.select(restoredDb.segments).getSingle()).sourceText,
        'Hello, 世界',
      );
      final restoredMedia = File(
        '${restoredSupportDirectory.path}${Platform.pathSeparator}kotoba_media'
        '${Platform.pathSeparator}$storageName',
      );
      expect(await restoredMedia.readAsBytes(), mediaBytes);
      expect(
        (await restoredDb.select(restoredDb.visualRegions).getSingle()).polygon,
        '[[0.1,0.2],[0.5,0.2],[0.3,0.5]]',
      );
      await expectLater(restore.restoreBackup(bytes), throwsStateError);
    },
  );

  test('restaura respaldos v6 con regiones rectangulares', () async {
    final projectId = await ProjectRepository(sourceDb).create(
      name: 'Proyecto anterior',
      sourceLanguage: 'en',
      targetLanguage: 'es',
    );
    final document = await sourceDb.select(sourceDb.documents).getSingle();
    const bytes = [1, 2, 3];
    final mediaDirectory = Directory(
      '${supportDirectory.path}${Platform.pathSeparator}kotoba_media',
    )..createSync(recursive: true);
    await File(
      '${mediaDirectory.path}${Platform.pathSeparator}old.png',
    ).writeAsBytes(bytes);
    await sourceDb
        .into(sourceDb.mediaAssets)
        .insert(
          MediaAssetsCompanion.insert(
            id: 'old-asset',
            projectId: projectId,
            documentId: Value(document.id),
            originalName: 'old.png',
            storageName: 'old.png',
            sha256: sha256.convert(bytes).toString(),
            mediaType: 'image/png',
            pageIndex: 0,
            width: 2,
            height: 2,
            createdAt: 1,
          ),
        );
    await sourceDb
        .into(sourceDb.visualRegions)
        .insert(
          VisualRegionsCompanion.insert(
            id: 'old-region',
            assetId: 'old-asset',
            left: 0.1,
            top: 0.1,
            width: 0.5,
            height: 0.5,
            position: 0,
            createdAt: 1,
          ),
        );
    final current = await ProjectBackupRepository(
      sourceDb,
      supportDirectory: () async => supportDirectory,
    ).createBackup();
    final decoded = ZipDecoder().decodeBytes(current);
    final files = {
      for (final file in decoded.files)
        file.name: Uint8List.fromList(file.content as List<int>),
    };
    final rows =
        jsonDecode(utf8.decode(files['tables/visual_regions.json']!)) as List;
    for (final row in rows) {
      (row as Map<String, dynamic>).remove('polygon');
    }
    final regions = Uint8List.fromList(utf8.encode(jsonEncode(rows)));
    files['tables/visual_regions.json'] = regions;
    final assets =
        jsonDecode(utf8.decode(files['tables/media_assets.json']!)) as List;
    for (final row in assets) {
      (row as Map<String, dynamic>).remove('embedded_text');
      row.remove('source_kind');
    }
    final oldAssets = Uint8List.fromList(utf8.encode(jsonEncode(assets)));
    files['tables/media_assets.json'] = oldAssets;
    final documents =
        jsonDecode(utf8.decode(files['tables/documents.json']!)) as List;
    for (final row in documents) {
      (row as Map<String, dynamic>).remove('tagged_xliff');
    }
    final oldDocuments = Uint8List.fromList(utf8.encode(jsonEncode(documents)));
    files['tables/documents.json'] = oldDocuments;
    final manifest =
        jsonDecode(utf8.decode(files['manifest.json']!))
            as Map<String, dynamic>;
    manifest['schemaVersion'] = 6;
    (manifest['files'] as Map<String, dynamic>)['tables/visual_regions.json'] =
        {'size': regions.length, 'sha256': sha256.convert(regions).toString()};
    (manifest['files'] as Map<String, dynamic>)['tables/media_assets.json'] = {
      'size': oldAssets.length,
      'sha256': sha256.convert(oldAssets).toString(),
    };
    (manifest['files'] as Map<String, dynamic>)['tables/documents.json'] = {
      'size': oldDocuments.length,
      'sha256': sha256.convert(oldDocuments).toString(),
    };
    files['manifest.json'] = Uint8List.fromList(
      utf8.encode(jsonEncode(manifest)),
    );
    final archive = Archive();
    for (final entry in files.entries) {
      archive.addFile(ArchiveFile(entry.key, entry.value.length, entry.value));
    }
    await sourceDb.close();
    sourceClosed = true;
    restoredDb = KotobaDatabase(NativeDatabase.memory());
    restoredDbCreated = true;
    await ProjectBackupRepository(
      restoredDb,
      supportDirectory: () async => restoredSupportDirectory,
    ).restoreBackup(Uint8List.fromList(ZipEncoder().encode(archive)));
    final restored = await restoredDb
        .select(restoredDb.visualRegions)
        .getSingle();
    expect(restored.id, 'old-region');
    expect(restored.polygon, isNull);
    expect(restored.width, 0.5);
    expect(
      (await restoredDb.select(restoredDb.mediaAssets).getSingle()).sourceKind,
      'unknown',
    );
  });

  test('restaura respaldo v9 identificando PDF con texto incrustado', () async {
    final projectId = await ProjectRepository(
      sourceDb,
    ).create(name: 'Proyecto v9', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await sourceDb.select(sourceDb.documents).getSingle();
    const bytes = [1, 2, 3];
    final mediaDirectory = Directory(
      '${supportDirectory.path}${Platform.pathSeparator}kotoba_media',
    )..createSync(recursive: true);
    await File(
      '${mediaDirectory.path}${Platform.pathSeparator}old.png',
    ).writeAsBytes(bytes);
    await sourceDb
        .into(sourceDb.mediaAssets)
        .insert(
          MediaAssetsCompanion.insert(
            id: 'pdf-page',
            projectId: projectId,
            documentId: Value(document.id),
            originalName: 'page.png',
            storageName: 'old.png',
            sha256: sha256.convert(bytes).toString(),
            mediaType: 'image/png',
            pageIndex: 0,
            width: 2,
            height: 2,
            createdAt: 1,
            embeddedText: const Value('[]'),
          ),
        );
    final current = await ProjectBackupRepository(
      sourceDb,
      supportDirectory: () async => supportDirectory,
    ).createBackup();
    final decoded = ZipDecoder().decodeBytes(current);
    final files = {
      for (final file in decoded.files)
        file.name: Uint8List.fromList(file.content as List<int>),
    };
    final assets =
        jsonDecode(utf8.decode(files['tables/media_assets.json']!)) as List;
    for (final row in assets) {
      (row as Map<String, dynamic>).remove('source_kind');
    }
    final oldAssets = Uint8List.fromList(utf8.encode(jsonEncode(assets)));
    files['tables/media_assets.json'] = oldAssets;
    final manifest =
        jsonDecode(utf8.decode(files['manifest.json']!))
            as Map<String, dynamic>;
    manifest['schemaVersion'] = 9;
    (manifest['files'] as Map<String, dynamic>)['tables/media_assets.json'] = {
      'size': oldAssets.length,
      'sha256': sha256.convert(oldAssets).toString(),
    };
    files['manifest.json'] = Uint8List.fromList(
      utf8.encode(jsonEncode(manifest)),
    );
    final oldArchive = Archive();
    for (final entry in files.entries) {
      oldArchive.addFile(
        ArchiveFile(entry.key, entry.value.length, entry.value),
      );
    }
    await sourceDb.close();
    sourceClosed = true;
    restoredDb = KotobaDatabase(NativeDatabase.memory());
    restoredDbCreated = true;
    await ProjectBackupRepository(
      restoredDb,
      supportDirectory: () async => restoredSupportDirectory,
    ).restoreBackup(Uint8List.fromList(ZipEncoder().encode(oldArchive)));
    expect(
      (await restoredDb.select(restoredDb.mediaAssets).getSingle()).sourceKind,
      'pdf',
    );
  });

  test('restaura respaldo v8 sin columna XLIFF', () async {
    await ProjectRepository(
      sourceDb,
    ).create(name: 'Proyecto v8', sourceLanguage: 'en', targetLanguage: 'es');
    final document = await sourceDb.select(sourceDb.documents).getSingle();
    await SegmentRepository(sourceDb).addSegments(document.id, ['Hello']);
    final current = await ProjectBackupRepository(
      sourceDb,
      supportDirectory: () async => supportDirectory,
    ).createBackup();
    final archive = ZipDecoder().decodeBytes(current);
    final files = {
      for (final file in archive.files)
        file.name: Uint8List.fromList(file.content as List<int>),
    };
    final documents =
        jsonDecode(utf8.decode(files['tables/documents.json']!)) as List;
    for (final row in documents) {
      (row as Map<String, dynamic>).remove('tagged_xliff');
    }
    final oldDocuments = Uint8List.fromList(utf8.encode(jsonEncode(documents)));
    files['tables/documents.json'] = oldDocuments;
    final manifest =
        jsonDecode(utf8.decode(files['manifest.json']!))
            as Map<String, dynamic>;
    manifest['schemaVersion'] = 8;
    (manifest['files'] as Map<String, dynamic>)['tables/documents.json'] = {
      'size': oldDocuments.length,
      'sha256': sha256.convert(oldDocuments).toString(),
    };
    files['manifest.json'] = Uint8List.fromList(
      utf8.encode(jsonEncode(manifest)),
    );
    final oldArchive = Archive();
    for (final entry in files.entries) {
      oldArchive.addFile(
        ArchiveFile(entry.key, entry.value.length, entry.value),
      );
    }
    await sourceDb.close();
    sourceClosed = true;
    restoredDb = KotobaDatabase(NativeDatabase.memory());
    restoredDbCreated = true;
    await ProjectBackupRepository(
      restoredDb,
      supportDirectory: () async => restoredSupportDirectory,
    ).restoreBackup(Uint8List.fromList(ZipEncoder().encode(oldArchive)));
    expect(
      (await restoredDb.select(restoredDb.documents).getSingle()).taggedXliff,
      isNull,
    );
    expect(
      (await restoredDb.select(restoredDb.segments).getSingle()).sourceText,
      'Hello',
    );
  });
}
