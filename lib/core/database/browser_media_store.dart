import 'package:drift/drift.dart';

import 'kotoba_database.dart';

class BrowserMediaStore {
  BrowserMediaStore(this.db);

  final KotobaDatabase db;

  Future<void> initialize() => db.customStatement(
    'CREATE TABLE IF NOT EXISTS browser_media ('
    'asset_id TEXT PRIMARY KEY NOT NULL '
    'REFERENCES media_assets(id) ON DELETE CASCADE, '
    'bytes BLOB NOT NULL)',
  );

  Future<void> write(String assetId, Uint8List bytes) => db.customStatement(
    'INSERT INTO browser_media (asset_id, bytes) VALUES (?, ?)',
    [assetId, bytes],
  );

  Future<Uint8List> read(String assetId) async {
    final row = await db.customSelect(
      'SELECT bytes FROM browser_media WHERE asset_id = ?',
      variables: [Variable<String>(assetId)],
    ).getSingleOrNull();
    if (row == null) {
      throw StateError('Falta el archivo visual $assetId.');
    }
    return row.read<Uint8List>('bytes');
  }
}
