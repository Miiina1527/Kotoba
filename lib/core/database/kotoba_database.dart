import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'browser_media_store.dart';

part 'kotoba_database.g.dart';

/// V1 inicial: la base guarda solo el nucleo de proyectos y traduccion.
/// No anadir tablas sin una migracion de schemaVersion.
class Projects extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 160)();
  TextColumn get sourceLanguage => text()();
  TextColumn get targetLanguage => text()();
  TextColumn get description => text().nullable()();
  IntColumn get createdAt => integer()(); // UTC millis
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Documents extends Table {
  TextColumn get id => text()();
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().withLength(min: 1, max: 160)();
  TextColumn get importTemplate => text().nullable()();
  TextColumn get taggedXliff => text().nullable()();
  IntColumn get position => integer()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Segments extends Table {
  TextColumn get id => text()();
  TextColumn get documentId =>
      text().references(Documents, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get sourceText => text()();
  TextColumn get draftText => text().withDefault(const Constant(''))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get metadata => text().withDefault(const Constant('{}'))();
  // Ref a la ultima version confirmada; se resuelve en dominio.
  // No es FK circular para simplificar la migracion inicial.
  TextColumn get confirmedVersionId => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get provenance => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class SegmentOperations extends Table {
  TextColumn get id => text()();
  TextColumn get documentId =>
      text().references(Documents, #id, onDelete: KeyAction.cascade)();
  TextColumn get kind => text()();
  TextColumn get beforeState => text()();
  TextColumn get createdSegmentIds => text()();
  IntColumn get createdAt => integer()();
  IntColumn get undoneAt => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Glossaries extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get sourceLanguage => text()();
  TextColumn get targetLanguage => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class GlossaryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get glossaryId =>
      text().references(Glossaries, #id, onDelete: KeyAction.cascade)();
  TextColumn get sourceTerm => text()();
  TextColumn get preferredTarget => text()();
  TextColumn get alternatives => text().withDefault(const Constant('[]'))();
  TextColumn get note => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class ProjectGlossaries extends Table {
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get glossaryId =>
      text().references(Glossaries, #id, onDelete: KeyAction.cascade)();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  IntColumn get priority => integer()();

  @override
  Set<Column> get primaryKey => {projectId, glossaryId};
}

class TranslationMemories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get sourceLanguage => text()();
  TextColumn get targetLanguage => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class MemoryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get memoryId => text().references(
    TranslationMemories,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get sourceText => text()();
  TextColumn get normalizedSource => text()();
  TextColumn get targetText => text()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {memoryId, normalizedSource, targetText},
  ];
}

class MemoryContributions extends Table {
  TextColumn get id => text()();
  TextColumn get memoryId => text().references(
    TranslationMemories,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get segmentId => text().nullable().references(
    Segments,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get entryId =>
      text().references(MemoryEntries, #id, onDelete: KeyAction.cascade)();
  TextColumn get sourceSnapshot => text()();
  TextColumn get targetSnapshot => text()();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(true))();
  IntColumn get contributedAt => integer()();
  IntColumn get supersededAt => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class ProjectMemories extends Table {
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get memoryId => text().references(
    TranslationMemories,
    #id,
    onDelete: KeyAction.cascade,
  )();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  IntColumn get priority => integer()();

  @override
  Set<Column> get primaryKey => {projectId, memoryId};
}

class MediaAssets extends Table {
  TextColumn get id => text()();
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get documentId => text().nullable().references(
    Documents,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get originalName => text()();
  TextColumn get storageName => text()();
  TextColumn get sha256 => text()();
  TextColumn get mediaType => text()();
  TextColumn get sourceKind => text().withDefault(const Constant('unknown'))();
  IntColumn get pageIndex => integer()();
  IntColumn get width => integer()();
  IntColumn get height => integer()();
  TextColumn get embeddedText => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class VisualRegions extends Table {
  TextColumn get id => text()();
  TextColumn get assetId =>
      text().references(MediaAssets, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text().nullable()();
  RealColumn get left => real()();
  RealColumn get top => real()();
  RealColumn get width => real()();
  RealColumn get height => real()();
  TextColumn get polygon => text().nullable()();
  IntColumn get position => integer()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class SegmentVisualLinks extends Table {
  TextColumn get segmentId =>
      text().references(Segments, #id, onDelete: KeyAction.cascade)();
  TextColumn get regionId =>
      text().references(VisualRegions, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();

  @override
  Set<Column> get primaryKey => {segmentId, regionId};
}

class SegmentCharacters extends Table {
  TextColumn get segmentId =>
      text().references(Segments, #id, onDelete: KeyAction.cascade)();
  TextColumn get characterId =>
      text().references(Characters, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {segmentId, characterId};
}

class SegmentProposals extends Table {
  TextColumn get id => text()();
  TextColumn get segmentId =>
      text().references(Segments, #id, onDelete: KeyAction.cascade)();
  TextColumn get proposalText => text()();
  TextColumn get author => text().nullable()();
  TextColumn get state => text().withDefault(const Constant('proposed'))();
  IntColumn get createdAt => integer()();
  IntColumn get acceptedAt => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class NarrativeCollections extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 160)();
  TextColumn get sourceLanguage => text()();
  TextColumn get targetLanguage => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class ProjectNarrativeCollections extends Table {
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get collectionId => text().references(
    NarrativeCollections,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get priority => integer()();

  @override
  Set<Column> get primaryKey => {projectId, collectionId};
}

class Characters extends Table {
  TextColumn get id => text()();
  TextColumn get collectionId => text().references(
    NarrativeCollections,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get name => text().withLength(min: 1, max: 160)();
  TextColumn get description => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class CharacterAliases extends Table {
  TextColumn get id => text()();
  TextColumn get characterId =>
      text().references(Characters, #id, onDelete: KeyAction.cascade)();
  TextColumn get alias => text().withLength(min: 1, max: 160)();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class CharacterRelations extends Table {
  TextColumn get id => text()();
  TextColumn get collectionId => text().references(
    NarrativeCollections,
    #id,
    onDelete: KeyAction.cascade,
  )();
  @ReferenceName('outgoingRelations')
  TextColumn get fromCharacterId =>
      text().references(Characters, #id, onDelete: KeyAction.cascade)();
  @ReferenceName('incomingRelations')
  TextColumn get toCharacterId =>
      text().references(Characters, #id, onDelete: KeyAction.cascade)();
  TextColumn get relationType => text()();
  TextColumn get note => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class ProjectNotes extends Table {
  TextColumn get id => text()();
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get targetType => text()();
  TextColumn get targetId => text()();
  TextColumn get body => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class ProjectModules extends Table {
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get moduleKey => text()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {projectId, moduleKey};
}

class TranslationVersions extends Table {
  TextColumn get id => text()();
  TextColumn get segmentId =>
      text().references(Segments, #id, onDelete: KeyAction.cascade)();
  IntColumn get versionNumber => integer()();
  TextColumn get targetText => text()();
  IntColumn get confirmedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {segmentId, versionNumber},
  ];
}

class Reviews extends Table {
  TextColumn get id => text()();
  TextColumn get versionId => text().references(
    TranslationVersions,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get reviewer => text().nullable()();
  TextColumn get note => text().nullable()();
  IntColumn get reviewedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Projects,
    Documents,
    Segments,
    SegmentOperations,
    Glossaries,
    GlossaryEntries,
    ProjectGlossaries,
    TranslationMemories,
    MemoryEntries,
    MemoryContributions,
    ProjectMemories,
    MediaAssets,
    VisualRegions,
    SegmentVisualLinks,
    SegmentCharacters,
    SegmentProposals,
    NarrativeCollections,
    ProjectNarrativeCollections,
    Characters,
    CharacterAliases,
    CharacterRelations,
    ProjectNotes,
    ProjectModules,
    TranslationVersions,
    Reviews,
  ],
)
class KotobaDatabase extends _$KotobaDatabase {
  KotobaDatabase(super.e);

  KotobaDatabase.open()
    : super(
        driftDatabase(
          name: 'kotoba',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
            onResult: (result) {
              if (result.chosenImplementation ==
                      WasmStorageImplementation.inMemory ||
                  result.chosenImplementation ==
                      WasmStorageImplementation.unsafeIndexedDb) {
                throw StateError(
                  'El navegador no ofrece almacenamiento seguro para Kotoba. '
                  'Usa otro navegador o la aplicación de escritorio.',
                );
              }
            },
          ),
        ),
      );

  @override
  int get schemaVersion => 10;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createIndexes();
      await _createResourceIndexes();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(segments, segments.isActive);
        await m.addColumn(segments, segments.provenance);
        await m.createTable(segmentOperations);
        await _createIndexes();
      }
      if (from < 3) {
        await m.createTable(glossaries);
        await m.createTable(glossaryEntries);
        await m.createTable(projectGlossaries);
        await m.createTable(translationMemories);
        await m.createTable(memoryEntries);
        await m.createTable(memoryContributions);
        await m.createTable(projectMemories);
        await _createResourceIndexes();
      }
      if (from < 4) {
        await m.createTable(mediaAssets);
        await m.createTable(visualRegions);
        await m.createTable(segmentVisualLinks);
        await m.createTable(segmentProposals);
        await m.createTable(narrativeCollections);
        await m.createTable(projectNarrativeCollections);
        await m.createTable(characters);
        await m.createTable(characterAliases);
        await m.createTable(characterRelations);
        await m.createTable(projectNotes);
        await m.createTable(projectModules);
        await _createContextIndexes();
      }
      if (from < 5) {
        await m.addColumn(segments, segments.metadata);
      }
      if (from < 6) {
        await m.addColumn(documents, documents.importTemplate);
        await m.createTable(segmentCharacters);
      }
      if (from >= 4 && from < 7) {
        await m.addColumn(visualRegions, visualRegions.polygon);
      }
      if (from >= 4 && from < 8) {
        await m.addColumn(mediaAssets, mediaAssets.embeddedText);
      }
      if (from < 9) {
        await m.addColumn(documents, documents.taggedXliff);
      }
      if (from >= 4 && from < 10) {
        await m.addColumn(mediaAssets, mediaAssets.sourceKind);
        await customStatement(
          "UPDATE media_assets SET source_kind = 'pdf' "
          "WHERE embedded_text IS NOT NULL",
        );
      }
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
      if (kIsWeb) await BrowserMediaStore(this).initialize();
    },
  );

  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS segments_document_active_position_idx '
      'ON segments (document_id, is_active, position)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS segments_document_status_idx '
      'ON segments (document_id, status)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS documents_project_position_idx '
      'ON documents (project_id, position)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS operations_document_created_idx '
      'ON segment_operations (document_id, created_at)',
    );
  }

  Future<void> _createResourceIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS glossary_entries_source_idx '
      'ON glossary_entries (glossary_id, source_term)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS project_glossaries_priority_idx '
      'ON project_glossaries (project_id, enabled, priority)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS memory_entries_source_idx '
      'ON memory_entries (memory_id, normalized_source)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS project_memories_priority_idx '
      'ON project_memories (project_id, enabled, priority)',
    );
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS memory_contribution_current_idx '
      'ON memory_contributions (memory_id, segment_id) '
      'WHERE is_current = 1 AND segment_id IS NOT NULL',
    );
  }

  Future<void> _createContextIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS media_assets_document_idx '
      'ON media_assets (document_id, page_index)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS visual_regions_asset_position_idx '
      'ON visual_regions (asset_id, position)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS visual_links_region_position_idx '
      'ON segment_visual_links (region_id, position)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS proposals_segment_created_idx '
      'ON segment_proposals (segment_id, created_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS characters_collection_name_idx '
      'ON characters (collection_id, name)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS character_relations_direction_idx '
      'ON character_relations (collection_id, from_character_id, to_character_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS project_notes_target_idx '
      'ON project_notes (project_id, target_type, target_id)',
    );
  }
}
