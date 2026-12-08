import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';

import '../../../core/database/kotoba_database.dart';
import '../../../core/database/browser_media_store.dart';
import 'backup_problem.dart';

class ProjectBackupRepository {
  ProjectBackupRepository(
    this.db, {
    Future<Directory> Function()? supportDirectory,
  }) : _supportDirectory = supportDirectory ?? getApplicationSupportDirectory;

  final KotobaDatabase db;
  final Future<Directory> Function() _supportDirectory;

  static const maxBackupBytes = 512 * 1024 * 1024;
  static const _manifestPath = 'manifest.json';

  Future<Uint8List> createBackup() async {
    final files = <String, Uint8List>{};
    final tables = db.allTables.toList();
    final snapshot = await db.transaction(() async {
      final tableFiles = <String, Uint8List>{};
      for (final table in tables) {
        final name = table.actualTableName;
        final rows = await db.customSelect('SELECT * FROM "$name"').get();
        tableFiles['tables/$name.json'] = Uint8List.fromList(
          utf8.encode(jsonEncode(rows.map((row) => row.data).toList())),
        );
      }
      final assets = await db.select(db.mediaAssets).get();
      if (kIsWeb) {
        final store = BrowserMediaStore(db);
        for (final asset in assets) {
          final bytes = await store.read(asset.id);
          if (sha256.convert(bytes).toString() != asset.sha256) {
            throw BackupFileSystemException(
              BackupProblemKind.corruptVisual,
              'Un archivo visual no coincide con su huella; respaldo cancelado.',
              asset.storageName,
            );
          }
          tableFiles['media/${asset.storageName}'] = bytes;
        }
      }
      return (tableFiles, assets);
    });
    files.addAll(snapshot.$1);
    final assets = snapshot.$2;
    final mediaDirectory = kIsWeb || assets.isEmpty
        ? null
        : await _mediaDirectory();
    if (!kIsWeb) {
      for (final asset in assets) {
        final file = File(
          '${mediaDirectory!.path}${Platform.pathSeparator}${asset.storageName}',
        );
        if (!await file.exists()) {
          throw BackupFileSystemException(
            BackupProblemKind.missingVisual,
            'Falta un archivo visual; no se puede respaldar sin perder datos.',
            file.path,
          );
        }
        final bytes = await file.readAsBytes();
        if (sha256.convert(bytes).toString() != asset.sha256) {
          throw BackupFileSystemException(
            BackupProblemKind.corruptVisual,
            'Un archivo visual no coincide con su huella; respaldo cancelado.',
            file.path,
          );
        }
        files['media/${asset.storageName}'] = bytes;
      }
    }

    final manifest = {
      'format': 'kotoba-backup',
      'schemaVersion': db.schemaVersion,
      'files': {
        for (final entry in files.entries)
          entry.key: {
            'size': entry.value.length,
            'sha256': sha256.convert(entry.value).toString(),
          },
      },
    };
    final manifestBytes = Uint8List.fromList(utf8.encode(jsonEncode(manifest)));
    final archive = Archive()
      ..addFile(
        ArchiveFile(_manifestPath, manifestBytes.length, manifestBytes),
      );
    for (final entry in files.entries) {
      archive.addFile(ArchiveFile(entry.key, entry.value.length, entry.value));
    }
    final output = ZipEncoder().encode(archive);
    if (output.length > maxBackupBytes) {
      throw BackupStateError(
        BackupProblemKind.sizeLimit,
        'El respaldo supera el limite de 512 MB.',
      );
    }
    return Uint8List.fromList(output);
  }

  Future<void> restoreBackup(Uint8List bytes) async {
    if (bytes.isEmpty || bytes.length > maxBackupBytes) {
      throw BackupArgumentError(
        BackupProblemKind.invalidSize,
        'El respaldo debe pesar como maximo 512 MB.',
      );
    }
    final archive = ZipDecoder().decodeBytes(
      bytes,
      verify: true,
      throwOnError: true,
    );
    final archiveFiles = <String, ArchiveFile>{};
    var totalUncompressedBytes = 0;
    for (final file in archive.files) {
      final path = file.name.replaceAll('\\', '/');
      totalUncompressedBytes += file.size;
      if (!file.isFile ||
          file.size < 0 ||
          totalUncompressedBytes > maxBackupBytes ||
          path.startsWith('/') ||
          path.split('/').any((part) => part == '..' || part == '.') ||
          file.isSymbolicLink ||
          file.isHardLink ||
          archiveFiles.containsKey(path)) {
        throw const BackupFormatException(
          BackupProblemKind.invalidPaths,
          'El respaldo contiene rutas invalidas.',
        );
      }
      archiveFiles[path] = file;
    }

    final manifestFile = archiveFiles.remove(_manifestPath);
    if (manifestFile == null) {
      throw const BackupFormatException(
        BackupProblemKind.missingManifest,
        'El archivo no contiene un manifiesto.',
      );
    }
    final manifest = jsonDecode(utf8.decode(manifestFile.content as List<int>));
    if (manifest is! Map<String, dynamic> ||
        manifest['format'] != 'kotoba-backup' ||
        (manifest['schemaVersion'] != db.schemaVersion &&
            manifest['schemaVersion'] != 9 &&
            manifest['schemaVersion'] != 8 &&
            manifest['schemaVersion'] != 7 &&
            manifest['schemaVersion'] != 6) ||
        manifest['files'] is! Map<String, dynamic>) {
      throw const BackupFormatException(
        BackupProblemKind.incompatible,
        'El respaldo no es compatible con esta version de Kotoba.',
      );
    }

    final expected = manifest['files'] as Map<String, dynamic>;
    if (expected.length != archiveFiles.length ||
        expected.keys
            .toSet()
            .difference(archiveFiles.keys.toSet())
            .isNotEmpty) {
      throw const BackupFormatException(
        BackupProblemKind.incomplete,
        'El respaldo esta incompleto.',
      );
    }
    final contents = <String, Uint8List>{};
    for (final entry in expected.entries) {
      final path = entry.key;
      if (path.startsWith('tables/')) {
        final tableName = path
            .substring('tables/'.length)
            .replaceAll('.json', '');
        if (!db.allTables.any((table) => table.actualTableName == tableName)) {
          throw const BackupFormatException(
            BackupProblemKind.unknownTable,
            'El respaldo contiene una tabla desconocida.',
          );
        }
      } else if (!path.startsWith('media/')) {
        throw const BackupFormatException(
          BackupProblemKind.forbiddenFile,
          'El respaldo contiene un archivo no permitido.',
        );
      }

      final archiveFile = archiveFiles[path]!;
      final data = Uint8List.fromList(archiveFile.content as List<int>);
      final metadata = entry.value;
      if (metadata is! Map<String, dynamic> ||
          metadata['size'] != data.length ||
          metadata['sha256'] != sha256.convert(data).toString()) {
        throw BackupFormatException(
          BackupProblemKind.integrity,
          'No coincide la integridad de "$path".',
          value: path,
        );
      }
      contents[path] = data;
    }

    final assetRows = jsonDecode(
      utf8.decode(contents['tables/media_assets.json']!),
    );
    if (assetRows is! List<dynamic>) {
      throw const BackupFormatException(
        BackupProblemKind.invalidMediaTable,
        'La tabla de archivos visuales es invalida.',
      );
    }
    final referencedMedia = <String, String>{};
    for (final row in assetRows) {
      if (row is! Map<String, dynamic> ||
          row['storage_name'] is! String ||
          row['sha256'] is! String) {
        throw const BackupFormatException(
          BackupProblemKind.invalidMediaReference,
          'Referencia multimedia invalida.',
        );
      }
      final name = row['storage_name'] as String;
      if (referencedMedia.containsKey(name)) {
        throw const BackupFormatException(
          BackupProblemKind.duplicateMedia,
          'Nombre multimedia duplicado.',
        );
      }
      referencedMedia[name] = row['sha256'] as String;
    }
    final backedMedia = contents.keys
        .where((path) => path.startsWith('media/'))
        .map((path) => path.substring('media/'.length))
        .toSet();
    final referencedNames = referencedMedia.keys.toSet();
    if (referencedNames.difference(backedMedia).isNotEmpty ||
        backedMedia.difference(referencedNames).isNotEmpty) {
      throw const BackupFormatException(
        BackupProblemKind.missingMedia,
        'Faltan archivos visuales en el respaldo.',
      );
    }
    for (final entry in referencedMedia.entries) {
      final data = contents['media/${entry.key}']!;
      if (sha256.convert(data).toString() != entry.value) {
        throw BackupFormatException(
          BackupProblemKind.invalidMediaHash,
          'No coincide la huella del archivo ${entry.key}.',
          value: entry.key,
        );
      }
    }

    final projectCount = await db
        .customSelect('SELECT COUNT(*) AS count FROM projects')
        .getSingle();
    if (projectCount.read<int>('count') != 0) {
      throw BackupStateError(
        BackupProblemKind.libraryNotEmpty,
        'La restauracion solo se permite en una biblioteca vacia; '
        'exporta un respaldo y no se sobrescribiran datos.',
      );
    }

    final tableNames = db.allTables
        .map((table) => table.actualTableName)
        .toList();
    for (final tableName in tableNames) {
      if (!contents.containsKey('tables/$tableName.json')) {
        throw BackupFormatException(
          BackupProblemKind.missingTable,
          'Falta la tabla "$tableName" en el respaldo.',
          value: tableName,
        );
      }
    }

    final writtenMedia = <File>[];
    final mediaEntries = contents.entries
        .where((entry) => entry.key.startsWith('media/'))
        .toList();
    final mediaDirectory = kIsWeb || mediaEntries.isEmpty
        ? null
        : await _mediaDirectory();
    if (mediaDirectory != null) {
      await mediaDirectory.create(recursive: true);
    }
    try {
      for (final entry in mediaEntries) {
        final name = entry.key.substring('media/'.length);
        if (name.isEmpty || name.contains('/') || name.contains('\\')) {
          throw const BackupFormatException(
            BackupProblemKind.invalidMediaName,
            'Nombre de archivo multimedia invalido.',
          );
        }
        if (kIsWeb) continue;
        final file = File(
          '${mediaDirectory!.path}${Platform.pathSeparator}$name',
        );
        if (await file.exists()) {
          throw BackupFileSystemException(
            BackupProblemKind.existingFile,
            'El archivo ya existe; no se sobrescribio.',
            file.path,
          );
        }
        final temporary = File('${file.path}.part');
        await temporary.writeAsBytes(entry.value, flush: true);
        await temporary.rename(file.path);
        writtenMedia.add(file);
      }

      await db.transaction(() async {
        final currentProjectCount = await db
            .customSelect('SELECT COUNT(*) AS count FROM projects')
            .getSingle();
        if (currentProjectCount.read<int>('count') != 0) {
          throw BackupStateError(
            BackupProblemKind.libraryChanged,
            'La biblioteca dejo de estar vacia; no se modificaron sus datos.',
          );
        }
        for (final tableName in tableNames) {
          final tableRows = jsonDecode(
            utf8.decode(contents['tables/$tableName.json']!),
          );
          if (tableRows is! List<dynamic>) {
            throw BackupFormatException(
              BackupProblemKind.invalidTable,
              'Datos invalidos en "$tableName".',
              value: tableName,
            );
          }
          final columns = await db
              .customSelect('PRAGMA table_info("$tableName")')
              .get();
          final columnNames = columns
              .map((row) => row.read<String>('name'))
              .toList();
          for (final rawRow in tableRows) {
            if (manifest['schemaVersion'] != 9 &&
                tableName == 'documents' &&
                rawRow is Map<String, dynamic> &&
                !rawRow.containsKey('tagged_xliff')) {
              rawRow['tagged_xliff'] = null;
            }
            if (manifest['schemaVersion'] == 6 &&
                tableName == 'visual_regions' &&
                rawRow is Map<String, dynamic> &&
                !rawRow.containsKey('polygon')) {
              rawRow['polygon'] = null;
            }
            if ((manifest['schemaVersion'] == 6 ||
                    manifest['schemaVersion'] == 7) &&
                tableName == 'media_assets' &&
                rawRow is Map<String, dynamic> &&
                !rawRow.containsKey('embedded_text')) {
              rawRow['embedded_text'] = null;
            }
            if (manifest['schemaVersion'] != db.schemaVersion &&
                tableName == 'media_assets' &&
                rawRow is Map<String, dynamic> &&
                !rawRow.containsKey('source_kind')) {
              rawRow['source_kind'] = rawRow['embedded_text'] == null
                  ? 'unknown'
                  : 'pdf';
            }
            if (rawRow is! Map<String, dynamic> ||
                rawRow.keys
                    .toSet()
                    .difference(columnNames.toSet())
                    .isNotEmpty ||
                rawRow.length != columnNames.length) {
              throw BackupFormatException(
                BackupProblemKind.invalidRow,
                'Fila invalida en "$tableName".',
                value: tableName,
              );
            }
            final values = [for (final column in columnNames) rawRow[column]];
            final placeholders = List.filled(columnNames.length, '?').join(',');
            final quotedColumns = columnNames
                .map((column) => '"$column"')
                .join(',');
            await db.customStatement(
              'INSERT INTO "$tableName" ($quotedColumns) VALUES ($placeholders)',
              values,
            );
          }
        }
        if (kIsWeb) {
          final store = BrowserMediaStore(db);
          for (final asset in await db.select(db.mediaAssets).get()) {
            await store.write(
              asset.id,
              contents['media/${asset.storageName}']!,
            );
          }
        }
      });
      db.notifyUpdates({
        for (final table in db.allTables) TableUpdate.onTable(table),
      });
    } catch (error) {
      for (final file in writtenMedia) {
        if (await file.exists()) await file.delete();
      }
      for (final entry in mediaEntries) {
        if (kIsWeb) continue;
        final name = entry.key.substring('media/'.length);
        final temporary = File(
          '${mediaDirectory!.path}${Platform.pathSeparator}$name.part',
        );
        if (await temporary.exists()) await temporary.delete();
      }
      rethrow;
    }
  }

  Future<Directory> _mediaDirectory() async {
    final support = await _supportDirectory();
    return Directory('${support.path}${Platform.pathSeparator}kotoba_media');
  }
}
