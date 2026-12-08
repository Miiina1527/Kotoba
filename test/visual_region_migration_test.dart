import 'dart:io';

import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';

void main() {
  test('migra origen de páginas PDF conocidas desde v9', () async {
    final directory = await Directory.systemTemp.createTemp('kotoba-v9-');
    final file = File('${directory.path}${Platform.pathSeparator}test.sqlite');
    try {
      final old = KotobaDatabase(NativeDatabase(file));
      final projectId = await ProjectRepository(old).create(
        name: 'Proyecto anterior',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final document = await old.select(old.documents).getSingle();
      for (final (index, embeddedText) in [
        (0, '[{"text":"PDF"}]'),
        (1, null),
      ]) {
        await old
            .into(old.mediaAssets)
            .insert(
              MediaAssetsCompanion.insert(
                id: 'asset-$index',
                projectId: projectId,
                documentId: Value(document.id),
                originalName: 'page-$index.png',
                storageName: 'page-$index.png',
                sha256: 'hash-$index',
                mediaType: 'image/png',
                pageIndex: index,
                width: 10,
                height: 10,
                embeddedText: Value(embeddedText),
                createdAt: 1,
              ),
            );
      }
      await old.customStatement(
        'ALTER TABLE media_assets DROP COLUMN source_kind',
      );
      await old.customStatement('PRAGMA user_version = 9');
      await old.close();
      final upgraded = KotobaDatabase(NativeDatabase(file));
      try {
        final assets = await (upgraded.select(
          upgraded.mediaAssets,
        )..orderBy([(asset) => OrderingTerm.asc(asset.pageIndex)])).get();
        expect(assets.map((asset) => asset.sourceKind), ['pdf', 'unknown']);
      } finally {
        await upgraded.close();
      }
    } finally {
      await directory.delete(recursive: true);
    }
  });

  test('migra v7 y conserva el contorno', () async {
    final directory = await Directory.systemTemp.createTemp('kotoba-v7-');
    final file = File('${directory.path}${Platform.pathSeparator}test.sqlite');
    try {
      final old = KotobaDatabase(NativeDatabase(file));
      final projectId = await ProjectRepository(old).create(
        name: 'Proyecto anterior',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final document = await old.select(old.documents).getSingle();
      await old
          .into(old.mediaAssets)
          .insert(
            MediaAssetsCompanion.insert(
              id: 'asset',
              projectId: projectId,
              documentId: Value(document.id),
              originalName: 'page.png',
              storageName: 'page.png',
              sha256: 'hash',
              mediaType: 'image/png',
              pageIndex: 0,
              width: 10,
              height: 10,
              createdAt: 1,
            ),
          );
      await old
          .into(old.visualRegions)
          .insert(
            VisualRegionsCompanion.insert(
              id: 'region',
              assetId: 'asset',
              left: 0.1,
              top: 0.2,
              width: 0.4,
              height: 0.3,
              polygon: const Value('[[0.1,0.2],[0.5,0.2],[0.3,0.5]]'),
              position: 0,
              createdAt: 1,
            ),
          );
      await old.customStatement(
        'ALTER TABLE media_assets DROP COLUMN embedded_text',
      );
      await old.customStatement(
        'ALTER TABLE media_assets DROP COLUMN source_kind',
      );
      await old.customStatement(
        'ALTER TABLE documents DROP COLUMN tagged_xliff',
      );
      await old.customStatement('PRAGMA user_version = 7');
      await old.close();
      final upgraded = KotobaDatabase(NativeDatabase(file));
      try {
        expect(
          (await upgraded.select(upgraded.visualRegions).getSingle()).polygon,
          '[[0.1,0.2],[0.5,0.2],[0.3,0.5]]',
        );
        expect(
          (await upgraded.select(upgraded.mediaAssets).getSingle())
              .embeddedText,
          isNull,
        );
      } finally {
        await upgraded.close();
      }
    } finally {
      await directory.delete(recursive: true);
    }
  });

  test('migra regiones rectangulares de v6 sin perder datos', () async {
    final directory = await Directory.systemTemp.createTemp('kotoba-v6-');
    final file = File('${directory.path}${Platform.pathSeparator}test.sqlite');
    try {
      final old = KotobaDatabase(NativeDatabase(file));
      final projectId = await ProjectRepository(old).create(
        name: 'Proyecto anterior',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final document = await old.select(old.documents).getSingle();
      await old
          .into(old.mediaAssets)
          .insert(
            MediaAssetsCompanion.insert(
              id: 'asset',
              projectId: projectId,
              documentId: Value(document.id),
              originalName: 'page.png',
              storageName: 'page.png',
              sha256: 'hash',
              mediaType: 'image/png',
              pageIndex: 0,
              width: 10,
              height: 10,
              createdAt: 1,
            ),
          );
      await old
          .into(old.visualRegions)
          .insert(
            VisualRegionsCompanion.insert(
              id: 'region',
              assetId: 'asset',
              left: 0.1,
              top: 0.2,
              width: 0.4,
              height: 0.3,
              position: 0,
              createdAt: 1,
            ),
          );
      await old.customStatement(
        'ALTER TABLE visual_regions DROP COLUMN polygon',
      );
      await old.customStatement(
        'ALTER TABLE media_assets DROP COLUMN embedded_text',
      );
      await old.customStatement(
        'ALTER TABLE media_assets DROP COLUMN source_kind',
      );
      await old.customStatement(
        'ALTER TABLE documents DROP COLUMN tagged_xliff',
      );
      await old.customStatement('PRAGMA user_version = 6');
      await old.close();

      final upgraded = KotobaDatabase(NativeDatabase(file));
      try {
        final region = await upgraded
            .select(upgraded.visualRegions)
            .getSingle();
        expect(region.id, 'region');
        expect(region.width, 0.4);
        expect(region.polygon, isNull);
        expect(
          (await upgraded.select(upgraded.projects).getSingle()).id,
          projectId,
        );
      } finally {
        await upgraded.close();
      }
    } finally {
      await directory.delete(recursive: true);
    }
  });

  test('migra documentos v8 sin perder segmentos', () async {
    final directory = await Directory.systemTemp.createTemp('kotoba-v8-');
    final file = File('${directory.path}${Platform.pathSeparator}test.sqlite');
    try {
      final old = KotobaDatabase(NativeDatabase(file));
      final projectId = await ProjectRepository(old).create(
        name: 'Proyecto anterior',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final id = (await old.select(old.documents).getSingle()).id;
      await old.customStatement(
        'ALTER TABLE media_assets DROP COLUMN source_kind',
      );
      await old.customStatement(
        'ALTER TABLE documents DROP COLUMN tagged_xliff',
      );
      await old.customStatement('PRAGMA user_version = 8');
      await old.close();
      final upgraded = KotobaDatabase(NativeDatabase(file));
      try {
        final document = await upgraded.select(upgraded.documents).getSingle();
        expect(document.id, id);
        expect(document.projectId, projectId);
        expect(document.taggedXliff, isNull);
      } finally {
        await upgraded.close();
      }
    } finally {
      await directory.delete(recursive: true);
    }
  });
}
