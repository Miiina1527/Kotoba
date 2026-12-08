// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kotoba_database.dart';

// ignore_for_file: type=lint
class $ProjectsTable extends Projects with TableInfo<$ProjectsTable, Project> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceLanguageMeta = const VerificationMeta(
    'sourceLanguage',
  );
  @override
  late final GeneratedColumn<String> sourceLanguage = GeneratedColumn<String>(
    'source_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    sourceLanguage,
    targetLanguage,
    description,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<Project> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('source_language')) {
      context.handle(
        _sourceLanguageMeta,
        sourceLanguage.isAcceptableOrUnknown(
          data['source_language']!,
          _sourceLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceLanguageMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Project map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Project(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sourceLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_language'],
      )!,
      targetLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_language'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProjectsTable createAlias(String alias) {
    return $ProjectsTable(attachedDatabase, alias);
  }
}

class Project extends DataClass implements Insertable<Project> {
  final String id;
  final String name;
  final String sourceLanguage;
  final String targetLanguage;
  final String? description;
  final int createdAt;
  final int updatedAt;
  const Project({
    required this.id,
    required this.name,
    required this.sourceLanguage,
    required this.targetLanguage,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['source_language'] = Variable<String>(sourceLanguage);
    map['target_language'] = Variable<String>(targetLanguage);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ProjectsCompanion toCompanion(bool nullToAbsent) {
    return ProjectsCompanion(
      id: Value(id),
      name: Value(name),
      sourceLanguage: Value(sourceLanguage),
      targetLanguage: Value(targetLanguage),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Project.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Project(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sourceLanguage: serializer.fromJson<String>(json['sourceLanguage']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sourceLanguage': serializer.toJson<String>(sourceLanguage),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Project copyWith({
    String? id,
    String? name,
    String? sourceLanguage,
    String? targetLanguage,
    Value<String?> description = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => Project(
    id: id ?? this.id,
    name: name ?? this.name,
    sourceLanguage: sourceLanguage ?? this.sourceLanguage,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Project copyWithCompanion(ProjectsCompanion data) {
    return Project(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sourceLanguage: data.sourceLanguage.present
          ? data.sourceLanguage.value
          : this.sourceLanguage,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Project(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    sourceLanguage,
    targetLanguage,
    description,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Project &&
          other.id == this.id &&
          other.name == this.name &&
          other.sourceLanguage == this.sourceLanguage &&
          other.targetLanguage == this.targetLanguage &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProjectsCompanion extends UpdateCompanion<Project> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> sourceLanguage;
  final Value<String> targetLanguage;
  final Value<String?> description;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ProjectsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sourceLanguage = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectsCompanion.insert({
    required String id,
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
    this.description = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       sourceLanguage = Value(sourceLanguage),
       targetLanguage = Value(targetLanguage),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Project> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? sourceLanguage,
    Expression<String>? targetLanguage,
    Expression<String>? description,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sourceLanguage != null) 'source_language': sourceLanguage,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? sourceLanguage,
    Value<String>? targetLanguage,
    Value<String?>? description,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProjectsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sourceLanguage.present) {
      map['source_language'] = Variable<String>(sourceLanguage.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentsTable extends Documents
    with TableInfo<$DocumentsTable, Document> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importTemplateMeta = const VerificationMeta(
    'importTemplate',
  );
  @override
  late final GeneratedColumn<String> importTemplate = GeneratedColumn<String>(
    'import_template',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _taggedXliffMeta = const VerificationMeta(
    'taggedXliff',
  );
  @override
  late final GeneratedColumn<String> taggedXliff = GeneratedColumn<String>(
    'tagged_xliff',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    title,
    importTemplate,
    taggedXliff,
    position,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<Document> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('import_template')) {
      context.handle(
        _importTemplateMeta,
        importTemplate.isAcceptableOrUnknown(
          data['import_template']!,
          _importTemplateMeta,
        ),
      );
    }
    if (data.containsKey('tagged_xliff')) {
      context.handle(
        _taggedXliffMeta,
        taggedXliff.isAcceptableOrUnknown(
          data['tagged_xliff']!,
          _taggedXliffMeta,
        ),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Document map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Document(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      importTemplate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}import_template'],
      ),
      taggedXliff: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tagged_xliff'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DocumentsTable createAlias(String alias) {
    return $DocumentsTable(attachedDatabase, alias);
  }
}

class Document extends DataClass implements Insertable<Document> {
  final String id;
  final String projectId;
  final String title;
  final String? importTemplate;
  final String? taggedXliff;
  final int position;
  final int createdAt;
  final int updatedAt;
  const Document({
    required this.id,
    required this.projectId,
    required this.title,
    this.importTemplate,
    this.taggedXliff,
    required this.position,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || importTemplate != null) {
      map['import_template'] = Variable<String>(importTemplate);
    }
    if (!nullToAbsent || taggedXliff != null) {
      map['tagged_xliff'] = Variable<String>(taggedXliff);
    }
    map['position'] = Variable<int>(position);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  DocumentsCompanion toCompanion(bool nullToAbsent) {
    return DocumentsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      title: Value(title),
      importTemplate: importTemplate == null && nullToAbsent
          ? const Value.absent()
          : Value(importTemplate),
      taggedXliff: taggedXliff == null && nullToAbsent
          ? const Value.absent()
          : Value(taggedXliff),
      position: Value(position),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Document.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Document(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      title: serializer.fromJson<String>(json['title']),
      importTemplate: serializer.fromJson<String?>(json['importTemplate']),
      taggedXliff: serializer.fromJson<String?>(json['taggedXliff']),
      position: serializer.fromJson<int>(json['position']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'title': serializer.toJson<String>(title),
      'importTemplate': serializer.toJson<String?>(importTemplate),
      'taggedXliff': serializer.toJson<String?>(taggedXliff),
      'position': serializer.toJson<int>(position),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Document copyWith({
    String? id,
    String? projectId,
    String? title,
    Value<String?> importTemplate = const Value.absent(),
    Value<String?> taggedXliff = const Value.absent(),
    int? position,
    int? createdAt,
    int? updatedAt,
  }) => Document(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    title: title ?? this.title,
    importTemplate: importTemplate.present
        ? importTemplate.value
        : this.importTemplate,
    taggedXliff: taggedXliff.present ? taggedXliff.value : this.taggedXliff,
    position: position ?? this.position,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Document copyWithCompanion(DocumentsCompanion data) {
    return Document(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      title: data.title.present ? data.title.value : this.title,
      importTemplate: data.importTemplate.present
          ? data.importTemplate.value
          : this.importTemplate,
      taggedXliff: data.taggedXliff.present
          ? data.taggedXliff.value
          : this.taggedXliff,
      position: data.position.present ? data.position.value : this.position,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Document(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('title: $title, ')
          ..write('importTemplate: $importTemplate, ')
          ..write('taggedXliff: $taggedXliff, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    title,
    importTemplate,
    taggedXliff,
    position,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Document &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.title == this.title &&
          other.importTemplate == this.importTemplate &&
          other.taggedXliff == this.taggedXliff &&
          other.position == this.position &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DocumentsCompanion extends UpdateCompanion<Document> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> title;
  final Value<String?> importTemplate;
  final Value<String?> taggedXliff;
  final Value<int> position;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const DocumentsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.title = const Value.absent(),
    this.importTemplate = const Value.absent(),
    this.taggedXliff = const Value.absent(),
    this.position = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentsCompanion.insert({
    required String id,
    required String projectId,
    required String title,
    this.importTemplate = const Value.absent(),
    this.taggedXliff = const Value.absent(),
    required int position,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       title = Value(title),
       position = Value(position),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Document> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? title,
    Expression<String>? importTemplate,
    Expression<String>? taggedXliff,
    Expression<int>? position,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (title != null) 'title': title,
      if (importTemplate != null) 'import_template': importTemplate,
      if (taggedXliff != null) 'tagged_xliff': taggedXliff,
      if (position != null) 'position': position,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? title,
    Value<String?>? importTemplate,
    Value<String?>? taggedXliff,
    Value<int>? position,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return DocumentsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      title: title ?? this.title,
      importTemplate: importTemplate ?? this.importTemplate,
      taggedXliff: taggedXliff ?? this.taggedXliff,
      position: position ?? this.position,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (importTemplate.present) {
      map['import_template'] = Variable<String>(importTemplate.value);
    }
    if (taggedXliff.present) {
      map['tagged_xliff'] = Variable<String>(taggedXliff.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('title: $title, ')
          ..write('importTemplate: $importTemplate, ')
          ..write('taggedXliff: $taggedXliff, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SegmentsTable extends Segments with TableInfo<$SegmentsTable, Segment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SegmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<String> documentId = GeneratedColumn<String>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES documents (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTextMeta = const VerificationMeta(
    'sourceText',
  );
  @override
  late final GeneratedColumn<String> sourceText = GeneratedColumn<String>(
    'source_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _draftTextMeta = const VerificationMeta(
    'draftText',
  );
  @override
  late final GeneratedColumn<String> draftText = GeneratedColumn<String>(
    'draft_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _metadataMeta = const VerificationMeta(
    'metadata',
  );
  @override
  late final GeneratedColumn<String> metadata = GeneratedColumn<String>(
    'metadata',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _confirmedVersionIdMeta =
      const VerificationMeta('confirmedVersionId');
  @override
  late final GeneratedColumn<String> confirmedVersionId =
      GeneratedColumn<String>(
        'confirmed_version_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _provenanceMeta = const VerificationMeta(
    'provenance',
  );
  @override
  late final GeneratedColumn<String> provenance = GeneratedColumn<String>(
    'provenance',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    documentId,
    position,
    sourceText,
    draftText,
    status,
    metadata,
    confirmedVersionId,
    isActive,
    provenance,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'segments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Segment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('source_text')) {
      context.handle(
        _sourceTextMeta,
        sourceText.isAcceptableOrUnknown(data['source_text']!, _sourceTextMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTextMeta);
    }
    if (data.containsKey('draft_text')) {
      context.handle(
        _draftTextMeta,
        draftText.isAcceptableOrUnknown(data['draft_text']!, _draftTextMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('metadata')) {
      context.handle(
        _metadataMeta,
        metadata.isAcceptableOrUnknown(data['metadata']!, _metadataMeta),
      );
    }
    if (data.containsKey('confirmed_version_id')) {
      context.handle(
        _confirmedVersionIdMeta,
        confirmedVersionId.isAcceptableOrUnknown(
          data['confirmed_version_id']!,
          _confirmedVersionIdMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('provenance')) {
      context.handle(
        _provenanceMeta,
        provenance.isAcceptableOrUnknown(data['provenance']!, _provenanceMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Segment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Segment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      sourceText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_text'],
      )!,
      draftText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}draft_text'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      metadata: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata'],
      )!,
      confirmedVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmed_version_id'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      provenance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provenance'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SegmentsTable createAlias(String alias) {
    return $SegmentsTable(attachedDatabase, alias);
  }
}

class Segment extends DataClass implements Insertable<Segment> {
  final String id;
  final String documentId;
  final int position;
  final String sourceText;
  final String draftText;
  final String status;
  final String metadata;
  final String? confirmedVersionId;
  final bool isActive;
  final String? provenance;
  final int createdAt;
  final int updatedAt;
  const Segment({
    required this.id,
    required this.documentId,
    required this.position,
    required this.sourceText,
    required this.draftText,
    required this.status,
    required this.metadata,
    this.confirmedVersionId,
    required this.isActive,
    this.provenance,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['document_id'] = Variable<String>(documentId);
    map['position'] = Variable<int>(position);
    map['source_text'] = Variable<String>(sourceText);
    map['draft_text'] = Variable<String>(draftText);
    map['status'] = Variable<String>(status);
    map['metadata'] = Variable<String>(metadata);
    if (!nullToAbsent || confirmedVersionId != null) {
      map['confirmed_version_id'] = Variable<String>(confirmedVersionId);
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || provenance != null) {
      map['provenance'] = Variable<String>(provenance);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  SegmentsCompanion toCompanion(bool nullToAbsent) {
    return SegmentsCompanion(
      id: Value(id),
      documentId: Value(documentId),
      position: Value(position),
      sourceText: Value(sourceText),
      draftText: Value(draftText),
      status: Value(status),
      metadata: Value(metadata),
      confirmedVersionId: confirmedVersionId == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedVersionId),
      isActive: Value(isActive),
      provenance: provenance == null && nullToAbsent
          ? const Value.absent()
          : Value(provenance),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Segment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Segment(
      id: serializer.fromJson<String>(json['id']),
      documentId: serializer.fromJson<String>(json['documentId']),
      position: serializer.fromJson<int>(json['position']),
      sourceText: serializer.fromJson<String>(json['sourceText']),
      draftText: serializer.fromJson<String>(json['draftText']),
      status: serializer.fromJson<String>(json['status']),
      metadata: serializer.fromJson<String>(json['metadata']),
      confirmedVersionId: serializer.fromJson<String?>(
        json['confirmedVersionId'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      provenance: serializer.fromJson<String?>(json['provenance']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'documentId': serializer.toJson<String>(documentId),
      'position': serializer.toJson<int>(position),
      'sourceText': serializer.toJson<String>(sourceText),
      'draftText': serializer.toJson<String>(draftText),
      'status': serializer.toJson<String>(status),
      'metadata': serializer.toJson<String>(metadata),
      'confirmedVersionId': serializer.toJson<String?>(confirmedVersionId),
      'isActive': serializer.toJson<bool>(isActive),
      'provenance': serializer.toJson<String?>(provenance),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Segment copyWith({
    String? id,
    String? documentId,
    int? position,
    String? sourceText,
    String? draftText,
    String? status,
    String? metadata,
    Value<String?> confirmedVersionId = const Value.absent(),
    bool? isActive,
    Value<String?> provenance = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => Segment(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    position: position ?? this.position,
    sourceText: sourceText ?? this.sourceText,
    draftText: draftText ?? this.draftText,
    status: status ?? this.status,
    metadata: metadata ?? this.metadata,
    confirmedVersionId: confirmedVersionId.present
        ? confirmedVersionId.value
        : this.confirmedVersionId,
    isActive: isActive ?? this.isActive,
    provenance: provenance.present ? provenance.value : this.provenance,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Segment copyWithCompanion(SegmentsCompanion data) {
    return Segment(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      position: data.position.present ? data.position.value : this.position,
      sourceText: data.sourceText.present
          ? data.sourceText.value
          : this.sourceText,
      draftText: data.draftText.present ? data.draftText.value : this.draftText,
      status: data.status.present ? data.status.value : this.status,
      metadata: data.metadata.present ? data.metadata.value : this.metadata,
      confirmedVersionId: data.confirmedVersionId.present
          ? data.confirmedVersionId.value
          : this.confirmedVersionId,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      provenance: data.provenance.present
          ? data.provenance.value
          : this.provenance,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Segment(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('position: $position, ')
          ..write('sourceText: $sourceText, ')
          ..write('draftText: $draftText, ')
          ..write('status: $status, ')
          ..write('metadata: $metadata, ')
          ..write('confirmedVersionId: $confirmedVersionId, ')
          ..write('isActive: $isActive, ')
          ..write('provenance: $provenance, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    position,
    sourceText,
    draftText,
    status,
    metadata,
    confirmedVersionId,
    isActive,
    provenance,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Segment &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.position == this.position &&
          other.sourceText == this.sourceText &&
          other.draftText == this.draftText &&
          other.status == this.status &&
          other.metadata == this.metadata &&
          other.confirmedVersionId == this.confirmedVersionId &&
          other.isActive == this.isActive &&
          other.provenance == this.provenance &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SegmentsCompanion extends UpdateCompanion<Segment> {
  final Value<String> id;
  final Value<String> documentId;
  final Value<int> position;
  final Value<String> sourceText;
  final Value<String> draftText;
  final Value<String> status;
  final Value<String> metadata;
  final Value<String?> confirmedVersionId;
  final Value<bool> isActive;
  final Value<String?> provenance;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const SegmentsCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.position = const Value.absent(),
    this.sourceText = const Value.absent(),
    this.draftText = const Value.absent(),
    this.status = const Value.absent(),
    this.metadata = const Value.absent(),
    this.confirmedVersionId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.provenance = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SegmentsCompanion.insert({
    required String id,
    required String documentId,
    required int position,
    required String sourceText,
    this.draftText = const Value.absent(),
    this.status = const Value.absent(),
    this.metadata = const Value.absent(),
    this.confirmedVersionId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.provenance = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       documentId = Value(documentId),
       position = Value(position),
       sourceText = Value(sourceText),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Segment> custom({
    Expression<String>? id,
    Expression<String>? documentId,
    Expression<int>? position,
    Expression<String>? sourceText,
    Expression<String>? draftText,
    Expression<String>? status,
    Expression<String>? metadata,
    Expression<String>? confirmedVersionId,
    Expression<bool>? isActive,
    Expression<String>? provenance,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (position != null) 'position': position,
      if (sourceText != null) 'source_text': sourceText,
      if (draftText != null) 'draft_text': draftText,
      if (status != null) 'status': status,
      if (metadata != null) 'metadata': metadata,
      if (confirmedVersionId != null)
        'confirmed_version_id': confirmedVersionId,
      if (isActive != null) 'is_active': isActive,
      if (provenance != null) 'provenance': provenance,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SegmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? documentId,
    Value<int>? position,
    Value<String>? sourceText,
    Value<String>? draftText,
    Value<String>? status,
    Value<String>? metadata,
    Value<String?>? confirmedVersionId,
    Value<bool>? isActive,
    Value<String?>? provenance,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return SegmentsCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      position: position ?? this.position,
      sourceText: sourceText ?? this.sourceText,
      draftText: draftText ?? this.draftText,
      status: status ?? this.status,
      metadata: metadata ?? this.metadata,
      confirmedVersionId: confirmedVersionId ?? this.confirmedVersionId,
      isActive: isActive ?? this.isActive,
      provenance: provenance ?? this.provenance,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<String>(documentId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (sourceText.present) {
      map['source_text'] = Variable<String>(sourceText.value);
    }
    if (draftText.present) {
      map['draft_text'] = Variable<String>(draftText.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (metadata.present) {
      map['metadata'] = Variable<String>(metadata.value);
    }
    if (confirmedVersionId.present) {
      map['confirmed_version_id'] = Variable<String>(confirmedVersionId.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (provenance.present) {
      map['provenance'] = Variable<String>(provenance.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SegmentsCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('position: $position, ')
          ..write('sourceText: $sourceText, ')
          ..write('draftText: $draftText, ')
          ..write('status: $status, ')
          ..write('metadata: $metadata, ')
          ..write('confirmedVersionId: $confirmedVersionId, ')
          ..write('isActive: $isActive, ')
          ..write('provenance: $provenance, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SegmentOperationsTable extends SegmentOperations
    with TableInfo<$SegmentOperationsTable, SegmentOperation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SegmentOperationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<String> documentId = GeneratedColumn<String>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES documents (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beforeStateMeta = const VerificationMeta(
    'beforeState',
  );
  @override
  late final GeneratedColumn<String> beforeState = GeneratedColumn<String>(
    'before_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdSegmentIdsMeta = const VerificationMeta(
    'createdSegmentIds',
  );
  @override
  late final GeneratedColumn<String> createdSegmentIds =
      GeneratedColumn<String>(
        'created_segment_ids',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _undoneAtMeta = const VerificationMeta(
    'undoneAt',
  );
  @override
  late final GeneratedColumn<int> undoneAt = GeneratedColumn<int>(
    'undone_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    documentId,
    kind,
    beforeState,
    createdSegmentIds,
    createdAt,
    undoneAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'segment_operations';
  @override
  VerificationContext validateIntegrity(
    Insertable<SegmentOperation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('before_state')) {
      context.handle(
        _beforeStateMeta,
        beforeState.isAcceptableOrUnknown(
          data['before_state']!,
          _beforeStateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beforeStateMeta);
    }
    if (data.containsKey('created_segment_ids')) {
      context.handle(
        _createdSegmentIdsMeta,
        createdSegmentIds.isAcceptableOrUnknown(
          data['created_segment_ids']!,
          _createdSegmentIdsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdSegmentIdsMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('undone_at')) {
      context.handle(
        _undoneAtMeta,
        undoneAt.isAcceptableOrUnknown(data['undone_at']!, _undoneAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SegmentOperation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SegmentOperation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      beforeState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}before_state'],
      )!,
      createdSegmentIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_segment_ids'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      undoneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}undone_at'],
      ),
    );
  }

  @override
  $SegmentOperationsTable createAlias(String alias) {
    return $SegmentOperationsTable(attachedDatabase, alias);
  }
}

class SegmentOperation extends DataClass
    implements Insertable<SegmentOperation> {
  final String id;
  final String documentId;
  final String kind;
  final String beforeState;
  final String createdSegmentIds;
  final int createdAt;
  final int? undoneAt;
  const SegmentOperation({
    required this.id,
    required this.documentId,
    required this.kind,
    required this.beforeState,
    required this.createdSegmentIds,
    required this.createdAt,
    this.undoneAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['document_id'] = Variable<String>(documentId);
    map['kind'] = Variable<String>(kind);
    map['before_state'] = Variable<String>(beforeState);
    map['created_segment_ids'] = Variable<String>(createdSegmentIds);
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || undoneAt != null) {
      map['undone_at'] = Variable<int>(undoneAt);
    }
    return map;
  }

  SegmentOperationsCompanion toCompanion(bool nullToAbsent) {
    return SegmentOperationsCompanion(
      id: Value(id),
      documentId: Value(documentId),
      kind: Value(kind),
      beforeState: Value(beforeState),
      createdSegmentIds: Value(createdSegmentIds),
      createdAt: Value(createdAt),
      undoneAt: undoneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(undoneAt),
    );
  }

  factory SegmentOperation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SegmentOperation(
      id: serializer.fromJson<String>(json['id']),
      documentId: serializer.fromJson<String>(json['documentId']),
      kind: serializer.fromJson<String>(json['kind']),
      beforeState: serializer.fromJson<String>(json['beforeState']),
      createdSegmentIds: serializer.fromJson<String>(json['createdSegmentIds']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      undoneAt: serializer.fromJson<int?>(json['undoneAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'documentId': serializer.toJson<String>(documentId),
      'kind': serializer.toJson<String>(kind),
      'beforeState': serializer.toJson<String>(beforeState),
      'createdSegmentIds': serializer.toJson<String>(createdSegmentIds),
      'createdAt': serializer.toJson<int>(createdAt),
      'undoneAt': serializer.toJson<int?>(undoneAt),
    };
  }

  SegmentOperation copyWith({
    String? id,
    String? documentId,
    String? kind,
    String? beforeState,
    String? createdSegmentIds,
    int? createdAt,
    Value<int?> undoneAt = const Value.absent(),
  }) => SegmentOperation(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    kind: kind ?? this.kind,
    beforeState: beforeState ?? this.beforeState,
    createdSegmentIds: createdSegmentIds ?? this.createdSegmentIds,
    createdAt: createdAt ?? this.createdAt,
    undoneAt: undoneAt.present ? undoneAt.value : this.undoneAt,
  );
  SegmentOperation copyWithCompanion(SegmentOperationsCompanion data) {
    return SegmentOperation(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      kind: data.kind.present ? data.kind.value : this.kind,
      beforeState: data.beforeState.present
          ? data.beforeState.value
          : this.beforeState,
      createdSegmentIds: data.createdSegmentIds.present
          ? data.createdSegmentIds.value
          : this.createdSegmentIds,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      undoneAt: data.undoneAt.present ? data.undoneAt.value : this.undoneAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SegmentOperation(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('kind: $kind, ')
          ..write('beforeState: $beforeState, ')
          ..write('createdSegmentIds: $createdSegmentIds, ')
          ..write('createdAt: $createdAt, ')
          ..write('undoneAt: $undoneAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    kind,
    beforeState,
    createdSegmentIds,
    createdAt,
    undoneAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SegmentOperation &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.kind == this.kind &&
          other.beforeState == this.beforeState &&
          other.createdSegmentIds == this.createdSegmentIds &&
          other.createdAt == this.createdAt &&
          other.undoneAt == this.undoneAt);
}

class SegmentOperationsCompanion extends UpdateCompanion<SegmentOperation> {
  final Value<String> id;
  final Value<String> documentId;
  final Value<String> kind;
  final Value<String> beforeState;
  final Value<String> createdSegmentIds;
  final Value<int> createdAt;
  final Value<int?> undoneAt;
  final Value<int> rowid;
  const SegmentOperationsCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.kind = const Value.absent(),
    this.beforeState = const Value.absent(),
    this.createdSegmentIds = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.undoneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SegmentOperationsCompanion.insert({
    required String id,
    required String documentId,
    required String kind,
    required String beforeState,
    required String createdSegmentIds,
    required int createdAt,
    this.undoneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       documentId = Value(documentId),
       kind = Value(kind),
       beforeState = Value(beforeState),
       createdSegmentIds = Value(createdSegmentIds),
       createdAt = Value(createdAt);
  static Insertable<SegmentOperation> custom({
    Expression<String>? id,
    Expression<String>? documentId,
    Expression<String>? kind,
    Expression<String>? beforeState,
    Expression<String>? createdSegmentIds,
    Expression<int>? createdAt,
    Expression<int>? undoneAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (kind != null) 'kind': kind,
      if (beforeState != null) 'before_state': beforeState,
      if (createdSegmentIds != null) 'created_segment_ids': createdSegmentIds,
      if (createdAt != null) 'created_at': createdAt,
      if (undoneAt != null) 'undone_at': undoneAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SegmentOperationsCompanion copyWith({
    Value<String>? id,
    Value<String>? documentId,
    Value<String>? kind,
    Value<String>? beforeState,
    Value<String>? createdSegmentIds,
    Value<int>? createdAt,
    Value<int?>? undoneAt,
    Value<int>? rowid,
  }) {
    return SegmentOperationsCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      kind: kind ?? this.kind,
      beforeState: beforeState ?? this.beforeState,
      createdSegmentIds: createdSegmentIds ?? this.createdSegmentIds,
      createdAt: createdAt ?? this.createdAt,
      undoneAt: undoneAt ?? this.undoneAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<String>(documentId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (beforeState.present) {
      map['before_state'] = Variable<String>(beforeState.value);
    }
    if (createdSegmentIds.present) {
      map['created_segment_ids'] = Variable<String>(createdSegmentIds.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (undoneAt.present) {
      map['undone_at'] = Variable<int>(undoneAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SegmentOperationsCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('kind: $kind, ')
          ..write('beforeState: $beforeState, ')
          ..write('createdSegmentIds: $createdSegmentIds, ')
          ..write('createdAt: $createdAt, ')
          ..write('undoneAt: $undoneAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlossariesTable extends Glossaries
    with TableInfo<$GlossariesTable, Glossary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlossariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceLanguageMeta = const VerificationMeta(
    'sourceLanguage',
  );
  @override
  late final GeneratedColumn<String> sourceLanguage = GeneratedColumn<String>(
    'source_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    sourceLanguage,
    targetLanguage,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'glossaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<Glossary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('source_language')) {
      context.handle(
        _sourceLanguageMeta,
        sourceLanguage.isAcceptableOrUnknown(
          data['source_language']!,
          _sourceLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceLanguageMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Glossary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Glossary(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sourceLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_language'],
      )!,
      targetLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_language'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $GlossariesTable createAlias(String alias) {
    return $GlossariesTable(attachedDatabase, alias);
  }
}

class Glossary extends DataClass implements Insertable<Glossary> {
  final String id;
  final String name;
  final String sourceLanguage;
  final String targetLanguage;
  final int createdAt;
  final int updatedAt;
  const Glossary({
    required this.id,
    required this.name,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['source_language'] = Variable<String>(sourceLanguage);
    map['target_language'] = Variable<String>(targetLanguage);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  GlossariesCompanion toCompanion(bool nullToAbsent) {
    return GlossariesCompanion(
      id: Value(id),
      name: Value(name),
      sourceLanguage: Value(sourceLanguage),
      targetLanguage: Value(targetLanguage),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Glossary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Glossary(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sourceLanguage: serializer.fromJson<String>(json['sourceLanguage']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sourceLanguage': serializer.toJson<String>(sourceLanguage),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Glossary copyWith({
    String? id,
    String? name,
    String? sourceLanguage,
    String? targetLanguage,
    int? createdAt,
    int? updatedAt,
  }) => Glossary(
    id: id ?? this.id,
    name: name ?? this.name,
    sourceLanguage: sourceLanguage ?? this.sourceLanguage,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Glossary copyWithCompanion(GlossariesCompanion data) {
    return Glossary(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sourceLanguage: data.sourceLanguage.present
          ? data.sourceLanguage.value
          : this.sourceLanguage,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Glossary(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    sourceLanguage,
    targetLanguage,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Glossary &&
          other.id == this.id &&
          other.name == this.name &&
          other.sourceLanguage == this.sourceLanguage &&
          other.targetLanguage == this.targetLanguage &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GlossariesCompanion extends UpdateCompanion<Glossary> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> sourceLanguage;
  final Value<String> targetLanguage;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const GlossariesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sourceLanguage = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlossariesCompanion.insert({
    required String id,
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       sourceLanguage = Value(sourceLanguage),
       targetLanguage = Value(targetLanguage),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Glossary> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? sourceLanguage,
    Expression<String>? targetLanguage,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sourceLanguage != null) 'source_language': sourceLanguage,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlossariesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? sourceLanguage,
    Value<String>? targetLanguage,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return GlossariesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sourceLanguage.present) {
      map['source_language'] = Variable<String>(sourceLanguage.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GlossariesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlossaryEntriesTable extends GlossaryEntries
    with TableInfo<$GlossaryEntriesTable, GlossaryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlossaryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _glossaryIdMeta = const VerificationMeta(
    'glossaryId',
  );
  @override
  late final GeneratedColumn<String> glossaryId = GeneratedColumn<String>(
    'glossary_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES glossaries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sourceTermMeta = const VerificationMeta(
    'sourceTerm',
  );
  @override
  late final GeneratedColumn<String> sourceTerm = GeneratedColumn<String>(
    'source_term',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preferredTargetMeta = const VerificationMeta(
    'preferredTarget',
  );
  @override
  late final GeneratedColumn<String> preferredTarget = GeneratedColumn<String>(
    'preferred_target',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alternativesMeta = const VerificationMeta(
    'alternatives',
  );
  @override
  late final GeneratedColumn<String> alternatives = GeneratedColumn<String>(
    'alternatives',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    glossaryId,
    sourceTerm,
    preferredTarget,
    alternatives,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'glossary_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<GlossaryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('glossary_id')) {
      context.handle(
        _glossaryIdMeta,
        glossaryId.isAcceptableOrUnknown(data['glossary_id']!, _glossaryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_glossaryIdMeta);
    }
    if (data.containsKey('source_term')) {
      context.handle(
        _sourceTermMeta,
        sourceTerm.isAcceptableOrUnknown(data['source_term']!, _sourceTermMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTermMeta);
    }
    if (data.containsKey('preferred_target')) {
      context.handle(
        _preferredTargetMeta,
        preferredTarget.isAcceptableOrUnknown(
          data['preferred_target']!,
          _preferredTargetMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_preferredTargetMeta);
    }
    if (data.containsKey('alternatives')) {
      context.handle(
        _alternativesMeta,
        alternatives.isAcceptableOrUnknown(
          data['alternatives']!,
          _alternativesMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GlossaryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GlossaryEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      glossaryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}glossary_id'],
      )!,
      sourceTerm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_term'],
      )!,
      preferredTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_target'],
      )!,
      alternatives: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alternatives'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $GlossaryEntriesTable createAlias(String alias) {
    return $GlossaryEntriesTable(attachedDatabase, alias);
  }
}

class GlossaryEntry extends DataClass implements Insertable<GlossaryEntry> {
  final String id;
  final String glossaryId;
  final String sourceTerm;
  final String preferredTarget;
  final String alternatives;
  final String? note;
  final int createdAt;
  final int updatedAt;
  const GlossaryEntry({
    required this.id,
    required this.glossaryId,
    required this.sourceTerm,
    required this.preferredTarget,
    required this.alternatives,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['glossary_id'] = Variable<String>(glossaryId);
    map['source_term'] = Variable<String>(sourceTerm);
    map['preferred_target'] = Variable<String>(preferredTarget);
    map['alternatives'] = Variable<String>(alternatives);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  GlossaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return GlossaryEntriesCompanion(
      id: Value(id),
      glossaryId: Value(glossaryId),
      sourceTerm: Value(sourceTerm),
      preferredTarget: Value(preferredTarget),
      alternatives: Value(alternatives),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory GlossaryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GlossaryEntry(
      id: serializer.fromJson<String>(json['id']),
      glossaryId: serializer.fromJson<String>(json['glossaryId']),
      sourceTerm: serializer.fromJson<String>(json['sourceTerm']),
      preferredTarget: serializer.fromJson<String>(json['preferredTarget']),
      alternatives: serializer.fromJson<String>(json['alternatives']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'glossaryId': serializer.toJson<String>(glossaryId),
      'sourceTerm': serializer.toJson<String>(sourceTerm),
      'preferredTarget': serializer.toJson<String>(preferredTarget),
      'alternatives': serializer.toJson<String>(alternatives),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  GlossaryEntry copyWith({
    String? id,
    String? glossaryId,
    String? sourceTerm,
    String? preferredTarget,
    String? alternatives,
    Value<String?> note = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => GlossaryEntry(
    id: id ?? this.id,
    glossaryId: glossaryId ?? this.glossaryId,
    sourceTerm: sourceTerm ?? this.sourceTerm,
    preferredTarget: preferredTarget ?? this.preferredTarget,
    alternatives: alternatives ?? this.alternatives,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  GlossaryEntry copyWithCompanion(GlossaryEntriesCompanion data) {
    return GlossaryEntry(
      id: data.id.present ? data.id.value : this.id,
      glossaryId: data.glossaryId.present
          ? data.glossaryId.value
          : this.glossaryId,
      sourceTerm: data.sourceTerm.present
          ? data.sourceTerm.value
          : this.sourceTerm,
      preferredTarget: data.preferredTarget.present
          ? data.preferredTarget.value
          : this.preferredTarget,
      alternatives: data.alternatives.present
          ? data.alternatives.value
          : this.alternatives,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryEntry(')
          ..write('id: $id, ')
          ..write('glossaryId: $glossaryId, ')
          ..write('sourceTerm: $sourceTerm, ')
          ..write('preferredTarget: $preferredTarget, ')
          ..write('alternatives: $alternatives, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    glossaryId,
    sourceTerm,
    preferredTarget,
    alternatives,
    note,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GlossaryEntry &&
          other.id == this.id &&
          other.glossaryId == this.glossaryId &&
          other.sourceTerm == this.sourceTerm &&
          other.preferredTarget == this.preferredTarget &&
          other.alternatives == this.alternatives &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GlossaryEntriesCompanion extends UpdateCompanion<GlossaryEntry> {
  final Value<String> id;
  final Value<String> glossaryId;
  final Value<String> sourceTerm;
  final Value<String> preferredTarget;
  final Value<String> alternatives;
  final Value<String?> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const GlossaryEntriesCompanion({
    this.id = const Value.absent(),
    this.glossaryId = const Value.absent(),
    this.sourceTerm = const Value.absent(),
    this.preferredTarget = const Value.absent(),
    this.alternatives = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlossaryEntriesCompanion.insert({
    required String id,
    required String glossaryId,
    required String sourceTerm,
    required String preferredTarget,
    this.alternatives = const Value.absent(),
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       glossaryId = Value(glossaryId),
       sourceTerm = Value(sourceTerm),
       preferredTarget = Value(preferredTarget),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<GlossaryEntry> custom({
    Expression<String>? id,
    Expression<String>? glossaryId,
    Expression<String>? sourceTerm,
    Expression<String>? preferredTarget,
    Expression<String>? alternatives,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (glossaryId != null) 'glossary_id': glossaryId,
      if (sourceTerm != null) 'source_term': sourceTerm,
      if (preferredTarget != null) 'preferred_target': preferredTarget,
      if (alternatives != null) 'alternatives': alternatives,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlossaryEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? glossaryId,
    Value<String>? sourceTerm,
    Value<String>? preferredTarget,
    Value<String>? alternatives,
    Value<String?>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return GlossaryEntriesCompanion(
      id: id ?? this.id,
      glossaryId: glossaryId ?? this.glossaryId,
      sourceTerm: sourceTerm ?? this.sourceTerm,
      preferredTarget: preferredTarget ?? this.preferredTarget,
      alternatives: alternatives ?? this.alternatives,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (glossaryId.present) {
      map['glossary_id'] = Variable<String>(glossaryId.value);
    }
    if (sourceTerm.present) {
      map['source_term'] = Variable<String>(sourceTerm.value);
    }
    if (preferredTarget.present) {
      map['preferred_target'] = Variable<String>(preferredTarget.value);
    }
    if (alternatives.present) {
      map['alternatives'] = Variable<String>(alternatives.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('glossaryId: $glossaryId, ')
          ..write('sourceTerm: $sourceTerm, ')
          ..write('preferredTarget: $preferredTarget, ')
          ..write('alternatives: $alternatives, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectGlossariesTable extends ProjectGlossaries
    with TableInfo<$ProjectGlossariesTable, ProjectGlossary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectGlossariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _glossaryIdMeta = const VerificationMeta(
    'glossaryId',
  );
  @override
  late final GeneratedColumn<String> glossaryId = GeneratedColumn<String>(
    'glossary_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES glossaries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    projectId,
    glossaryId,
    enabled,
    priority,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_glossaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectGlossary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('glossary_id')) {
      context.handle(
        _glossaryIdMeta,
        glossaryId.isAcceptableOrUnknown(data['glossary_id']!, _glossaryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_glossaryIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {projectId, glossaryId};
  @override
  ProjectGlossary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectGlossary(
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      glossaryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}glossary_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
    );
  }

  @override
  $ProjectGlossariesTable createAlias(String alias) {
    return $ProjectGlossariesTable(attachedDatabase, alias);
  }
}

class ProjectGlossary extends DataClass implements Insertable<ProjectGlossary> {
  final String projectId;
  final String glossaryId;
  final bool enabled;
  final int priority;
  const ProjectGlossary({
    required this.projectId,
    required this.glossaryId,
    required this.enabled,
    required this.priority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['project_id'] = Variable<String>(projectId);
    map['glossary_id'] = Variable<String>(glossaryId);
    map['enabled'] = Variable<bool>(enabled);
    map['priority'] = Variable<int>(priority);
    return map;
  }

  ProjectGlossariesCompanion toCompanion(bool nullToAbsent) {
    return ProjectGlossariesCompanion(
      projectId: Value(projectId),
      glossaryId: Value(glossaryId),
      enabled: Value(enabled),
      priority: Value(priority),
    );
  }

  factory ProjectGlossary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectGlossary(
      projectId: serializer.fromJson<String>(json['projectId']),
      glossaryId: serializer.fromJson<String>(json['glossaryId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      priority: serializer.fromJson<int>(json['priority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'projectId': serializer.toJson<String>(projectId),
      'glossaryId': serializer.toJson<String>(glossaryId),
      'enabled': serializer.toJson<bool>(enabled),
      'priority': serializer.toJson<int>(priority),
    };
  }

  ProjectGlossary copyWith({
    String? projectId,
    String? glossaryId,
    bool? enabled,
    int? priority,
  }) => ProjectGlossary(
    projectId: projectId ?? this.projectId,
    glossaryId: glossaryId ?? this.glossaryId,
    enabled: enabled ?? this.enabled,
    priority: priority ?? this.priority,
  );
  ProjectGlossary copyWithCompanion(ProjectGlossariesCompanion data) {
    return ProjectGlossary(
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      glossaryId: data.glossaryId.present
          ? data.glossaryId.value
          : this.glossaryId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      priority: data.priority.present ? data.priority.value : this.priority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectGlossary(')
          ..write('projectId: $projectId, ')
          ..write('glossaryId: $glossaryId, ')
          ..write('enabled: $enabled, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(projectId, glossaryId, enabled, priority);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectGlossary &&
          other.projectId == this.projectId &&
          other.glossaryId == this.glossaryId &&
          other.enabled == this.enabled &&
          other.priority == this.priority);
}

class ProjectGlossariesCompanion extends UpdateCompanion<ProjectGlossary> {
  final Value<String> projectId;
  final Value<String> glossaryId;
  final Value<bool> enabled;
  final Value<int> priority;
  final Value<int> rowid;
  const ProjectGlossariesCompanion({
    this.projectId = const Value.absent(),
    this.glossaryId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.priority = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectGlossariesCompanion.insert({
    required String projectId,
    required String glossaryId,
    this.enabled = const Value.absent(),
    required int priority,
    this.rowid = const Value.absent(),
  }) : projectId = Value(projectId),
       glossaryId = Value(glossaryId),
       priority = Value(priority);
  static Insertable<ProjectGlossary> custom({
    Expression<String>? projectId,
    Expression<String>? glossaryId,
    Expression<bool>? enabled,
    Expression<int>? priority,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (projectId != null) 'project_id': projectId,
      if (glossaryId != null) 'glossary_id': glossaryId,
      if (enabled != null) 'enabled': enabled,
      if (priority != null) 'priority': priority,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectGlossariesCompanion copyWith({
    Value<String>? projectId,
    Value<String>? glossaryId,
    Value<bool>? enabled,
    Value<int>? priority,
    Value<int>? rowid,
  }) {
    return ProjectGlossariesCompanion(
      projectId: projectId ?? this.projectId,
      glossaryId: glossaryId ?? this.glossaryId,
      enabled: enabled ?? this.enabled,
      priority: priority ?? this.priority,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (glossaryId.present) {
      map['glossary_id'] = Variable<String>(glossaryId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectGlossariesCompanion(')
          ..write('projectId: $projectId, ')
          ..write('glossaryId: $glossaryId, ')
          ..write('enabled: $enabled, ')
          ..write('priority: $priority, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TranslationMemoriesTable extends TranslationMemories
    with TableInfo<$TranslationMemoriesTable, TranslationMemory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TranslationMemoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceLanguageMeta = const VerificationMeta(
    'sourceLanguage',
  );
  @override
  late final GeneratedColumn<String> sourceLanguage = GeneratedColumn<String>(
    'source_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    sourceLanguage,
    targetLanguage,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'translation_memories';
  @override
  VerificationContext validateIntegrity(
    Insertable<TranslationMemory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('source_language')) {
      context.handle(
        _sourceLanguageMeta,
        sourceLanguage.isAcceptableOrUnknown(
          data['source_language']!,
          _sourceLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceLanguageMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TranslationMemory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TranslationMemory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sourceLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_language'],
      )!,
      targetLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_language'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TranslationMemoriesTable createAlias(String alias) {
    return $TranslationMemoriesTable(attachedDatabase, alias);
  }
}

class TranslationMemory extends DataClass
    implements Insertable<TranslationMemory> {
  final String id;
  final String name;
  final String sourceLanguage;
  final String targetLanguage;
  final int createdAt;
  final int updatedAt;
  const TranslationMemory({
    required this.id,
    required this.name,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['source_language'] = Variable<String>(sourceLanguage);
    map['target_language'] = Variable<String>(targetLanguage);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  TranslationMemoriesCompanion toCompanion(bool nullToAbsent) {
    return TranslationMemoriesCompanion(
      id: Value(id),
      name: Value(name),
      sourceLanguage: Value(sourceLanguage),
      targetLanguage: Value(targetLanguage),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TranslationMemory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TranslationMemory(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sourceLanguage: serializer.fromJson<String>(json['sourceLanguage']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sourceLanguage': serializer.toJson<String>(sourceLanguage),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  TranslationMemory copyWith({
    String? id,
    String? name,
    String? sourceLanguage,
    String? targetLanguage,
    int? createdAt,
    int? updatedAt,
  }) => TranslationMemory(
    id: id ?? this.id,
    name: name ?? this.name,
    sourceLanguage: sourceLanguage ?? this.sourceLanguage,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TranslationMemory copyWithCompanion(TranslationMemoriesCompanion data) {
    return TranslationMemory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sourceLanguage: data.sourceLanguage.present
          ? data.sourceLanguage.value
          : this.sourceLanguage,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TranslationMemory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    sourceLanguage,
    targetLanguage,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TranslationMemory &&
          other.id == this.id &&
          other.name == this.name &&
          other.sourceLanguage == this.sourceLanguage &&
          other.targetLanguage == this.targetLanguage &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TranslationMemoriesCompanion extends UpdateCompanion<TranslationMemory> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> sourceLanguage;
  final Value<String> targetLanguage;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const TranslationMemoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sourceLanguage = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TranslationMemoriesCompanion.insert({
    required String id,
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       sourceLanguage = Value(sourceLanguage),
       targetLanguage = Value(targetLanguage),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TranslationMemory> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? sourceLanguage,
    Expression<String>? targetLanguage,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sourceLanguage != null) 'source_language': sourceLanguage,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TranslationMemoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? sourceLanguage,
    Value<String>? targetLanguage,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return TranslationMemoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sourceLanguage.present) {
      map['source_language'] = Variable<String>(sourceLanguage.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TranslationMemoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemoryEntriesTable extends MemoryEntries
    with TableInfo<$MemoryEntriesTable, MemoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemoryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memoryIdMeta = const VerificationMeta(
    'memoryId',
  );
  @override
  late final GeneratedColumn<String> memoryId = GeneratedColumn<String>(
    'memory_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES translation_memories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sourceTextMeta = const VerificationMeta(
    'sourceText',
  );
  @override
  late final GeneratedColumn<String> sourceText = GeneratedColumn<String>(
    'source_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedSourceMeta = const VerificationMeta(
    'normalizedSource',
  );
  @override
  late final GeneratedColumn<String> normalizedSource = GeneratedColumn<String>(
    'normalized_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTextMeta = const VerificationMeta(
    'targetText',
  );
  @override
  late final GeneratedColumn<String> targetText = GeneratedColumn<String>(
    'target_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    memoryId,
    sourceText,
    normalizedSource,
    targetText,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'memory_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemoryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('memory_id')) {
      context.handle(
        _memoryIdMeta,
        memoryId.isAcceptableOrUnknown(data['memory_id']!, _memoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memoryIdMeta);
    }
    if (data.containsKey('source_text')) {
      context.handle(
        _sourceTextMeta,
        sourceText.isAcceptableOrUnknown(data['source_text']!, _sourceTextMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTextMeta);
    }
    if (data.containsKey('normalized_source')) {
      context.handle(
        _normalizedSourceMeta,
        normalizedSource.isAcceptableOrUnknown(
          data['normalized_source']!,
          _normalizedSourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedSourceMeta);
    }
    if (data.containsKey('target_text')) {
      context.handle(
        _targetTextMeta,
        targetText.isAcceptableOrUnknown(data['target_text']!, _targetTextMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTextMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {memoryId, normalizedSource, targetText},
  ];
  @override
  MemoryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemoryEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      memoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memory_id'],
      )!,
      sourceText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_text'],
      )!,
      normalizedSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_source'],
      )!,
      targetText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_text'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MemoryEntriesTable createAlias(String alias) {
    return $MemoryEntriesTable(attachedDatabase, alias);
  }
}

class MemoryEntry extends DataClass implements Insertable<MemoryEntry> {
  final String id;
  final String memoryId;
  final String sourceText;
  final String normalizedSource;
  final String targetText;
  final int createdAt;
  const MemoryEntry({
    required this.id,
    required this.memoryId,
    required this.sourceText,
    required this.normalizedSource,
    required this.targetText,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['memory_id'] = Variable<String>(memoryId);
    map['source_text'] = Variable<String>(sourceText);
    map['normalized_source'] = Variable<String>(normalizedSource);
    map['target_text'] = Variable<String>(targetText);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MemoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return MemoryEntriesCompanion(
      id: Value(id),
      memoryId: Value(memoryId),
      sourceText: Value(sourceText),
      normalizedSource: Value(normalizedSource),
      targetText: Value(targetText),
      createdAt: Value(createdAt),
    );
  }

  factory MemoryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemoryEntry(
      id: serializer.fromJson<String>(json['id']),
      memoryId: serializer.fromJson<String>(json['memoryId']),
      sourceText: serializer.fromJson<String>(json['sourceText']),
      normalizedSource: serializer.fromJson<String>(json['normalizedSource']),
      targetText: serializer.fromJson<String>(json['targetText']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'memoryId': serializer.toJson<String>(memoryId),
      'sourceText': serializer.toJson<String>(sourceText),
      'normalizedSource': serializer.toJson<String>(normalizedSource),
      'targetText': serializer.toJson<String>(targetText),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  MemoryEntry copyWith({
    String? id,
    String? memoryId,
    String? sourceText,
    String? normalizedSource,
    String? targetText,
    int? createdAt,
  }) => MemoryEntry(
    id: id ?? this.id,
    memoryId: memoryId ?? this.memoryId,
    sourceText: sourceText ?? this.sourceText,
    normalizedSource: normalizedSource ?? this.normalizedSource,
    targetText: targetText ?? this.targetText,
    createdAt: createdAt ?? this.createdAt,
  );
  MemoryEntry copyWithCompanion(MemoryEntriesCompanion data) {
    return MemoryEntry(
      id: data.id.present ? data.id.value : this.id,
      memoryId: data.memoryId.present ? data.memoryId.value : this.memoryId,
      sourceText: data.sourceText.present
          ? data.sourceText.value
          : this.sourceText,
      normalizedSource: data.normalizedSource.present
          ? data.normalizedSource.value
          : this.normalizedSource,
      targetText: data.targetText.present
          ? data.targetText.value
          : this.targetText,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemoryEntry(')
          ..write('id: $id, ')
          ..write('memoryId: $memoryId, ')
          ..write('sourceText: $sourceText, ')
          ..write('normalizedSource: $normalizedSource, ')
          ..write('targetText: $targetText, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    memoryId,
    sourceText,
    normalizedSource,
    targetText,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemoryEntry &&
          other.id == this.id &&
          other.memoryId == this.memoryId &&
          other.sourceText == this.sourceText &&
          other.normalizedSource == this.normalizedSource &&
          other.targetText == this.targetText &&
          other.createdAt == this.createdAt);
}

class MemoryEntriesCompanion extends UpdateCompanion<MemoryEntry> {
  final Value<String> id;
  final Value<String> memoryId;
  final Value<String> sourceText;
  final Value<String> normalizedSource;
  final Value<String> targetText;
  final Value<int> createdAt;
  final Value<int> rowid;
  const MemoryEntriesCompanion({
    this.id = const Value.absent(),
    this.memoryId = const Value.absent(),
    this.sourceText = const Value.absent(),
    this.normalizedSource = const Value.absent(),
    this.targetText = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemoryEntriesCompanion.insert({
    required String id,
    required String memoryId,
    required String sourceText,
    required String normalizedSource,
    required String targetText,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       memoryId = Value(memoryId),
       sourceText = Value(sourceText),
       normalizedSource = Value(normalizedSource),
       targetText = Value(targetText),
       createdAt = Value(createdAt);
  static Insertable<MemoryEntry> custom({
    Expression<String>? id,
    Expression<String>? memoryId,
    Expression<String>? sourceText,
    Expression<String>? normalizedSource,
    Expression<String>? targetText,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memoryId != null) 'memory_id': memoryId,
      if (sourceText != null) 'source_text': sourceText,
      if (normalizedSource != null) 'normalized_source': normalizedSource,
      if (targetText != null) 'target_text': targetText,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemoryEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? memoryId,
    Value<String>? sourceText,
    Value<String>? normalizedSource,
    Value<String>? targetText,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return MemoryEntriesCompanion(
      id: id ?? this.id,
      memoryId: memoryId ?? this.memoryId,
      sourceText: sourceText ?? this.sourceText,
      normalizedSource: normalizedSource ?? this.normalizedSource,
      targetText: targetText ?? this.targetText,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (memoryId.present) {
      map['memory_id'] = Variable<String>(memoryId.value);
    }
    if (sourceText.present) {
      map['source_text'] = Variable<String>(sourceText.value);
    }
    if (normalizedSource.present) {
      map['normalized_source'] = Variable<String>(normalizedSource.value);
    }
    if (targetText.present) {
      map['target_text'] = Variable<String>(targetText.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('memoryId: $memoryId, ')
          ..write('sourceText: $sourceText, ')
          ..write('normalizedSource: $normalizedSource, ')
          ..write('targetText: $targetText, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemoryContributionsTable extends MemoryContributions
    with TableInfo<$MemoryContributionsTable, MemoryContribution> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemoryContributionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memoryIdMeta = const VerificationMeta(
    'memoryId',
  );
  @override
  late final GeneratedColumn<String> memoryId = GeneratedColumn<String>(
    'memory_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES translation_memories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _segmentIdMeta = const VerificationMeta(
    'segmentId',
  );
  @override
  late final GeneratedColumn<String> segmentId = GeneratedColumn<String>(
    'segment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES memory_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sourceSnapshotMeta = const VerificationMeta(
    'sourceSnapshot',
  );
  @override
  late final GeneratedColumn<String> sourceSnapshot = GeneratedColumn<String>(
    'source_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetSnapshotMeta = const VerificationMeta(
    'targetSnapshot',
  );
  @override
  late final GeneratedColumn<String> targetSnapshot = GeneratedColumn<String>(
    'target_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCurrentMeta = const VerificationMeta(
    'isCurrent',
  );
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
    'is_current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_current" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _contributedAtMeta = const VerificationMeta(
    'contributedAt',
  );
  @override
  late final GeneratedColumn<int> contributedAt = GeneratedColumn<int>(
    'contributed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supersededAtMeta = const VerificationMeta(
    'supersededAt',
  );
  @override
  late final GeneratedColumn<int> supersededAt = GeneratedColumn<int>(
    'superseded_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    memoryId,
    segmentId,
    entryId,
    sourceSnapshot,
    targetSnapshot,
    isCurrent,
    contributedAt,
    supersededAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'memory_contributions';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemoryContribution> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('memory_id')) {
      context.handle(
        _memoryIdMeta,
        memoryId.isAcceptableOrUnknown(data['memory_id']!, _memoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memoryIdMeta);
    }
    if (data.containsKey('segment_id')) {
      context.handle(
        _segmentIdMeta,
        segmentId.isAcceptableOrUnknown(data['segment_id']!, _segmentIdMeta),
      );
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('source_snapshot')) {
      context.handle(
        _sourceSnapshotMeta,
        sourceSnapshot.isAcceptableOrUnknown(
          data['source_snapshot']!,
          _sourceSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceSnapshotMeta);
    }
    if (data.containsKey('target_snapshot')) {
      context.handle(
        _targetSnapshotMeta,
        targetSnapshot.isAcceptableOrUnknown(
          data['target_snapshot']!,
          _targetSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetSnapshotMeta);
    }
    if (data.containsKey('is_current')) {
      context.handle(
        _isCurrentMeta,
        isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta),
      );
    }
    if (data.containsKey('contributed_at')) {
      context.handle(
        _contributedAtMeta,
        contributedAt.isAcceptableOrUnknown(
          data['contributed_at']!,
          _contributedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contributedAtMeta);
    }
    if (data.containsKey('superseded_at')) {
      context.handle(
        _supersededAtMeta,
        supersededAt.isAcceptableOrUnknown(
          data['superseded_at']!,
          _supersededAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MemoryContribution map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemoryContribution(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      memoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memory_id'],
      )!,
      segmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}segment_id'],
      ),
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      sourceSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_snapshot'],
      )!,
      targetSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_snapshot'],
      )!,
      isCurrent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_current'],
      )!,
      contributedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contributed_at'],
      )!,
      supersededAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}superseded_at'],
      ),
    );
  }

  @override
  $MemoryContributionsTable createAlias(String alias) {
    return $MemoryContributionsTable(attachedDatabase, alias);
  }
}

class MemoryContribution extends DataClass
    implements Insertable<MemoryContribution> {
  final String id;
  final String memoryId;
  final String? segmentId;
  final String entryId;
  final String sourceSnapshot;
  final String targetSnapshot;
  final bool isCurrent;
  final int contributedAt;
  final int? supersededAt;
  const MemoryContribution({
    required this.id,
    required this.memoryId,
    this.segmentId,
    required this.entryId,
    required this.sourceSnapshot,
    required this.targetSnapshot,
    required this.isCurrent,
    required this.contributedAt,
    this.supersededAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['memory_id'] = Variable<String>(memoryId);
    if (!nullToAbsent || segmentId != null) {
      map['segment_id'] = Variable<String>(segmentId);
    }
    map['entry_id'] = Variable<String>(entryId);
    map['source_snapshot'] = Variable<String>(sourceSnapshot);
    map['target_snapshot'] = Variable<String>(targetSnapshot);
    map['is_current'] = Variable<bool>(isCurrent);
    map['contributed_at'] = Variable<int>(contributedAt);
    if (!nullToAbsent || supersededAt != null) {
      map['superseded_at'] = Variable<int>(supersededAt);
    }
    return map;
  }

  MemoryContributionsCompanion toCompanion(bool nullToAbsent) {
    return MemoryContributionsCompanion(
      id: Value(id),
      memoryId: Value(memoryId),
      segmentId: segmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(segmentId),
      entryId: Value(entryId),
      sourceSnapshot: Value(sourceSnapshot),
      targetSnapshot: Value(targetSnapshot),
      isCurrent: Value(isCurrent),
      contributedAt: Value(contributedAt),
      supersededAt: supersededAt == null && nullToAbsent
          ? const Value.absent()
          : Value(supersededAt),
    );
  }

  factory MemoryContribution.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemoryContribution(
      id: serializer.fromJson<String>(json['id']),
      memoryId: serializer.fromJson<String>(json['memoryId']),
      segmentId: serializer.fromJson<String?>(json['segmentId']),
      entryId: serializer.fromJson<String>(json['entryId']),
      sourceSnapshot: serializer.fromJson<String>(json['sourceSnapshot']),
      targetSnapshot: serializer.fromJson<String>(json['targetSnapshot']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      contributedAt: serializer.fromJson<int>(json['contributedAt']),
      supersededAt: serializer.fromJson<int?>(json['supersededAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'memoryId': serializer.toJson<String>(memoryId),
      'segmentId': serializer.toJson<String?>(segmentId),
      'entryId': serializer.toJson<String>(entryId),
      'sourceSnapshot': serializer.toJson<String>(sourceSnapshot),
      'targetSnapshot': serializer.toJson<String>(targetSnapshot),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'contributedAt': serializer.toJson<int>(contributedAt),
      'supersededAt': serializer.toJson<int?>(supersededAt),
    };
  }

  MemoryContribution copyWith({
    String? id,
    String? memoryId,
    Value<String?> segmentId = const Value.absent(),
    String? entryId,
    String? sourceSnapshot,
    String? targetSnapshot,
    bool? isCurrent,
    int? contributedAt,
    Value<int?> supersededAt = const Value.absent(),
  }) => MemoryContribution(
    id: id ?? this.id,
    memoryId: memoryId ?? this.memoryId,
    segmentId: segmentId.present ? segmentId.value : this.segmentId,
    entryId: entryId ?? this.entryId,
    sourceSnapshot: sourceSnapshot ?? this.sourceSnapshot,
    targetSnapshot: targetSnapshot ?? this.targetSnapshot,
    isCurrent: isCurrent ?? this.isCurrent,
    contributedAt: contributedAt ?? this.contributedAt,
    supersededAt: supersededAt.present ? supersededAt.value : this.supersededAt,
  );
  MemoryContribution copyWithCompanion(MemoryContributionsCompanion data) {
    return MemoryContribution(
      id: data.id.present ? data.id.value : this.id,
      memoryId: data.memoryId.present ? data.memoryId.value : this.memoryId,
      segmentId: data.segmentId.present ? data.segmentId.value : this.segmentId,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      sourceSnapshot: data.sourceSnapshot.present
          ? data.sourceSnapshot.value
          : this.sourceSnapshot,
      targetSnapshot: data.targetSnapshot.present
          ? data.targetSnapshot.value
          : this.targetSnapshot,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      contributedAt: data.contributedAt.present
          ? data.contributedAt.value
          : this.contributedAt,
      supersededAt: data.supersededAt.present
          ? data.supersededAt.value
          : this.supersededAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemoryContribution(')
          ..write('id: $id, ')
          ..write('memoryId: $memoryId, ')
          ..write('segmentId: $segmentId, ')
          ..write('entryId: $entryId, ')
          ..write('sourceSnapshot: $sourceSnapshot, ')
          ..write('targetSnapshot: $targetSnapshot, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('contributedAt: $contributedAt, ')
          ..write('supersededAt: $supersededAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    memoryId,
    segmentId,
    entryId,
    sourceSnapshot,
    targetSnapshot,
    isCurrent,
    contributedAt,
    supersededAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemoryContribution &&
          other.id == this.id &&
          other.memoryId == this.memoryId &&
          other.segmentId == this.segmentId &&
          other.entryId == this.entryId &&
          other.sourceSnapshot == this.sourceSnapshot &&
          other.targetSnapshot == this.targetSnapshot &&
          other.isCurrent == this.isCurrent &&
          other.contributedAt == this.contributedAt &&
          other.supersededAt == this.supersededAt);
}

class MemoryContributionsCompanion extends UpdateCompanion<MemoryContribution> {
  final Value<String> id;
  final Value<String> memoryId;
  final Value<String?> segmentId;
  final Value<String> entryId;
  final Value<String> sourceSnapshot;
  final Value<String> targetSnapshot;
  final Value<bool> isCurrent;
  final Value<int> contributedAt;
  final Value<int?> supersededAt;
  final Value<int> rowid;
  const MemoryContributionsCompanion({
    this.id = const Value.absent(),
    this.memoryId = const Value.absent(),
    this.segmentId = const Value.absent(),
    this.entryId = const Value.absent(),
    this.sourceSnapshot = const Value.absent(),
    this.targetSnapshot = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.contributedAt = const Value.absent(),
    this.supersededAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemoryContributionsCompanion.insert({
    required String id,
    required String memoryId,
    this.segmentId = const Value.absent(),
    required String entryId,
    required String sourceSnapshot,
    required String targetSnapshot,
    this.isCurrent = const Value.absent(),
    required int contributedAt,
    this.supersededAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       memoryId = Value(memoryId),
       entryId = Value(entryId),
       sourceSnapshot = Value(sourceSnapshot),
       targetSnapshot = Value(targetSnapshot),
       contributedAt = Value(contributedAt);
  static Insertable<MemoryContribution> custom({
    Expression<String>? id,
    Expression<String>? memoryId,
    Expression<String>? segmentId,
    Expression<String>? entryId,
    Expression<String>? sourceSnapshot,
    Expression<String>? targetSnapshot,
    Expression<bool>? isCurrent,
    Expression<int>? contributedAt,
    Expression<int>? supersededAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memoryId != null) 'memory_id': memoryId,
      if (segmentId != null) 'segment_id': segmentId,
      if (entryId != null) 'entry_id': entryId,
      if (sourceSnapshot != null) 'source_snapshot': sourceSnapshot,
      if (targetSnapshot != null) 'target_snapshot': targetSnapshot,
      if (isCurrent != null) 'is_current': isCurrent,
      if (contributedAt != null) 'contributed_at': contributedAt,
      if (supersededAt != null) 'superseded_at': supersededAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemoryContributionsCompanion copyWith({
    Value<String>? id,
    Value<String>? memoryId,
    Value<String?>? segmentId,
    Value<String>? entryId,
    Value<String>? sourceSnapshot,
    Value<String>? targetSnapshot,
    Value<bool>? isCurrent,
    Value<int>? contributedAt,
    Value<int?>? supersededAt,
    Value<int>? rowid,
  }) {
    return MemoryContributionsCompanion(
      id: id ?? this.id,
      memoryId: memoryId ?? this.memoryId,
      segmentId: segmentId ?? this.segmentId,
      entryId: entryId ?? this.entryId,
      sourceSnapshot: sourceSnapshot ?? this.sourceSnapshot,
      targetSnapshot: targetSnapshot ?? this.targetSnapshot,
      isCurrent: isCurrent ?? this.isCurrent,
      contributedAt: contributedAt ?? this.contributedAt,
      supersededAt: supersededAt ?? this.supersededAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (memoryId.present) {
      map['memory_id'] = Variable<String>(memoryId.value);
    }
    if (segmentId.present) {
      map['segment_id'] = Variable<String>(segmentId.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (sourceSnapshot.present) {
      map['source_snapshot'] = Variable<String>(sourceSnapshot.value);
    }
    if (targetSnapshot.present) {
      map['target_snapshot'] = Variable<String>(targetSnapshot.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (contributedAt.present) {
      map['contributed_at'] = Variable<int>(contributedAt.value);
    }
    if (supersededAt.present) {
      map['superseded_at'] = Variable<int>(supersededAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemoryContributionsCompanion(')
          ..write('id: $id, ')
          ..write('memoryId: $memoryId, ')
          ..write('segmentId: $segmentId, ')
          ..write('entryId: $entryId, ')
          ..write('sourceSnapshot: $sourceSnapshot, ')
          ..write('targetSnapshot: $targetSnapshot, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('contributedAt: $contributedAt, ')
          ..write('supersededAt: $supersededAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectMemoriesTable extends ProjectMemories
    with TableInfo<$ProjectMemoriesTable, ProjectMemory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectMemoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _memoryIdMeta = const VerificationMeta(
    'memoryId',
  );
  @override
  late final GeneratedColumn<String> memoryId = GeneratedColumn<String>(
    'memory_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES translation_memories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    projectId,
    memoryId,
    enabled,
    priority,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_memories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectMemory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('memory_id')) {
      context.handle(
        _memoryIdMeta,
        memoryId.isAcceptableOrUnknown(data['memory_id']!, _memoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memoryIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {projectId, memoryId};
  @override
  ProjectMemory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectMemory(
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      memoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memory_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
    );
  }

  @override
  $ProjectMemoriesTable createAlias(String alias) {
    return $ProjectMemoriesTable(attachedDatabase, alias);
  }
}

class ProjectMemory extends DataClass implements Insertable<ProjectMemory> {
  final String projectId;
  final String memoryId;
  final bool enabled;
  final int priority;
  const ProjectMemory({
    required this.projectId,
    required this.memoryId,
    required this.enabled,
    required this.priority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['project_id'] = Variable<String>(projectId);
    map['memory_id'] = Variable<String>(memoryId);
    map['enabled'] = Variable<bool>(enabled);
    map['priority'] = Variable<int>(priority);
    return map;
  }

  ProjectMemoriesCompanion toCompanion(bool nullToAbsent) {
    return ProjectMemoriesCompanion(
      projectId: Value(projectId),
      memoryId: Value(memoryId),
      enabled: Value(enabled),
      priority: Value(priority),
    );
  }

  factory ProjectMemory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectMemory(
      projectId: serializer.fromJson<String>(json['projectId']),
      memoryId: serializer.fromJson<String>(json['memoryId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      priority: serializer.fromJson<int>(json['priority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'projectId': serializer.toJson<String>(projectId),
      'memoryId': serializer.toJson<String>(memoryId),
      'enabled': serializer.toJson<bool>(enabled),
      'priority': serializer.toJson<int>(priority),
    };
  }

  ProjectMemory copyWith({
    String? projectId,
    String? memoryId,
    bool? enabled,
    int? priority,
  }) => ProjectMemory(
    projectId: projectId ?? this.projectId,
    memoryId: memoryId ?? this.memoryId,
    enabled: enabled ?? this.enabled,
    priority: priority ?? this.priority,
  );
  ProjectMemory copyWithCompanion(ProjectMemoriesCompanion data) {
    return ProjectMemory(
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      memoryId: data.memoryId.present ? data.memoryId.value : this.memoryId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      priority: data.priority.present ? data.priority.value : this.priority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectMemory(')
          ..write('projectId: $projectId, ')
          ..write('memoryId: $memoryId, ')
          ..write('enabled: $enabled, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(projectId, memoryId, enabled, priority);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectMemory &&
          other.projectId == this.projectId &&
          other.memoryId == this.memoryId &&
          other.enabled == this.enabled &&
          other.priority == this.priority);
}

class ProjectMemoriesCompanion extends UpdateCompanion<ProjectMemory> {
  final Value<String> projectId;
  final Value<String> memoryId;
  final Value<bool> enabled;
  final Value<int> priority;
  final Value<int> rowid;
  const ProjectMemoriesCompanion({
    this.projectId = const Value.absent(),
    this.memoryId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.priority = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectMemoriesCompanion.insert({
    required String projectId,
    required String memoryId,
    this.enabled = const Value.absent(),
    required int priority,
    this.rowid = const Value.absent(),
  }) : projectId = Value(projectId),
       memoryId = Value(memoryId),
       priority = Value(priority);
  static Insertable<ProjectMemory> custom({
    Expression<String>? projectId,
    Expression<String>? memoryId,
    Expression<bool>? enabled,
    Expression<int>? priority,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (projectId != null) 'project_id': projectId,
      if (memoryId != null) 'memory_id': memoryId,
      if (enabled != null) 'enabled': enabled,
      if (priority != null) 'priority': priority,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectMemoriesCompanion copyWith({
    Value<String>? projectId,
    Value<String>? memoryId,
    Value<bool>? enabled,
    Value<int>? priority,
    Value<int>? rowid,
  }) {
    return ProjectMemoriesCompanion(
      projectId: projectId ?? this.projectId,
      memoryId: memoryId ?? this.memoryId,
      enabled: enabled ?? this.enabled,
      priority: priority ?? this.priority,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (memoryId.present) {
      map['memory_id'] = Variable<String>(memoryId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectMemoriesCompanion(')
          ..write('projectId: $projectId, ')
          ..write('memoryId: $memoryId, ')
          ..write('enabled: $enabled, ')
          ..write('priority: $priority, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MediaAssetsTable extends MediaAssets
    with TableInfo<$MediaAssetsTable, MediaAsset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaAssetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<String> documentId = GeneratedColumn<String>(
    'document_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES documents (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _originalNameMeta = const VerificationMeta(
    'originalName',
  );
  @override
  late final GeneratedColumn<String> originalName = GeneratedColumn<String>(
    'original_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storageNameMeta = const VerificationMeta(
    'storageName',
  );
  @override
  late final GeneratedColumn<String> storageName = GeneratedColumn<String>(
    'storage_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  @override
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceKindMeta = const VerificationMeta(
    'sourceKind',
  );
  @override
  late final GeneratedColumn<String> sourceKind = GeneratedColumn<String>(
    'source_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unknown'),
  );
  static const VerificationMeta _pageIndexMeta = const VerificationMeta(
    'pageIndex',
  );
  @override
  late final GeneratedColumn<int> pageIndex = GeneratedColumn<int>(
    'page_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _embeddedTextMeta = const VerificationMeta(
    'embeddedText',
  );
  @override
  late final GeneratedColumn<String> embeddedText = GeneratedColumn<String>(
    'embedded_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    documentId,
    originalName,
    storageName,
    sha256,
    mediaType,
    sourceKind,
    pageIndex,
    width,
    height,
    embeddedText,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_assets';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaAsset> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    }
    if (data.containsKey('original_name')) {
      context.handle(
        _originalNameMeta,
        originalName.isAcceptableOrUnknown(
          data['original_name']!,
          _originalNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalNameMeta);
    }
    if (data.containsKey('storage_name')) {
      context.handle(
        _storageNameMeta,
        storageName.isAcceptableOrUnknown(
          data['storage_name']!,
          _storageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_storageNameMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('source_kind')) {
      context.handle(
        _sourceKindMeta,
        sourceKind.isAcceptableOrUnknown(data['source_kind']!, _sourceKindMeta),
      );
    }
    if (data.containsKey('page_index')) {
      context.handle(
        _pageIndexMeta,
        pageIndex.isAcceptableOrUnknown(data['page_index']!, _pageIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_pageIndexMeta);
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    } else if (isInserting) {
      context.missing(_widthMeta);
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('embedded_text')) {
      context.handle(
        _embeddedTextMeta,
        embeddedText.isAcceptableOrUnknown(
          data['embedded_text']!,
          _embeddedTextMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaAsset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaAsset(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_id'],
      ),
      originalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_name'],
      )!,
      storageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_name'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      )!,
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      sourceKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_kind'],
      )!,
      pageIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page_index'],
      )!,
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      )!,
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      )!,
      embeddedText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}embedded_text'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MediaAssetsTable createAlias(String alias) {
    return $MediaAssetsTable(attachedDatabase, alias);
  }
}

class MediaAsset extends DataClass implements Insertable<MediaAsset> {
  final String id;
  final String projectId;
  final String? documentId;
  final String originalName;
  final String storageName;
  final String sha256;
  final String mediaType;
  final String sourceKind;
  final int pageIndex;
  final int width;
  final int height;
  final String? embeddedText;
  final int createdAt;
  const MediaAsset({
    required this.id,
    required this.projectId,
    this.documentId,
    required this.originalName,
    required this.storageName,
    required this.sha256,
    required this.mediaType,
    required this.sourceKind,
    required this.pageIndex,
    required this.width,
    required this.height,
    this.embeddedText,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    if (!nullToAbsent || documentId != null) {
      map['document_id'] = Variable<String>(documentId);
    }
    map['original_name'] = Variable<String>(originalName);
    map['storage_name'] = Variable<String>(storageName);
    map['sha256'] = Variable<String>(sha256);
    map['media_type'] = Variable<String>(mediaType);
    map['source_kind'] = Variable<String>(sourceKind);
    map['page_index'] = Variable<int>(pageIndex);
    map['width'] = Variable<int>(width);
    map['height'] = Variable<int>(height);
    if (!nullToAbsent || embeddedText != null) {
      map['embedded_text'] = Variable<String>(embeddedText);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MediaAssetsCompanion toCompanion(bool nullToAbsent) {
    return MediaAssetsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      documentId: documentId == null && nullToAbsent
          ? const Value.absent()
          : Value(documentId),
      originalName: Value(originalName),
      storageName: Value(storageName),
      sha256: Value(sha256),
      mediaType: Value(mediaType),
      sourceKind: Value(sourceKind),
      pageIndex: Value(pageIndex),
      width: Value(width),
      height: Value(height),
      embeddedText: embeddedText == null && nullToAbsent
          ? const Value.absent()
          : Value(embeddedText),
      createdAt: Value(createdAt),
    );
  }

  factory MediaAsset.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaAsset(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      documentId: serializer.fromJson<String?>(json['documentId']),
      originalName: serializer.fromJson<String>(json['originalName']),
      storageName: serializer.fromJson<String>(json['storageName']),
      sha256: serializer.fromJson<String>(json['sha256']),
      mediaType: serializer.fromJson<String>(json['mediaType']),
      sourceKind: serializer.fromJson<String>(json['sourceKind']),
      pageIndex: serializer.fromJson<int>(json['pageIndex']),
      width: serializer.fromJson<int>(json['width']),
      height: serializer.fromJson<int>(json['height']),
      embeddedText: serializer.fromJson<String?>(json['embeddedText']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'documentId': serializer.toJson<String?>(documentId),
      'originalName': serializer.toJson<String>(originalName),
      'storageName': serializer.toJson<String>(storageName),
      'sha256': serializer.toJson<String>(sha256),
      'mediaType': serializer.toJson<String>(mediaType),
      'sourceKind': serializer.toJson<String>(sourceKind),
      'pageIndex': serializer.toJson<int>(pageIndex),
      'width': serializer.toJson<int>(width),
      'height': serializer.toJson<int>(height),
      'embeddedText': serializer.toJson<String?>(embeddedText),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  MediaAsset copyWith({
    String? id,
    String? projectId,
    Value<String?> documentId = const Value.absent(),
    String? originalName,
    String? storageName,
    String? sha256,
    String? mediaType,
    String? sourceKind,
    int? pageIndex,
    int? width,
    int? height,
    Value<String?> embeddedText = const Value.absent(),
    int? createdAt,
  }) => MediaAsset(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    documentId: documentId.present ? documentId.value : this.documentId,
    originalName: originalName ?? this.originalName,
    storageName: storageName ?? this.storageName,
    sha256: sha256 ?? this.sha256,
    mediaType: mediaType ?? this.mediaType,
    sourceKind: sourceKind ?? this.sourceKind,
    pageIndex: pageIndex ?? this.pageIndex,
    width: width ?? this.width,
    height: height ?? this.height,
    embeddedText: embeddedText.present ? embeddedText.value : this.embeddedText,
    createdAt: createdAt ?? this.createdAt,
  );
  MediaAsset copyWithCompanion(MediaAssetsCompanion data) {
    return MediaAsset(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      originalName: data.originalName.present
          ? data.originalName.value
          : this.originalName,
      storageName: data.storageName.present
          ? data.storageName.value
          : this.storageName,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      sourceKind: data.sourceKind.present
          ? data.sourceKind.value
          : this.sourceKind,
      pageIndex: data.pageIndex.present ? data.pageIndex.value : this.pageIndex,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      embeddedText: data.embeddedText.present
          ? data.embeddedText.value
          : this.embeddedText,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaAsset(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('documentId: $documentId, ')
          ..write('originalName: $originalName, ')
          ..write('storageName: $storageName, ')
          ..write('sha256: $sha256, ')
          ..write('mediaType: $mediaType, ')
          ..write('sourceKind: $sourceKind, ')
          ..write('pageIndex: $pageIndex, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('embeddedText: $embeddedText, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    documentId,
    originalName,
    storageName,
    sha256,
    mediaType,
    sourceKind,
    pageIndex,
    width,
    height,
    embeddedText,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaAsset &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.documentId == this.documentId &&
          other.originalName == this.originalName &&
          other.storageName == this.storageName &&
          other.sha256 == this.sha256 &&
          other.mediaType == this.mediaType &&
          other.sourceKind == this.sourceKind &&
          other.pageIndex == this.pageIndex &&
          other.width == this.width &&
          other.height == this.height &&
          other.embeddedText == this.embeddedText &&
          other.createdAt == this.createdAt);
}

class MediaAssetsCompanion extends UpdateCompanion<MediaAsset> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String?> documentId;
  final Value<String> originalName;
  final Value<String> storageName;
  final Value<String> sha256;
  final Value<String> mediaType;
  final Value<String> sourceKind;
  final Value<int> pageIndex;
  final Value<int> width;
  final Value<int> height;
  final Value<String?> embeddedText;
  final Value<int> createdAt;
  final Value<int> rowid;
  const MediaAssetsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.documentId = const Value.absent(),
    this.originalName = const Value.absent(),
    this.storageName = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.sourceKind = const Value.absent(),
    this.pageIndex = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.embeddedText = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaAssetsCompanion.insert({
    required String id,
    required String projectId,
    this.documentId = const Value.absent(),
    required String originalName,
    required String storageName,
    required String sha256,
    required String mediaType,
    this.sourceKind = const Value.absent(),
    required int pageIndex,
    required int width,
    required int height,
    this.embeddedText = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       originalName = Value(originalName),
       storageName = Value(storageName),
       sha256 = Value(sha256),
       mediaType = Value(mediaType),
       pageIndex = Value(pageIndex),
       width = Value(width),
       height = Value(height),
       createdAt = Value(createdAt);
  static Insertable<MediaAsset> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? documentId,
    Expression<String>? originalName,
    Expression<String>? storageName,
    Expression<String>? sha256,
    Expression<String>? mediaType,
    Expression<String>? sourceKind,
    Expression<int>? pageIndex,
    Expression<int>? width,
    Expression<int>? height,
    Expression<String>? embeddedText,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (documentId != null) 'document_id': documentId,
      if (originalName != null) 'original_name': originalName,
      if (storageName != null) 'storage_name': storageName,
      if (sha256 != null) 'sha256': sha256,
      if (mediaType != null) 'media_type': mediaType,
      if (sourceKind != null) 'source_kind': sourceKind,
      if (pageIndex != null) 'page_index': pageIndex,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (embeddedText != null) 'embedded_text': embeddedText,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaAssetsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String?>? documentId,
    Value<String>? originalName,
    Value<String>? storageName,
    Value<String>? sha256,
    Value<String>? mediaType,
    Value<String>? sourceKind,
    Value<int>? pageIndex,
    Value<int>? width,
    Value<int>? height,
    Value<String?>? embeddedText,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return MediaAssetsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      documentId: documentId ?? this.documentId,
      originalName: originalName ?? this.originalName,
      storageName: storageName ?? this.storageName,
      sha256: sha256 ?? this.sha256,
      mediaType: mediaType ?? this.mediaType,
      sourceKind: sourceKind ?? this.sourceKind,
      pageIndex: pageIndex ?? this.pageIndex,
      width: width ?? this.width,
      height: height ?? this.height,
      embeddedText: embeddedText ?? this.embeddedText,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<String>(documentId.value);
    }
    if (originalName.present) {
      map['original_name'] = Variable<String>(originalName.value);
    }
    if (storageName.present) {
      map['storage_name'] = Variable<String>(storageName.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (sourceKind.present) {
      map['source_kind'] = Variable<String>(sourceKind.value);
    }
    if (pageIndex.present) {
      map['page_index'] = Variable<int>(pageIndex.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (embeddedText.present) {
      map['embedded_text'] = Variable<String>(embeddedText.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaAssetsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('documentId: $documentId, ')
          ..write('originalName: $originalName, ')
          ..write('storageName: $storageName, ')
          ..write('sha256: $sha256, ')
          ..write('mediaType: $mediaType, ')
          ..write('sourceKind: $sourceKind, ')
          ..write('pageIndex: $pageIndex, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('embeddedText: $embeddedText, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VisualRegionsTable extends VisualRegions
    with TableInfo<$VisualRegionsTable, VisualRegion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisualRegionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetIdMeta = const VerificationMeta(
    'assetId',
  );
  @override
  late final GeneratedColumn<String> assetId = GeneratedColumn<String>(
    'asset_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES media_assets (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leftMeta = const VerificationMeta('left');
  @override
  late final GeneratedColumn<double> left = GeneratedColumn<double>(
    'left',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topMeta = const VerificationMeta('top');
  @override
  late final GeneratedColumn<double> top = GeneratedColumn<double>(
    'top',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<double> width = GeneratedColumn<double>(
    'width',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<double> height = GeneratedColumn<double>(
    'height',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _polygonMeta = const VerificationMeta(
    'polygon',
  );
  @override
  late final GeneratedColumn<String> polygon = GeneratedColumn<String>(
    'polygon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    assetId,
    name,
    left,
    top,
    width,
    height,
    polygon,
    position,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visual_regions';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisualRegion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('asset_id')) {
      context.handle(
        _assetIdMeta,
        assetId.isAcceptableOrUnknown(data['asset_id']!, _assetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_assetIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('left')) {
      context.handle(
        _leftMeta,
        left.isAcceptableOrUnknown(data['left']!, _leftMeta),
      );
    } else if (isInserting) {
      context.missing(_leftMeta);
    }
    if (data.containsKey('top')) {
      context.handle(
        _topMeta,
        top.isAcceptableOrUnknown(data['top']!, _topMeta),
      );
    } else if (isInserting) {
      context.missing(_topMeta);
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    } else if (isInserting) {
      context.missing(_widthMeta);
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('polygon')) {
      context.handle(
        _polygonMeta,
        polygon.isAcceptableOrUnknown(data['polygon']!, _polygonMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisualRegion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisualRegion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      assetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      left: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}left'],
      )!,
      top: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}top'],
      )!,
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}width'],
      )!,
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height'],
      )!,
      polygon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}polygon'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VisualRegionsTable createAlias(String alias) {
    return $VisualRegionsTable(attachedDatabase, alias);
  }
}

class VisualRegion extends DataClass implements Insertable<VisualRegion> {
  final String id;
  final String assetId;
  final String? name;
  final double left;
  final double top;
  final double width;
  final double height;
  final String? polygon;
  final int position;
  final int createdAt;
  const VisualRegion({
    required this.id,
    required this.assetId,
    this.name,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    this.polygon,
    required this.position,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['asset_id'] = Variable<String>(assetId);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['left'] = Variable<double>(left);
    map['top'] = Variable<double>(top);
    map['width'] = Variable<double>(width);
    map['height'] = Variable<double>(height);
    if (!nullToAbsent || polygon != null) {
      map['polygon'] = Variable<String>(polygon);
    }
    map['position'] = Variable<int>(position);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  VisualRegionsCompanion toCompanion(bool nullToAbsent) {
    return VisualRegionsCompanion(
      id: Value(id),
      assetId: Value(assetId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      left: Value(left),
      top: Value(top),
      width: Value(width),
      height: Value(height),
      polygon: polygon == null && nullToAbsent
          ? const Value.absent()
          : Value(polygon),
      position: Value(position),
      createdAt: Value(createdAt),
    );
  }

  factory VisualRegion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisualRegion(
      id: serializer.fromJson<String>(json['id']),
      assetId: serializer.fromJson<String>(json['assetId']),
      name: serializer.fromJson<String?>(json['name']),
      left: serializer.fromJson<double>(json['left']),
      top: serializer.fromJson<double>(json['top']),
      width: serializer.fromJson<double>(json['width']),
      height: serializer.fromJson<double>(json['height']),
      polygon: serializer.fromJson<String?>(json['polygon']),
      position: serializer.fromJson<int>(json['position']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'assetId': serializer.toJson<String>(assetId),
      'name': serializer.toJson<String?>(name),
      'left': serializer.toJson<double>(left),
      'top': serializer.toJson<double>(top),
      'width': serializer.toJson<double>(width),
      'height': serializer.toJson<double>(height),
      'polygon': serializer.toJson<String?>(polygon),
      'position': serializer.toJson<int>(position),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  VisualRegion copyWith({
    String? id,
    String? assetId,
    Value<String?> name = const Value.absent(),
    double? left,
    double? top,
    double? width,
    double? height,
    Value<String?> polygon = const Value.absent(),
    int? position,
    int? createdAt,
  }) => VisualRegion(
    id: id ?? this.id,
    assetId: assetId ?? this.assetId,
    name: name.present ? name.value : this.name,
    left: left ?? this.left,
    top: top ?? this.top,
    width: width ?? this.width,
    height: height ?? this.height,
    polygon: polygon.present ? polygon.value : this.polygon,
    position: position ?? this.position,
    createdAt: createdAt ?? this.createdAt,
  );
  VisualRegion copyWithCompanion(VisualRegionsCompanion data) {
    return VisualRegion(
      id: data.id.present ? data.id.value : this.id,
      assetId: data.assetId.present ? data.assetId.value : this.assetId,
      name: data.name.present ? data.name.value : this.name,
      left: data.left.present ? data.left.value : this.left,
      top: data.top.present ? data.top.value : this.top,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      polygon: data.polygon.present ? data.polygon.value : this.polygon,
      position: data.position.present ? data.position.value : this.position,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisualRegion(')
          ..write('id: $id, ')
          ..write('assetId: $assetId, ')
          ..write('name: $name, ')
          ..write('left: $left, ')
          ..write('top: $top, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('polygon: $polygon, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    assetId,
    name,
    left,
    top,
    width,
    height,
    polygon,
    position,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisualRegion &&
          other.id == this.id &&
          other.assetId == this.assetId &&
          other.name == this.name &&
          other.left == this.left &&
          other.top == this.top &&
          other.width == this.width &&
          other.height == this.height &&
          other.polygon == this.polygon &&
          other.position == this.position &&
          other.createdAt == this.createdAt);
}

class VisualRegionsCompanion extends UpdateCompanion<VisualRegion> {
  final Value<String> id;
  final Value<String> assetId;
  final Value<String?> name;
  final Value<double> left;
  final Value<double> top;
  final Value<double> width;
  final Value<double> height;
  final Value<String?> polygon;
  final Value<int> position;
  final Value<int> createdAt;
  final Value<int> rowid;
  const VisualRegionsCompanion({
    this.id = const Value.absent(),
    this.assetId = const Value.absent(),
    this.name = const Value.absent(),
    this.left = const Value.absent(),
    this.top = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.polygon = const Value.absent(),
    this.position = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VisualRegionsCompanion.insert({
    required String id,
    required String assetId,
    this.name = const Value.absent(),
    required double left,
    required double top,
    required double width,
    required double height,
    this.polygon = const Value.absent(),
    required int position,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       assetId = Value(assetId),
       left = Value(left),
       top = Value(top),
       width = Value(width),
       height = Value(height),
       position = Value(position),
       createdAt = Value(createdAt);
  static Insertable<VisualRegion> custom({
    Expression<String>? id,
    Expression<String>? assetId,
    Expression<String>? name,
    Expression<double>? left,
    Expression<double>? top,
    Expression<double>? width,
    Expression<double>? height,
    Expression<String>? polygon,
    Expression<int>? position,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (assetId != null) 'asset_id': assetId,
      if (name != null) 'name': name,
      if (left != null) 'left': left,
      if (top != null) 'top': top,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (polygon != null) 'polygon': polygon,
      if (position != null) 'position': position,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VisualRegionsCompanion copyWith({
    Value<String>? id,
    Value<String>? assetId,
    Value<String?>? name,
    Value<double>? left,
    Value<double>? top,
    Value<double>? width,
    Value<double>? height,
    Value<String?>? polygon,
    Value<int>? position,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return VisualRegionsCompanion(
      id: id ?? this.id,
      assetId: assetId ?? this.assetId,
      name: name ?? this.name,
      left: left ?? this.left,
      top: top ?? this.top,
      width: width ?? this.width,
      height: height ?? this.height,
      polygon: polygon ?? this.polygon,
      position: position ?? this.position,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (assetId.present) {
      map['asset_id'] = Variable<String>(assetId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (left.present) {
      map['left'] = Variable<double>(left.value);
    }
    if (top.present) {
      map['top'] = Variable<double>(top.value);
    }
    if (width.present) {
      map['width'] = Variable<double>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<double>(height.value);
    }
    if (polygon.present) {
      map['polygon'] = Variable<String>(polygon.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisualRegionsCompanion(')
          ..write('id: $id, ')
          ..write('assetId: $assetId, ')
          ..write('name: $name, ')
          ..write('left: $left, ')
          ..write('top: $top, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('polygon: $polygon, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SegmentVisualLinksTable extends SegmentVisualLinks
    with TableInfo<$SegmentVisualLinksTable, SegmentVisualLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SegmentVisualLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _segmentIdMeta = const VerificationMeta(
    'segmentId',
  );
  @override
  late final GeneratedColumn<String> segmentId = GeneratedColumn<String>(
    'segment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _regionIdMeta = const VerificationMeta(
    'regionId',
  );
  @override
  late final GeneratedColumn<String> regionId = GeneratedColumn<String>(
    'region_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES visual_regions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [segmentId, regionId, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'segment_visual_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<SegmentVisualLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('segment_id')) {
      context.handle(
        _segmentIdMeta,
        segmentId.isAcceptableOrUnknown(data['segment_id']!, _segmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_segmentIdMeta);
    }
    if (data.containsKey('region_id')) {
      context.handle(
        _regionIdMeta,
        regionId.isAcceptableOrUnknown(data['region_id']!, _regionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_regionIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {segmentId, regionId};
  @override
  SegmentVisualLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SegmentVisualLink(
      segmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}segment_id'],
      )!,
      regionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $SegmentVisualLinksTable createAlias(String alias) {
    return $SegmentVisualLinksTable(attachedDatabase, alias);
  }
}

class SegmentVisualLink extends DataClass
    implements Insertable<SegmentVisualLink> {
  final String segmentId;
  final String regionId;
  final int position;
  const SegmentVisualLink({
    required this.segmentId,
    required this.regionId,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['segment_id'] = Variable<String>(segmentId);
    map['region_id'] = Variable<String>(regionId);
    map['position'] = Variable<int>(position);
    return map;
  }

  SegmentVisualLinksCompanion toCompanion(bool nullToAbsent) {
    return SegmentVisualLinksCompanion(
      segmentId: Value(segmentId),
      regionId: Value(regionId),
      position: Value(position),
    );
  }

  factory SegmentVisualLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SegmentVisualLink(
      segmentId: serializer.fromJson<String>(json['segmentId']),
      regionId: serializer.fromJson<String>(json['regionId']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'segmentId': serializer.toJson<String>(segmentId),
      'regionId': serializer.toJson<String>(regionId),
      'position': serializer.toJson<int>(position),
    };
  }

  SegmentVisualLink copyWith({
    String? segmentId,
    String? regionId,
    int? position,
  }) => SegmentVisualLink(
    segmentId: segmentId ?? this.segmentId,
    regionId: regionId ?? this.regionId,
    position: position ?? this.position,
  );
  SegmentVisualLink copyWithCompanion(SegmentVisualLinksCompanion data) {
    return SegmentVisualLink(
      segmentId: data.segmentId.present ? data.segmentId.value : this.segmentId,
      regionId: data.regionId.present ? data.regionId.value : this.regionId,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SegmentVisualLink(')
          ..write('segmentId: $segmentId, ')
          ..write('regionId: $regionId, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(segmentId, regionId, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SegmentVisualLink &&
          other.segmentId == this.segmentId &&
          other.regionId == this.regionId &&
          other.position == this.position);
}

class SegmentVisualLinksCompanion extends UpdateCompanion<SegmentVisualLink> {
  final Value<String> segmentId;
  final Value<String> regionId;
  final Value<int> position;
  final Value<int> rowid;
  const SegmentVisualLinksCompanion({
    this.segmentId = const Value.absent(),
    this.regionId = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SegmentVisualLinksCompanion.insert({
    required String segmentId,
    required String regionId,
    required int position,
    this.rowid = const Value.absent(),
  }) : segmentId = Value(segmentId),
       regionId = Value(regionId),
       position = Value(position);
  static Insertable<SegmentVisualLink> custom({
    Expression<String>? segmentId,
    Expression<String>? regionId,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (segmentId != null) 'segment_id': segmentId,
      if (regionId != null) 'region_id': regionId,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SegmentVisualLinksCompanion copyWith({
    Value<String>? segmentId,
    Value<String>? regionId,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return SegmentVisualLinksCompanion(
      segmentId: segmentId ?? this.segmentId,
      regionId: regionId ?? this.regionId,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (segmentId.present) {
      map['segment_id'] = Variable<String>(segmentId.value);
    }
    if (regionId.present) {
      map['region_id'] = Variable<String>(regionId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SegmentVisualLinksCompanion(')
          ..write('segmentId: $segmentId, ')
          ..write('regionId: $regionId, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NarrativeCollectionsTable extends NarrativeCollections
    with TableInfo<$NarrativeCollectionsTable, NarrativeCollection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NarrativeCollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceLanguageMeta = const VerificationMeta(
    'sourceLanguage',
  );
  @override
  late final GeneratedColumn<String> sourceLanguage = GeneratedColumn<String>(
    'source_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    sourceLanguage,
    targetLanguage,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'narrative_collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<NarrativeCollection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('source_language')) {
      context.handle(
        _sourceLanguageMeta,
        sourceLanguage.isAcceptableOrUnknown(
          data['source_language']!,
          _sourceLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceLanguageMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NarrativeCollection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NarrativeCollection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sourceLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_language'],
      )!,
      targetLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_language'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NarrativeCollectionsTable createAlias(String alias) {
    return $NarrativeCollectionsTable(attachedDatabase, alias);
  }
}

class NarrativeCollection extends DataClass
    implements Insertable<NarrativeCollection> {
  final String id;
  final String name;
  final String sourceLanguage;
  final String targetLanguage;
  final int createdAt;
  final int updatedAt;
  const NarrativeCollection({
    required this.id,
    required this.name,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['source_language'] = Variable<String>(sourceLanguage);
    map['target_language'] = Variable<String>(targetLanguage);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  NarrativeCollectionsCompanion toCompanion(bool nullToAbsent) {
    return NarrativeCollectionsCompanion(
      id: Value(id),
      name: Value(name),
      sourceLanguage: Value(sourceLanguage),
      targetLanguage: Value(targetLanguage),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory NarrativeCollection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NarrativeCollection(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sourceLanguage: serializer.fromJson<String>(json['sourceLanguage']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sourceLanguage': serializer.toJson<String>(sourceLanguage),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  NarrativeCollection copyWith({
    String? id,
    String? name,
    String? sourceLanguage,
    String? targetLanguage,
    int? createdAt,
    int? updatedAt,
  }) => NarrativeCollection(
    id: id ?? this.id,
    name: name ?? this.name,
    sourceLanguage: sourceLanguage ?? this.sourceLanguage,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  NarrativeCollection copyWithCompanion(NarrativeCollectionsCompanion data) {
    return NarrativeCollection(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sourceLanguage: data.sourceLanguage.present
          ? data.sourceLanguage.value
          : this.sourceLanguage,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NarrativeCollection(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    sourceLanguage,
    targetLanguage,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NarrativeCollection &&
          other.id == this.id &&
          other.name == this.name &&
          other.sourceLanguage == this.sourceLanguage &&
          other.targetLanguage == this.targetLanguage &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class NarrativeCollectionsCompanion
    extends UpdateCompanion<NarrativeCollection> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> sourceLanguage;
  final Value<String> targetLanguage;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const NarrativeCollectionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sourceLanguage = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NarrativeCollectionsCompanion.insert({
    required String id,
    required String name,
    required String sourceLanguage,
    required String targetLanguage,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       sourceLanguage = Value(sourceLanguage),
       targetLanguage = Value(targetLanguage),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<NarrativeCollection> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? sourceLanguage,
    Expression<String>? targetLanguage,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sourceLanguage != null) 'source_language': sourceLanguage,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NarrativeCollectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? sourceLanguage,
    Value<String>? targetLanguage,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return NarrativeCollectionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sourceLanguage.present) {
      map['source_language'] = Variable<String>(sourceLanguage.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NarrativeCollectionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharactersTable extends Characters
    with TableInfo<$CharactersTable, Character> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharactersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<String> collectionId = GeneratedColumn<String>(
    'collection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES narrative_collections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    collectionId,
    name,
    description,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'characters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Character> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_collectionIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Character map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Character(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CharactersTable createAlias(String alias) {
    return $CharactersTable(attachedDatabase, alias);
  }
}

class Character extends DataClass implements Insertable<Character> {
  final String id;
  final String collectionId;
  final String name;
  final String? description;
  final int createdAt;
  final int updatedAt;
  const Character({
    required this.id,
    required this.collectionId,
    required this.name,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['collection_id'] = Variable<String>(collectionId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  CharactersCompanion toCompanion(bool nullToAbsent) {
    return CharactersCompanion(
      id: Value(id),
      collectionId: Value(collectionId),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Character.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Character(
      id: serializer.fromJson<String>(json['id']),
      collectionId: serializer.fromJson<String>(json['collectionId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'collectionId': serializer.toJson<String>(collectionId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Character copyWith({
    String? id,
    String? collectionId,
    String? name,
    Value<String?> description = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => Character(
    id: id ?? this.id,
    collectionId: collectionId ?? this.collectionId,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Character copyWithCompanion(CharactersCompanion data) {
    return Character(
      id: data.id.present ? data.id.value : this.id,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Character(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, collectionId, name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Character &&
          other.id == this.id &&
          other.collectionId == this.collectionId &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CharactersCompanion extends UpdateCompanion<Character> {
  final Value<String> id;
  final Value<String> collectionId;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const CharactersCompanion({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharactersCompanion.insert({
    required String id,
    required String collectionId,
    required String name,
    this.description = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       collectionId = Value(collectionId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Character> custom({
    Expression<String>? id,
    Expression<String>? collectionId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (collectionId != null) 'collection_id': collectionId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharactersCompanion copyWith({
    Value<String>? id,
    Value<String>? collectionId,
    Value<String>? name,
    Value<String?>? description,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return CharactersCompanion(
      id: id ?? this.id,
      collectionId: collectionId ?? this.collectionId,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<String>(collectionId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharactersCompanion(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SegmentCharactersTable extends SegmentCharacters
    with TableInfo<$SegmentCharactersTable, SegmentCharacter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SegmentCharactersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _segmentIdMeta = const VerificationMeta(
    'segmentId',
  );
  @override
  late final GeneratedColumn<String> segmentId = GeneratedColumn<String>(
    'segment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [segmentId, characterId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'segment_characters';
  @override
  VerificationContext validateIntegrity(
    Insertable<SegmentCharacter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('segment_id')) {
      context.handle(
        _segmentIdMeta,
        segmentId.isAcceptableOrUnknown(data['segment_id']!, _segmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_segmentIdMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {segmentId, characterId};
  @override
  SegmentCharacter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SegmentCharacter(
      segmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}segment_id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
    );
  }

  @override
  $SegmentCharactersTable createAlias(String alias) {
    return $SegmentCharactersTable(attachedDatabase, alias);
  }
}

class SegmentCharacter extends DataClass
    implements Insertable<SegmentCharacter> {
  final String segmentId;
  final String characterId;
  const SegmentCharacter({required this.segmentId, required this.characterId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['segment_id'] = Variable<String>(segmentId);
    map['character_id'] = Variable<String>(characterId);
    return map;
  }

  SegmentCharactersCompanion toCompanion(bool nullToAbsent) {
    return SegmentCharactersCompanion(
      segmentId: Value(segmentId),
      characterId: Value(characterId),
    );
  }

  factory SegmentCharacter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SegmentCharacter(
      segmentId: serializer.fromJson<String>(json['segmentId']),
      characterId: serializer.fromJson<String>(json['characterId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'segmentId': serializer.toJson<String>(segmentId),
      'characterId': serializer.toJson<String>(characterId),
    };
  }

  SegmentCharacter copyWith({String? segmentId, String? characterId}) =>
      SegmentCharacter(
        segmentId: segmentId ?? this.segmentId,
        characterId: characterId ?? this.characterId,
      );
  SegmentCharacter copyWithCompanion(SegmentCharactersCompanion data) {
    return SegmentCharacter(
      segmentId: data.segmentId.present ? data.segmentId.value : this.segmentId,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SegmentCharacter(')
          ..write('segmentId: $segmentId, ')
          ..write('characterId: $characterId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(segmentId, characterId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SegmentCharacter &&
          other.segmentId == this.segmentId &&
          other.characterId == this.characterId);
}

class SegmentCharactersCompanion extends UpdateCompanion<SegmentCharacter> {
  final Value<String> segmentId;
  final Value<String> characterId;
  final Value<int> rowid;
  const SegmentCharactersCompanion({
    this.segmentId = const Value.absent(),
    this.characterId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SegmentCharactersCompanion.insert({
    required String segmentId,
    required String characterId,
    this.rowid = const Value.absent(),
  }) : segmentId = Value(segmentId),
       characterId = Value(characterId);
  static Insertable<SegmentCharacter> custom({
    Expression<String>? segmentId,
    Expression<String>? characterId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (segmentId != null) 'segment_id': segmentId,
      if (characterId != null) 'character_id': characterId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SegmentCharactersCompanion copyWith({
    Value<String>? segmentId,
    Value<String>? characterId,
    Value<int>? rowid,
  }) {
    return SegmentCharactersCompanion(
      segmentId: segmentId ?? this.segmentId,
      characterId: characterId ?? this.characterId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (segmentId.present) {
      map['segment_id'] = Variable<String>(segmentId.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SegmentCharactersCompanion(')
          ..write('segmentId: $segmentId, ')
          ..write('characterId: $characterId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SegmentProposalsTable extends SegmentProposals
    with TableInfo<$SegmentProposalsTable, SegmentProposal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SegmentProposalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _segmentIdMeta = const VerificationMeta(
    'segmentId',
  );
  @override
  late final GeneratedColumn<String> segmentId = GeneratedColumn<String>(
    'segment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _proposalTextMeta = const VerificationMeta(
    'proposalText',
  );
  @override
  late final GeneratedColumn<String> proposalText = GeneratedColumn<String>(
    'proposal_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('proposed'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acceptedAtMeta = const VerificationMeta(
    'acceptedAt',
  );
  @override
  late final GeneratedColumn<int> acceptedAt = GeneratedColumn<int>(
    'accepted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    segmentId,
    proposalText,
    author,
    state,
    createdAt,
    acceptedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'segment_proposals';
  @override
  VerificationContext validateIntegrity(
    Insertable<SegmentProposal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('segment_id')) {
      context.handle(
        _segmentIdMeta,
        segmentId.isAcceptableOrUnknown(data['segment_id']!, _segmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_segmentIdMeta);
    }
    if (data.containsKey('proposal_text')) {
      context.handle(
        _proposalTextMeta,
        proposalText.isAcceptableOrUnknown(
          data['proposal_text']!,
          _proposalTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proposalTextMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('accepted_at')) {
      context.handle(
        _acceptedAtMeta,
        acceptedAt.isAcceptableOrUnknown(data['accepted_at']!, _acceptedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SegmentProposal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SegmentProposal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      segmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}segment_id'],
      )!,
      proposalText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proposal_text'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      acceptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accepted_at'],
      ),
    );
  }

  @override
  $SegmentProposalsTable createAlias(String alias) {
    return $SegmentProposalsTable(attachedDatabase, alias);
  }
}

class SegmentProposal extends DataClass implements Insertable<SegmentProposal> {
  final String id;
  final String segmentId;
  final String proposalText;
  final String? author;
  final String state;
  final int createdAt;
  final int? acceptedAt;
  const SegmentProposal({
    required this.id,
    required this.segmentId,
    required this.proposalText,
    this.author,
    required this.state,
    required this.createdAt,
    this.acceptedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['segment_id'] = Variable<String>(segmentId);
    map['proposal_text'] = Variable<String>(proposalText);
    if (!nullToAbsent || author != null) {
      map['author'] = Variable<String>(author);
    }
    map['state'] = Variable<String>(state);
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || acceptedAt != null) {
      map['accepted_at'] = Variable<int>(acceptedAt);
    }
    return map;
  }

  SegmentProposalsCompanion toCompanion(bool nullToAbsent) {
    return SegmentProposalsCompanion(
      id: Value(id),
      segmentId: Value(segmentId),
      proposalText: Value(proposalText),
      author: author == null && nullToAbsent
          ? const Value.absent()
          : Value(author),
      state: Value(state),
      createdAt: Value(createdAt),
      acceptedAt: acceptedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(acceptedAt),
    );
  }

  factory SegmentProposal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SegmentProposal(
      id: serializer.fromJson<String>(json['id']),
      segmentId: serializer.fromJson<String>(json['segmentId']),
      proposalText: serializer.fromJson<String>(json['proposalText']),
      author: serializer.fromJson<String?>(json['author']),
      state: serializer.fromJson<String>(json['state']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      acceptedAt: serializer.fromJson<int?>(json['acceptedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'segmentId': serializer.toJson<String>(segmentId),
      'proposalText': serializer.toJson<String>(proposalText),
      'author': serializer.toJson<String?>(author),
      'state': serializer.toJson<String>(state),
      'createdAt': serializer.toJson<int>(createdAt),
      'acceptedAt': serializer.toJson<int?>(acceptedAt),
    };
  }

  SegmentProposal copyWith({
    String? id,
    String? segmentId,
    String? proposalText,
    Value<String?> author = const Value.absent(),
    String? state,
    int? createdAt,
    Value<int?> acceptedAt = const Value.absent(),
  }) => SegmentProposal(
    id: id ?? this.id,
    segmentId: segmentId ?? this.segmentId,
    proposalText: proposalText ?? this.proposalText,
    author: author.present ? author.value : this.author,
    state: state ?? this.state,
    createdAt: createdAt ?? this.createdAt,
    acceptedAt: acceptedAt.present ? acceptedAt.value : this.acceptedAt,
  );
  SegmentProposal copyWithCompanion(SegmentProposalsCompanion data) {
    return SegmentProposal(
      id: data.id.present ? data.id.value : this.id,
      segmentId: data.segmentId.present ? data.segmentId.value : this.segmentId,
      proposalText: data.proposalText.present
          ? data.proposalText.value
          : this.proposalText,
      author: data.author.present ? data.author.value : this.author,
      state: data.state.present ? data.state.value : this.state,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      acceptedAt: data.acceptedAt.present
          ? data.acceptedAt.value
          : this.acceptedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SegmentProposal(')
          ..write('id: $id, ')
          ..write('segmentId: $segmentId, ')
          ..write('proposalText: $proposalText, ')
          ..write('author: $author, ')
          ..write('state: $state, ')
          ..write('createdAt: $createdAt, ')
          ..write('acceptedAt: $acceptedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    segmentId,
    proposalText,
    author,
    state,
    createdAt,
    acceptedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SegmentProposal &&
          other.id == this.id &&
          other.segmentId == this.segmentId &&
          other.proposalText == this.proposalText &&
          other.author == this.author &&
          other.state == this.state &&
          other.createdAt == this.createdAt &&
          other.acceptedAt == this.acceptedAt);
}

class SegmentProposalsCompanion extends UpdateCompanion<SegmentProposal> {
  final Value<String> id;
  final Value<String> segmentId;
  final Value<String> proposalText;
  final Value<String?> author;
  final Value<String> state;
  final Value<int> createdAt;
  final Value<int?> acceptedAt;
  final Value<int> rowid;
  const SegmentProposalsCompanion({
    this.id = const Value.absent(),
    this.segmentId = const Value.absent(),
    this.proposalText = const Value.absent(),
    this.author = const Value.absent(),
    this.state = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.acceptedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SegmentProposalsCompanion.insert({
    required String id,
    required String segmentId,
    required String proposalText,
    this.author = const Value.absent(),
    this.state = const Value.absent(),
    required int createdAt,
    this.acceptedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       segmentId = Value(segmentId),
       proposalText = Value(proposalText),
       createdAt = Value(createdAt);
  static Insertable<SegmentProposal> custom({
    Expression<String>? id,
    Expression<String>? segmentId,
    Expression<String>? proposalText,
    Expression<String>? author,
    Expression<String>? state,
    Expression<int>? createdAt,
    Expression<int>? acceptedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (segmentId != null) 'segment_id': segmentId,
      if (proposalText != null) 'proposal_text': proposalText,
      if (author != null) 'author': author,
      if (state != null) 'state': state,
      if (createdAt != null) 'created_at': createdAt,
      if (acceptedAt != null) 'accepted_at': acceptedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SegmentProposalsCompanion copyWith({
    Value<String>? id,
    Value<String>? segmentId,
    Value<String>? proposalText,
    Value<String?>? author,
    Value<String>? state,
    Value<int>? createdAt,
    Value<int?>? acceptedAt,
    Value<int>? rowid,
  }) {
    return SegmentProposalsCompanion(
      id: id ?? this.id,
      segmentId: segmentId ?? this.segmentId,
      proposalText: proposalText ?? this.proposalText,
      author: author ?? this.author,
      state: state ?? this.state,
      createdAt: createdAt ?? this.createdAt,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (segmentId.present) {
      map['segment_id'] = Variable<String>(segmentId.value);
    }
    if (proposalText.present) {
      map['proposal_text'] = Variable<String>(proposalText.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (acceptedAt.present) {
      map['accepted_at'] = Variable<int>(acceptedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SegmentProposalsCompanion(')
          ..write('id: $id, ')
          ..write('segmentId: $segmentId, ')
          ..write('proposalText: $proposalText, ')
          ..write('author: $author, ')
          ..write('state: $state, ')
          ..write('createdAt: $createdAt, ')
          ..write('acceptedAt: $acceptedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectNarrativeCollectionsTable extends ProjectNarrativeCollections
    with
        TableInfo<
          $ProjectNarrativeCollectionsTable,
          ProjectNarrativeCollection
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectNarrativeCollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<String> collectionId = GeneratedColumn<String>(
    'collection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES narrative_collections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [projectId, collectionId, priority];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_narrative_collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectNarrativeCollection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_collectionIdMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {projectId, collectionId};
  @override
  ProjectNarrativeCollection map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectNarrativeCollection(
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_id'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
    );
  }

  @override
  $ProjectNarrativeCollectionsTable createAlias(String alias) {
    return $ProjectNarrativeCollectionsTable(attachedDatabase, alias);
  }
}

class ProjectNarrativeCollection extends DataClass
    implements Insertable<ProjectNarrativeCollection> {
  final String projectId;
  final String collectionId;
  final int priority;
  const ProjectNarrativeCollection({
    required this.projectId,
    required this.collectionId,
    required this.priority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['project_id'] = Variable<String>(projectId);
    map['collection_id'] = Variable<String>(collectionId);
    map['priority'] = Variable<int>(priority);
    return map;
  }

  ProjectNarrativeCollectionsCompanion toCompanion(bool nullToAbsent) {
    return ProjectNarrativeCollectionsCompanion(
      projectId: Value(projectId),
      collectionId: Value(collectionId),
      priority: Value(priority),
    );
  }

  factory ProjectNarrativeCollection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectNarrativeCollection(
      projectId: serializer.fromJson<String>(json['projectId']),
      collectionId: serializer.fromJson<String>(json['collectionId']),
      priority: serializer.fromJson<int>(json['priority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'projectId': serializer.toJson<String>(projectId),
      'collectionId': serializer.toJson<String>(collectionId),
      'priority': serializer.toJson<int>(priority),
    };
  }

  ProjectNarrativeCollection copyWith({
    String? projectId,
    String? collectionId,
    int? priority,
  }) => ProjectNarrativeCollection(
    projectId: projectId ?? this.projectId,
    collectionId: collectionId ?? this.collectionId,
    priority: priority ?? this.priority,
  );
  ProjectNarrativeCollection copyWithCompanion(
    ProjectNarrativeCollectionsCompanion data,
  ) {
    return ProjectNarrativeCollection(
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      priority: data.priority.present ? data.priority.value : this.priority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectNarrativeCollection(')
          ..write('projectId: $projectId, ')
          ..write('collectionId: $collectionId, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(projectId, collectionId, priority);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectNarrativeCollection &&
          other.projectId == this.projectId &&
          other.collectionId == this.collectionId &&
          other.priority == this.priority);
}

class ProjectNarrativeCollectionsCompanion
    extends UpdateCompanion<ProjectNarrativeCollection> {
  final Value<String> projectId;
  final Value<String> collectionId;
  final Value<int> priority;
  final Value<int> rowid;
  const ProjectNarrativeCollectionsCompanion({
    this.projectId = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.priority = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectNarrativeCollectionsCompanion.insert({
    required String projectId,
    required String collectionId,
    required int priority,
    this.rowid = const Value.absent(),
  }) : projectId = Value(projectId),
       collectionId = Value(collectionId),
       priority = Value(priority);
  static Insertable<ProjectNarrativeCollection> custom({
    Expression<String>? projectId,
    Expression<String>? collectionId,
    Expression<int>? priority,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (projectId != null) 'project_id': projectId,
      if (collectionId != null) 'collection_id': collectionId,
      if (priority != null) 'priority': priority,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectNarrativeCollectionsCompanion copyWith({
    Value<String>? projectId,
    Value<String>? collectionId,
    Value<int>? priority,
    Value<int>? rowid,
  }) {
    return ProjectNarrativeCollectionsCompanion(
      projectId: projectId ?? this.projectId,
      collectionId: collectionId ?? this.collectionId,
      priority: priority ?? this.priority,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<String>(collectionId.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectNarrativeCollectionsCompanion(')
          ..write('projectId: $projectId, ')
          ..write('collectionId: $collectionId, ')
          ..write('priority: $priority, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharacterAliasesTable extends CharacterAliases
    with TableInfo<$CharacterAliasesTable, CharacterAliase> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterAliasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _aliasMeta = const VerificationMeta('alias');
  @override
  late final GeneratedColumn<String> alias = GeneratedColumn<String>(
    'alias',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, characterId, alias, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_aliases';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterAliase> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('alias')) {
      context.handle(
        _aliasMeta,
        alias.isAcceptableOrUnknown(data['alias']!, _aliasMeta),
      );
    } else if (isInserting) {
      context.missing(_aliasMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterAliase map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterAliase(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
      alias: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alias'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CharacterAliasesTable createAlias(String alias) {
    return $CharacterAliasesTable(attachedDatabase, alias);
  }
}

class CharacterAliase extends DataClass implements Insertable<CharacterAliase> {
  final String id;
  final String characterId;
  final String alias;
  final int createdAt;
  const CharacterAliase({
    required this.id,
    required this.characterId,
    required this.alias,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['character_id'] = Variable<String>(characterId);
    map['alias'] = Variable<String>(alias);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  CharacterAliasesCompanion toCompanion(bool nullToAbsent) {
    return CharacterAliasesCompanion(
      id: Value(id),
      characterId: Value(characterId),
      alias: Value(alias),
      createdAt: Value(createdAt),
    );
  }

  factory CharacterAliase.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterAliase(
      id: serializer.fromJson<String>(json['id']),
      characterId: serializer.fromJson<String>(json['characterId']),
      alias: serializer.fromJson<String>(json['alias']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'characterId': serializer.toJson<String>(characterId),
      'alias': serializer.toJson<String>(alias),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  CharacterAliase copyWith({
    String? id,
    String? characterId,
    String? alias,
    int? createdAt,
  }) => CharacterAliase(
    id: id ?? this.id,
    characterId: characterId ?? this.characterId,
    alias: alias ?? this.alias,
    createdAt: createdAt ?? this.createdAt,
  );
  CharacterAliase copyWithCompanion(CharacterAliasesCompanion data) {
    return CharacterAliase(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      alias: data.alias.present ? data.alias.value : this.alias,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterAliase(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('alias: $alias, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, characterId, alias, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterAliase &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.alias == this.alias &&
          other.createdAt == this.createdAt);
}

class CharacterAliasesCompanion extends UpdateCompanion<CharacterAliase> {
  final Value<String> id;
  final Value<String> characterId;
  final Value<String> alias;
  final Value<int> createdAt;
  final Value<int> rowid;
  const CharacterAliasesCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.alias = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharacterAliasesCompanion.insert({
    required String id,
    required String characterId,
    required String alias,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       characterId = Value(characterId),
       alias = Value(alias),
       createdAt = Value(createdAt);
  static Insertable<CharacterAliase> custom({
    Expression<String>? id,
    Expression<String>? characterId,
    Expression<String>? alias,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (alias != null) 'alias': alias,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharacterAliasesCompanion copyWith({
    Value<String>? id,
    Value<String>? characterId,
    Value<String>? alias,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return CharacterAliasesCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      alias: alias ?? this.alias,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (alias.present) {
      map['alias'] = Variable<String>(alias.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterAliasesCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('alias: $alias, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharacterRelationsTable extends CharacterRelations
    with TableInfo<$CharacterRelationsTable, CharacterRelation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterRelationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<String> collectionId = GeneratedColumn<String>(
    'collection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES narrative_collections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fromCharacterIdMeta = const VerificationMeta(
    'fromCharacterId',
  );
  @override
  late final GeneratedColumn<String> fromCharacterId = GeneratedColumn<String>(
    'from_character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _toCharacterIdMeta = const VerificationMeta(
    'toCharacterId',
  );
  @override
  late final GeneratedColumn<String> toCharacterId = GeneratedColumn<String>(
    'to_character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _relationTypeMeta = const VerificationMeta(
    'relationType',
  );
  @override
  late final GeneratedColumn<String> relationType = GeneratedColumn<String>(
    'relation_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    collectionId,
    fromCharacterId,
    toCharacterId,
    relationType,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_relations';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterRelation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_collectionIdMeta);
    }
    if (data.containsKey('from_character_id')) {
      context.handle(
        _fromCharacterIdMeta,
        fromCharacterId.isAcceptableOrUnknown(
          data['from_character_id']!,
          _fromCharacterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fromCharacterIdMeta);
    }
    if (data.containsKey('to_character_id')) {
      context.handle(
        _toCharacterIdMeta,
        toCharacterId.isAcceptableOrUnknown(
          data['to_character_id']!,
          _toCharacterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_toCharacterIdMeta);
    }
    if (data.containsKey('relation_type')) {
      context.handle(
        _relationTypeMeta,
        relationType.isAcceptableOrUnknown(
          data['relation_type']!,
          _relationTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relationTypeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterRelation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterRelation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_id'],
      )!,
      fromCharacterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_character_id'],
      )!,
      toCharacterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_character_id'],
      )!,
      relationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relation_type'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CharacterRelationsTable createAlias(String alias) {
    return $CharacterRelationsTable(attachedDatabase, alias);
  }
}

class CharacterRelation extends DataClass
    implements Insertable<CharacterRelation> {
  final String id;
  final String collectionId;
  final String fromCharacterId;
  final String toCharacterId;
  final String relationType;
  final String? note;
  final int createdAt;
  const CharacterRelation({
    required this.id,
    required this.collectionId,
    required this.fromCharacterId,
    required this.toCharacterId,
    required this.relationType,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['collection_id'] = Variable<String>(collectionId);
    map['from_character_id'] = Variable<String>(fromCharacterId);
    map['to_character_id'] = Variable<String>(toCharacterId);
    map['relation_type'] = Variable<String>(relationType);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  CharacterRelationsCompanion toCompanion(bool nullToAbsent) {
    return CharacterRelationsCompanion(
      id: Value(id),
      collectionId: Value(collectionId),
      fromCharacterId: Value(fromCharacterId),
      toCharacterId: Value(toCharacterId),
      relationType: Value(relationType),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory CharacterRelation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterRelation(
      id: serializer.fromJson<String>(json['id']),
      collectionId: serializer.fromJson<String>(json['collectionId']),
      fromCharacterId: serializer.fromJson<String>(json['fromCharacterId']),
      toCharacterId: serializer.fromJson<String>(json['toCharacterId']),
      relationType: serializer.fromJson<String>(json['relationType']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'collectionId': serializer.toJson<String>(collectionId),
      'fromCharacterId': serializer.toJson<String>(fromCharacterId),
      'toCharacterId': serializer.toJson<String>(toCharacterId),
      'relationType': serializer.toJson<String>(relationType),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  CharacterRelation copyWith({
    String? id,
    String? collectionId,
    String? fromCharacterId,
    String? toCharacterId,
    String? relationType,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => CharacterRelation(
    id: id ?? this.id,
    collectionId: collectionId ?? this.collectionId,
    fromCharacterId: fromCharacterId ?? this.fromCharacterId,
    toCharacterId: toCharacterId ?? this.toCharacterId,
    relationType: relationType ?? this.relationType,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  CharacterRelation copyWithCompanion(CharacterRelationsCompanion data) {
    return CharacterRelation(
      id: data.id.present ? data.id.value : this.id,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      fromCharacterId: data.fromCharacterId.present
          ? data.fromCharacterId.value
          : this.fromCharacterId,
      toCharacterId: data.toCharacterId.present
          ? data.toCharacterId.value
          : this.toCharacterId,
      relationType: data.relationType.present
          ? data.relationType.value
          : this.relationType,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterRelation(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('fromCharacterId: $fromCharacterId, ')
          ..write('toCharacterId: $toCharacterId, ')
          ..write('relationType: $relationType, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    collectionId,
    fromCharacterId,
    toCharacterId,
    relationType,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterRelation &&
          other.id == this.id &&
          other.collectionId == this.collectionId &&
          other.fromCharacterId == this.fromCharacterId &&
          other.toCharacterId == this.toCharacterId &&
          other.relationType == this.relationType &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class CharacterRelationsCompanion extends UpdateCompanion<CharacterRelation> {
  final Value<String> id;
  final Value<String> collectionId;
  final Value<String> fromCharacterId;
  final Value<String> toCharacterId;
  final Value<String> relationType;
  final Value<String?> note;
  final Value<int> createdAt;
  final Value<int> rowid;
  const CharacterRelationsCompanion({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.fromCharacterId = const Value.absent(),
    this.toCharacterId = const Value.absent(),
    this.relationType = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharacterRelationsCompanion.insert({
    required String id,
    required String collectionId,
    required String fromCharacterId,
    required String toCharacterId,
    required String relationType,
    this.note = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       collectionId = Value(collectionId),
       fromCharacterId = Value(fromCharacterId),
       toCharacterId = Value(toCharacterId),
       relationType = Value(relationType),
       createdAt = Value(createdAt);
  static Insertable<CharacterRelation> custom({
    Expression<String>? id,
    Expression<String>? collectionId,
    Expression<String>? fromCharacterId,
    Expression<String>? toCharacterId,
    Expression<String>? relationType,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (collectionId != null) 'collection_id': collectionId,
      if (fromCharacterId != null) 'from_character_id': fromCharacterId,
      if (toCharacterId != null) 'to_character_id': toCharacterId,
      if (relationType != null) 'relation_type': relationType,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharacterRelationsCompanion copyWith({
    Value<String>? id,
    Value<String>? collectionId,
    Value<String>? fromCharacterId,
    Value<String>? toCharacterId,
    Value<String>? relationType,
    Value<String?>? note,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return CharacterRelationsCompanion(
      id: id ?? this.id,
      collectionId: collectionId ?? this.collectionId,
      fromCharacterId: fromCharacterId ?? this.fromCharacterId,
      toCharacterId: toCharacterId ?? this.toCharacterId,
      relationType: relationType ?? this.relationType,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<String>(collectionId.value);
    }
    if (fromCharacterId.present) {
      map['from_character_id'] = Variable<String>(fromCharacterId.value);
    }
    if (toCharacterId.present) {
      map['to_character_id'] = Variable<String>(toCharacterId.value);
    }
    if (relationType.present) {
      map['relation_type'] = Variable<String>(relationType.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterRelationsCompanion(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('fromCharacterId: $fromCharacterId, ')
          ..write('toCharacterId: $toCharacterId, ')
          ..write('relationType: $relationType, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectNotesTable extends ProjectNotes
    with TableInfo<$ProjectNotesTable, ProjectNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    targetType,
    targetId,
    body,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProjectNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProjectNotesTable createAlias(String alias) {
    return $ProjectNotesTable(attachedDatabase, alias);
  }
}

class ProjectNote extends DataClass implements Insertable<ProjectNote> {
  final String id;
  final String projectId;
  final String targetType;
  final String targetId;
  final String body;
  final int createdAt;
  final int updatedAt;
  const ProjectNote({
    required this.id,
    required this.projectId,
    required this.targetType,
    required this.targetId,
    required this.body,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<String>(targetId);
    map['body'] = Variable<String>(body);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ProjectNotesCompanion toCompanion(bool nullToAbsent) {
    return ProjectNotesCompanion(
      id: Value(id),
      projectId: Value(projectId),
      targetType: Value(targetType),
      targetId: Value(targetId),
      body: Value(body),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProjectNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectNote(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String>(json['targetId']),
      body: serializer.fromJson<String>(json['body']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String>(targetId),
      'body': serializer.toJson<String>(body),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ProjectNote copyWith({
    String? id,
    String? projectId,
    String? targetType,
    String? targetId,
    String? body,
    int? createdAt,
    int? updatedAt,
  }) => ProjectNote(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    body: body ?? this.body,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProjectNote copyWithCompanion(ProjectNotesCompanion data) {
    return ProjectNote(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      body: data.body.present ? data.body.value : this.body,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectNote(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    targetType,
    targetId,
    body,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectNote &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.body == this.body &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProjectNotesCompanion extends UpdateCompanion<ProjectNote> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> targetType;
  final Value<String> targetId;
  final Value<String> body;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ProjectNotesCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.body = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectNotesCompanion.insert({
    required String id,
    required String projectId,
    required String targetType,
    required String targetId,
    required String body,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       targetType = Value(targetType),
       targetId = Value(targetId),
       body = Value(body),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProjectNote> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<String>? body,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectNotesCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? targetType,
    Value<String>? targetId,
    Value<String>? body,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProjectNotesCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectNotesCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectModulesTable extends ProjectModules
    with TableInfo<$ProjectModulesTable, ProjectModule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectModulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _moduleKeyMeta = const VerificationMeta(
    'moduleKey',
  );
  @override
  late final GeneratedColumn<String> moduleKey = GeneratedColumn<String>(
    'module_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [projectId, moduleKey, enabled];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_modules';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectModule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('module_key')) {
      context.handle(
        _moduleKeyMeta,
        moduleKey.isAcceptableOrUnknown(data['module_key']!, _moduleKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleKeyMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {projectId, moduleKey};
  @override
  ProjectModule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectModule(
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      moduleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_key'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $ProjectModulesTable createAlias(String alias) {
    return $ProjectModulesTable(attachedDatabase, alias);
  }
}

class ProjectModule extends DataClass implements Insertable<ProjectModule> {
  final String projectId;
  final String moduleKey;
  final bool enabled;
  const ProjectModule({
    required this.projectId,
    required this.moduleKey,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['project_id'] = Variable<String>(projectId);
    map['module_key'] = Variable<String>(moduleKey);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  ProjectModulesCompanion toCompanion(bool nullToAbsent) {
    return ProjectModulesCompanion(
      projectId: Value(projectId),
      moduleKey: Value(moduleKey),
      enabled: Value(enabled),
    );
  }

  factory ProjectModule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectModule(
      projectId: serializer.fromJson<String>(json['projectId']),
      moduleKey: serializer.fromJson<String>(json['moduleKey']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'projectId': serializer.toJson<String>(projectId),
      'moduleKey': serializer.toJson<String>(moduleKey),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  ProjectModule copyWith({
    String? projectId,
    String? moduleKey,
    bool? enabled,
  }) => ProjectModule(
    projectId: projectId ?? this.projectId,
    moduleKey: moduleKey ?? this.moduleKey,
    enabled: enabled ?? this.enabled,
  );
  ProjectModule copyWithCompanion(ProjectModulesCompanion data) {
    return ProjectModule(
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      moduleKey: data.moduleKey.present ? data.moduleKey.value : this.moduleKey,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectModule(')
          ..write('projectId: $projectId, ')
          ..write('moduleKey: $moduleKey, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(projectId, moduleKey, enabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectModule &&
          other.projectId == this.projectId &&
          other.moduleKey == this.moduleKey &&
          other.enabled == this.enabled);
}

class ProjectModulesCompanion extends UpdateCompanion<ProjectModule> {
  final Value<String> projectId;
  final Value<String> moduleKey;
  final Value<bool> enabled;
  final Value<int> rowid;
  const ProjectModulesCompanion({
    this.projectId = const Value.absent(),
    this.moduleKey = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectModulesCompanion.insert({
    required String projectId,
    required String moduleKey,
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : projectId = Value(projectId),
       moduleKey = Value(moduleKey);
  static Insertable<ProjectModule> custom({
    Expression<String>? projectId,
    Expression<String>? moduleKey,
    Expression<bool>? enabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (projectId != null) 'project_id': projectId,
      if (moduleKey != null) 'module_key': moduleKey,
      if (enabled != null) 'enabled': enabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectModulesCompanion copyWith({
    Value<String>? projectId,
    Value<String>? moduleKey,
    Value<bool>? enabled,
    Value<int>? rowid,
  }) {
    return ProjectModulesCompanion(
      projectId: projectId ?? this.projectId,
      moduleKey: moduleKey ?? this.moduleKey,
      enabled: enabled ?? this.enabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (moduleKey.present) {
      map['module_key'] = Variable<String>(moduleKey.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectModulesCompanion(')
          ..write('projectId: $projectId, ')
          ..write('moduleKey: $moduleKey, ')
          ..write('enabled: $enabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TranslationVersionsTable extends TranslationVersions
    with TableInfo<$TranslationVersionsTable, TranslationVersion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TranslationVersionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _segmentIdMeta = const VerificationMeta(
    'segmentId',
  );
  @override
  late final GeneratedColumn<String> segmentId = GeneratedColumn<String>(
    'segment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _versionNumberMeta = const VerificationMeta(
    'versionNumber',
  );
  @override
  late final GeneratedColumn<int> versionNumber = GeneratedColumn<int>(
    'version_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTextMeta = const VerificationMeta(
    'targetText',
  );
  @override
  late final GeneratedColumn<String> targetText = GeneratedColumn<String>(
    'target_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confirmedAtMeta = const VerificationMeta(
    'confirmedAt',
  );
  @override
  late final GeneratedColumn<int> confirmedAt = GeneratedColumn<int>(
    'confirmed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    segmentId,
    versionNumber,
    targetText,
    confirmedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'translation_versions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TranslationVersion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('segment_id')) {
      context.handle(
        _segmentIdMeta,
        segmentId.isAcceptableOrUnknown(data['segment_id']!, _segmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_segmentIdMeta);
    }
    if (data.containsKey('version_number')) {
      context.handle(
        _versionNumberMeta,
        versionNumber.isAcceptableOrUnknown(
          data['version_number']!,
          _versionNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_versionNumberMeta);
    }
    if (data.containsKey('target_text')) {
      context.handle(
        _targetTextMeta,
        targetText.isAcceptableOrUnknown(data['target_text']!, _targetTextMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTextMeta);
    }
    if (data.containsKey('confirmed_at')) {
      context.handle(
        _confirmedAtMeta,
        confirmedAt.isAcceptableOrUnknown(
          data['confirmed_at']!,
          _confirmedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_confirmedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {segmentId, versionNumber},
  ];
  @override
  TranslationVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TranslationVersion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      segmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}segment_id'],
      )!,
      versionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version_number'],
      )!,
      targetText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_text'],
      )!,
      confirmedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}confirmed_at'],
      )!,
    );
  }

  @override
  $TranslationVersionsTable createAlias(String alias) {
    return $TranslationVersionsTable(attachedDatabase, alias);
  }
}

class TranslationVersion extends DataClass
    implements Insertable<TranslationVersion> {
  final String id;
  final String segmentId;
  final int versionNumber;
  final String targetText;
  final int confirmedAt;
  const TranslationVersion({
    required this.id,
    required this.segmentId,
    required this.versionNumber,
    required this.targetText,
    required this.confirmedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['segment_id'] = Variable<String>(segmentId);
    map['version_number'] = Variable<int>(versionNumber);
    map['target_text'] = Variable<String>(targetText);
    map['confirmed_at'] = Variable<int>(confirmedAt);
    return map;
  }

  TranslationVersionsCompanion toCompanion(bool nullToAbsent) {
    return TranslationVersionsCompanion(
      id: Value(id),
      segmentId: Value(segmentId),
      versionNumber: Value(versionNumber),
      targetText: Value(targetText),
      confirmedAt: Value(confirmedAt),
    );
  }

  factory TranslationVersion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TranslationVersion(
      id: serializer.fromJson<String>(json['id']),
      segmentId: serializer.fromJson<String>(json['segmentId']),
      versionNumber: serializer.fromJson<int>(json['versionNumber']),
      targetText: serializer.fromJson<String>(json['targetText']),
      confirmedAt: serializer.fromJson<int>(json['confirmedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'segmentId': serializer.toJson<String>(segmentId),
      'versionNumber': serializer.toJson<int>(versionNumber),
      'targetText': serializer.toJson<String>(targetText),
      'confirmedAt': serializer.toJson<int>(confirmedAt),
    };
  }

  TranslationVersion copyWith({
    String? id,
    String? segmentId,
    int? versionNumber,
    String? targetText,
    int? confirmedAt,
  }) => TranslationVersion(
    id: id ?? this.id,
    segmentId: segmentId ?? this.segmentId,
    versionNumber: versionNumber ?? this.versionNumber,
    targetText: targetText ?? this.targetText,
    confirmedAt: confirmedAt ?? this.confirmedAt,
  );
  TranslationVersion copyWithCompanion(TranslationVersionsCompanion data) {
    return TranslationVersion(
      id: data.id.present ? data.id.value : this.id,
      segmentId: data.segmentId.present ? data.segmentId.value : this.segmentId,
      versionNumber: data.versionNumber.present
          ? data.versionNumber.value
          : this.versionNumber,
      targetText: data.targetText.present
          ? data.targetText.value
          : this.targetText,
      confirmedAt: data.confirmedAt.present
          ? data.confirmedAt.value
          : this.confirmedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TranslationVersion(')
          ..write('id: $id, ')
          ..write('segmentId: $segmentId, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('targetText: $targetText, ')
          ..write('confirmedAt: $confirmedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, segmentId, versionNumber, targetText, confirmedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TranslationVersion &&
          other.id == this.id &&
          other.segmentId == this.segmentId &&
          other.versionNumber == this.versionNumber &&
          other.targetText == this.targetText &&
          other.confirmedAt == this.confirmedAt);
}

class TranslationVersionsCompanion extends UpdateCompanion<TranslationVersion> {
  final Value<String> id;
  final Value<String> segmentId;
  final Value<int> versionNumber;
  final Value<String> targetText;
  final Value<int> confirmedAt;
  final Value<int> rowid;
  const TranslationVersionsCompanion({
    this.id = const Value.absent(),
    this.segmentId = const Value.absent(),
    this.versionNumber = const Value.absent(),
    this.targetText = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TranslationVersionsCompanion.insert({
    required String id,
    required String segmentId,
    required int versionNumber,
    required String targetText,
    required int confirmedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       segmentId = Value(segmentId),
       versionNumber = Value(versionNumber),
       targetText = Value(targetText),
       confirmedAt = Value(confirmedAt);
  static Insertable<TranslationVersion> custom({
    Expression<String>? id,
    Expression<String>? segmentId,
    Expression<int>? versionNumber,
    Expression<String>? targetText,
    Expression<int>? confirmedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (segmentId != null) 'segment_id': segmentId,
      if (versionNumber != null) 'version_number': versionNumber,
      if (targetText != null) 'target_text': targetText,
      if (confirmedAt != null) 'confirmed_at': confirmedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TranslationVersionsCompanion copyWith({
    Value<String>? id,
    Value<String>? segmentId,
    Value<int>? versionNumber,
    Value<String>? targetText,
    Value<int>? confirmedAt,
    Value<int>? rowid,
  }) {
    return TranslationVersionsCompanion(
      id: id ?? this.id,
      segmentId: segmentId ?? this.segmentId,
      versionNumber: versionNumber ?? this.versionNumber,
      targetText: targetText ?? this.targetText,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (segmentId.present) {
      map['segment_id'] = Variable<String>(segmentId.value);
    }
    if (versionNumber.present) {
      map['version_number'] = Variable<int>(versionNumber.value);
    }
    if (targetText.present) {
      map['target_text'] = Variable<String>(targetText.value);
    }
    if (confirmedAt.present) {
      map['confirmed_at'] = Variable<int>(confirmedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TranslationVersionsCompanion(')
          ..write('id: $id, ')
          ..write('segmentId: $segmentId, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('targetText: $targetText, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewsTable extends Reviews with TableInfo<$ReviewsTable, Review> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionIdMeta = const VerificationMeta(
    'versionId',
  );
  @override
  late final GeneratedColumn<String> versionId = GeneratedColumn<String>(
    'version_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES translation_versions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _reviewerMeta = const VerificationMeta(
    'reviewer',
  );
  @override
  late final GeneratedColumn<String> reviewer = GeneratedColumn<String>(
    'reviewer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<int> reviewedAt = GeneratedColumn<int>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    versionId,
    reviewer,
    note,
    reviewedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<Review> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('version_id')) {
      context.handle(
        _versionIdMeta,
        versionId.isAcceptableOrUnknown(data['version_id']!, _versionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_versionIdMeta);
    }
    if (data.containsKey('reviewer')) {
      context.handle(
        _reviewerMeta,
        reviewer.isAcceptableOrUnknown(data['reviewer']!, _reviewerMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Review map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Review(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      versionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version_id'],
      )!,
      reviewer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reviewer'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reviewed_at'],
      )!,
    );
  }

  @override
  $ReviewsTable createAlias(String alias) {
    return $ReviewsTable(attachedDatabase, alias);
  }
}

class Review extends DataClass implements Insertable<Review> {
  final String id;
  final String versionId;
  final String? reviewer;
  final String? note;
  final int reviewedAt;
  const Review({
    required this.id,
    required this.versionId,
    this.reviewer,
    this.note,
    required this.reviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['version_id'] = Variable<String>(versionId);
    if (!nullToAbsent || reviewer != null) {
      map['reviewer'] = Variable<String>(reviewer);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['reviewed_at'] = Variable<int>(reviewedAt);
    return map;
  }

  ReviewsCompanion toCompanion(bool nullToAbsent) {
    return ReviewsCompanion(
      id: Value(id),
      versionId: Value(versionId),
      reviewer: reviewer == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewer),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      reviewedAt: Value(reviewedAt),
    );
  }

  factory Review.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Review(
      id: serializer.fromJson<String>(json['id']),
      versionId: serializer.fromJson<String>(json['versionId']),
      reviewer: serializer.fromJson<String?>(json['reviewer']),
      note: serializer.fromJson<String?>(json['note']),
      reviewedAt: serializer.fromJson<int>(json['reviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'versionId': serializer.toJson<String>(versionId),
      'reviewer': serializer.toJson<String?>(reviewer),
      'note': serializer.toJson<String?>(note),
      'reviewedAt': serializer.toJson<int>(reviewedAt),
    };
  }

  Review copyWith({
    String? id,
    String? versionId,
    Value<String?> reviewer = const Value.absent(),
    Value<String?> note = const Value.absent(),
    int? reviewedAt,
  }) => Review(
    id: id ?? this.id,
    versionId: versionId ?? this.versionId,
    reviewer: reviewer.present ? reviewer.value : this.reviewer,
    note: note.present ? note.value : this.note,
    reviewedAt: reviewedAt ?? this.reviewedAt,
  );
  Review copyWithCompanion(ReviewsCompanion data) {
    return Review(
      id: data.id.present ? data.id.value : this.id,
      versionId: data.versionId.present ? data.versionId.value : this.versionId,
      reviewer: data.reviewer.present ? data.reviewer.value : this.reviewer,
      note: data.note.present ? data.note.value : this.note,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Review(')
          ..write('id: $id, ')
          ..write('versionId: $versionId, ')
          ..write('reviewer: $reviewer, ')
          ..write('note: $note, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, versionId, reviewer, note, reviewedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Review &&
          other.id == this.id &&
          other.versionId == this.versionId &&
          other.reviewer == this.reviewer &&
          other.note == this.note &&
          other.reviewedAt == this.reviewedAt);
}

class ReviewsCompanion extends UpdateCompanion<Review> {
  final Value<String> id;
  final Value<String> versionId;
  final Value<String?> reviewer;
  final Value<String?> note;
  final Value<int> reviewedAt;
  final Value<int> rowid;
  const ReviewsCompanion({
    this.id = const Value.absent(),
    this.versionId = const Value.absent(),
    this.reviewer = const Value.absent(),
    this.note = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewsCompanion.insert({
    required String id,
    required String versionId,
    this.reviewer = const Value.absent(),
    this.note = const Value.absent(),
    required int reviewedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       versionId = Value(versionId),
       reviewedAt = Value(reviewedAt);
  static Insertable<Review> custom({
    Expression<String>? id,
    Expression<String>? versionId,
    Expression<String>? reviewer,
    Expression<String>? note,
    Expression<int>? reviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (versionId != null) 'version_id': versionId,
      if (reviewer != null) 'reviewer': reviewer,
      if (note != null) 'note': note,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewsCompanion copyWith({
    Value<String>? id,
    Value<String>? versionId,
    Value<String?>? reviewer,
    Value<String?>? note,
    Value<int>? reviewedAt,
    Value<int>? rowid,
  }) {
    return ReviewsCompanion(
      id: id ?? this.id,
      versionId: versionId ?? this.versionId,
      reviewer: reviewer ?? this.reviewer,
      note: note ?? this.note,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (versionId.present) {
      map['version_id'] = Variable<String>(versionId.value);
    }
    if (reviewer.present) {
      map['reviewer'] = Variable<String>(reviewer.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<int>(reviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewsCompanion(')
          ..write('id: $id, ')
          ..write('versionId: $versionId, ')
          ..write('reviewer: $reviewer, ')
          ..write('note: $note, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$KotobaDatabase extends GeneratedDatabase {
  _$KotobaDatabase(QueryExecutor e) : super(e);
  $KotobaDatabaseManager get managers => $KotobaDatabaseManager(this);
  late final $ProjectsTable projects = $ProjectsTable(this);
  late final $DocumentsTable documents = $DocumentsTable(this);
  late final $SegmentsTable segments = $SegmentsTable(this);
  late final $SegmentOperationsTable segmentOperations =
      $SegmentOperationsTable(this);
  late final $GlossariesTable glossaries = $GlossariesTable(this);
  late final $GlossaryEntriesTable glossaryEntries = $GlossaryEntriesTable(
    this,
  );
  late final $ProjectGlossariesTable projectGlossaries =
      $ProjectGlossariesTable(this);
  late final $TranslationMemoriesTable translationMemories =
      $TranslationMemoriesTable(this);
  late final $MemoryEntriesTable memoryEntries = $MemoryEntriesTable(this);
  late final $MemoryContributionsTable memoryContributions =
      $MemoryContributionsTable(this);
  late final $ProjectMemoriesTable projectMemories = $ProjectMemoriesTable(
    this,
  );
  late final $MediaAssetsTable mediaAssets = $MediaAssetsTable(this);
  late final $VisualRegionsTable visualRegions = $VisualRegionsTable(this);
  late final $SegmentVisualLinksTable segmentVisualLinks =
      $SegmentVisualLinksTable(this);
  late final $NarrativeCollectionsTable narrativeCollections =
      $NarrativeCollectionsTable(this);
  late final $CharactersTable characters = $CharactersTable(this);
  late final $SegmentCharactersTable segmentCharacters =
      $SegmentCharactersTable(this);
  late final $SegmentProposalsTable segmentProposals = $SegmentProposalsTable(
    this,
  );
  late final $ProjectNarrativeCollectionsTable projectNarrativeCollections =
      $ProjectNarrativeCollectionsTable(this);
  late final $CharacterAliasesTable characterAliases = $CharacterAliasesTable(
    this,
  );
  late final $CharacterRelationsTable characterRelations =
      $CharacterRelationsTable(this);
  late final $ProjectNotesTable projectNotes = $ProjectNotesTable(this);
  late final $ProjectModulesTable projectModules = $ProjectModulesTable(this);
  late final $TranslationVersionsTable translationVersions =
      $TranslationVersionsTable(this);
  late final $ReviewsTable reviews = $ReviewsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    projects,
    documents,
    segments,
    segmentOperations,
    glossaries,
    glossaryEntries,
    projectGlossaries,
    translationMemories,
    memoryEntries,
    memoryContributions,
    projectMemories,
    mediaAssets,
    visualRegions,
    segmentVisualLinks,
    narrativeCollections,
    characters,
    segmentCharacters,
    segmentProposals,
    projectNarrativeCollections,
    characterAliases,
    characterRelations,
    projectNotes,
    projectModules,
    translationVersions,
    reviews,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('documents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'documents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'documents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segment_operations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'glossaries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('glossary_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_glossaries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'glossaries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_glossaries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'translation_memories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('memory_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'translation_memories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('memory_contributions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('memory_contributions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'memory_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('memory_contributions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_memories', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'translation_memories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_memories', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('media_assets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'documents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('media_assets', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'media_assets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('visual_regions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segment_visual_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'visual_regions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segment_visual_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'narrative_collections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('characters', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segment_characters', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segment_characters', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segment_proposals', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('project_narrative_collections', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'narrative_collections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('project_narrative_collections', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('character_aliases', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'narrative_collections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('character_relations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('character_relations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('character_relations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_modules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('translation_versions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'translation_versions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reviews', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ProjectsTableCreateCompanionBuilder =
    ProjectsCompanion Function({
      required String id,
      required String name,
      required String sourceLanguage,
      required String targetLanguage,
      Value<String?> description,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ProjectsTableUpdateCompanionBuilder =
    ProjectsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> sourceLanguage,
      Value<String> targetLanguage,
      Value<String?> description,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$ProjectsTableReferences
    extends BaseReferences<_$KotobaDatabase, $ProjectsTable, Project> {
  $$ProjectsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DocumentsTable, List<Document>>
  _documentsRefsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.documents,
    aliasName: 'projects__id__documents__project_id',
  );

  $$DocumentsTableProcessedTableManager get documentsRefs {
    final manager = $$DocumentsTableTableManager(
      $_db,
      $_db.documents,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_documentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectGlossariesTable, List<ProjectGlossary>>
  _projectGlossariesRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectGlossaries,
        aliasName: 'projects__id__project_glossaries__project_id',
      );

  $$ProjectGlossariesTableProcessedTableManager get projectGlossariesRefs {
    final manager = $$ProjectGlossariesTableTableManager(
      $_db,
      $_db.projectGlossaries,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectGlossariesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectMemoriesTable, List<ProjectMemory>>
  _projectMemoriesRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectMemories,
        aliasName: 'projects__id__project_memories__project_id',
      );

  $$ProjectMemoriesTableProcessedTableManager get projectMemoriesRefs {
    final manager = $$ProjectMemoriesTableTableManager(
      $_db,
      $_db.projectMemories,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectMemoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MediaAssetsTable, List<MediaAsset>>
  _mediaAssetsRefsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAssets,
    aliasName: 'projects__id__media_assets__project_id',
  );

  $$MediaAssetsTableProcessedTableManager get mediaAssetsRefs {
    final manager = $$MediaAssetsTableTableManager(
      $_db,
      $_db.mediaAssets,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaAssetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ProjectNarrativeCollectionsTable,
    List<ProjectNarrativeCollection>
  >
  _projectNarrativeCollectionsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectNarrativeCollections,
        aliasName: 'projects__id__project_narrative_collections__project_id',
      );

  $$ProjectNarrativeCollectionsTableProcessedTableManager
  get projectNarrativeCollectionsRefs {
    final manager = $$ProjectNarrativeCollectionsTableTableManager(
      $_db,
      $_db.projectNarrativeCollections,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectNarrativeCollectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectNotesTable, List<ProjectNote>>
  _projectNotesRefsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.projectNotes,
    aliasName: 'projects__id__project_notes__project_id',
  );

  $$ProjectNotesTableProcessedTableManager get projectNotesRefs {
    final manager = $$ProjectNotesTableTableManager(
      $_db,
      $_db.projectNotes,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectModulesTable, List<ProjectModule>>
  _projectModulesRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectModules,
        aliasName: 'projects__id__project_modules__project_id',
      );

  $$ProjectModulesTableProcessedTableManager get projectModulesRefs {
    final manager = $$ProjectModulesTableTableManager(
      $_db,
      $_db.projectModules,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectModulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProjectsTableFilterComposer
    extends Composer<_$KotobaDatabase, $ProjectsTable> {
  $$ProjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> documentsRefs(
    Expression<bool> Function($$DocumentsTableFilterComposer f) f,
  ) {
    final $$DocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableFilterComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectGlossariesRefs(
    Expression<bool> Function($$ProjectGlossariesTableFilterComposer f) f,
  ) {
    final $$ProjectGlossariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectGlossaries,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectGlossariesTableFilterComposer(
            $db: $db,
            $table: $db.projectGlossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectMemoriesRefs(
    Expression<bool> Function($$ProjectMemoriesTableFilterComposer f) f,
  ) {
    final $$ProjectMemoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectMemories,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectMemoriesTableFilterComposer(
            $db: $db,
            $table: $db.projectMemories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mediaAssetsRefs(
    Expression<bool> Function($$MediaAssetsTableFilterComposer f) f,
  ) {
    final $$MediaAssetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectNarrativeCollectionsRefs(
    Expression<bool> Function(
      $$ProjectNarrativeCollectionsTableFilterComposer f,
    )
    f,
  ) {
    final $$ProjectNarrativeCollectionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectNarrativeCollections,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectNarrativeCollectionsTableFilterComposer(
                $db: $db,
                $table: $db.projectNarrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> projectNotesRefs(
    Expression<bool> Function($$ProjectNotesTableFilterComposer f) f,
  ) {
    final $$ProjectNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectNotes,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectNotesTableFilterComposer(
            $db: $db,
            $table: $db.projectNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectModulesRefs(
    Expression<bool> Function($$ProjectModulesTableFilterComposer f) f,
  ) {
    final $$ProjectModulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectModules,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectModulesTableFilterComposer(
            $db: $db,
            $table: $db.projectModules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $ProjectsTable> {
  $$ProjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProjectsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $ProjectsTable> {
  $$ProjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> documentsRefs<T extends Object>(
    Expression<T> Function($$DocumentsTableAnnotationComposer a) f,
  ) {
    final $$DocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectGlossariesRefs<T extends Object>(
    Expression<T> Function($$ProjectGlossariesTableAnnotationComposer a) f,
  ) {
    final $$ProjectGlossariesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectGlossaries,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectGlossariesTableAnnotationComposer(
                $db: $db,
                $table: $db.projectGlossaries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> projectMemoriesRefs<T extends Object>(
    Expression<T> Function($$ProjectMemoriesTableAnnotationComposer a) f,
  ) {
    final $$ProjectMemoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectMemories,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectMemoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectMemories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mediaAssetsRefs<T extends Object>(
    Expression<T> Function($$MediaAssetsTableAnnotationComposer a) f,
  ) {
    final $$MediaAssetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectNarrativeCollectionsRefs<T extends Object>(
    Expression<T> Function(
      $$ProjectNarrativeCollectionsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ProjectNarrativeCollectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectNarrativeCollections,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectNarrativeCollectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.projectNarrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> projectNotesRefs<T extends Object>(
    Expression<T> Function($$ProjectNotesTableAnnotationComposer a) f,
  ) {
    final $$ProjectNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectNotes,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectModulesRefs<T extends Object>(
    Expression<T> Function($$ProjectModulesTableAnnotationComposer a) f,
  ) {
    final $$ProjectModulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectModules,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectModulesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectModules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $ProjectsTable,
          Project,
          $$ProjectsTableFilterComposer,
          $$ProjectsTableOrderingComposer,
          $$ProjectsTableAnnotationComposer,
          $$ProjectsTableCreateCompanionBuilder,
          $$ProjectsTableUpdateCompanionBuilder,
          (Project, $$ProjectsTableReferences),
          Project,
          PrefetchHooks Function({
            bool documentsRefs,
            bool projectGlossariesRefs,
            bool projectMemoriesRefs,
            bool mediaAssetsRefs,
            bool projectNarrativeCollectionsRefs,
            bool projectNotesRefs,
            bool projectModulesRefs,
          })
        > {
  $$ProjectsTableTableManager(_$KotobaDatabase db, $ProjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> sourceLanguage = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String sourceLanguage,
                required String targetLanguage,
                Value<String?> description = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion.insert(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectsTable, Project>(table),
                  $$ProjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                documentsRefs = false,
                projectGlossariesRefs = false,
                projectMemoriesRefs = false,
                mediaAssetsRefs = false,
                projectNarrativeCollectionsRefs = false,
                projectNotesRefs = false,
                projectModulesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (documentsRefs) db.documents,
                    if (projectGlossariesRefs) db.projectGlossaries,
                    if (projectMemoriesRefs) db.projectMemories,
                    if (mediaAssetsRefs) db.mediaAssets,
                    if (projectNarrativeCollectionsRefs)
                      db.projectNarrativeCollections,
                    if (projectNotesRefs) db.projectNotes,
                    if (projectModulesRefs) db.projectModules,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (documentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          Document,
                          $DocumentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._documentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).documentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectGlossariesRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          ProjectGlossary,
                          $ProjectGlossariesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectGlossariesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectGlossariesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectMemoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          ProjectMemory,
                          $ProjectMemoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectMemoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectMemoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (mediaAssetsRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          MediaAsset,
                          $MediaAssetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._mediaAssetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAssetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectNarrativeCollectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          ProjectNarrativeCollection,
                          $ProjectNarrativeCollectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectNarrativeCollectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectNarrativeCollectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          ProjectNote,
                          $ProjectNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectModulesRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          ProjectModule,
                          $ProjectModulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectModulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectModulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $ProjectsTable,
      Project,
      $$ProjectsTableFilterComposer,
      $$ProjectsTableOrderingComposer,
      $$ProjectsTableAnnotationComposer,
      $$ProjectsTableCreateCompanionBuilder,
      $$ProjectsTableUpdateCompanionBuilder,
      (Project, $$ProjectsTableReferences),
      Project,
      PrefetchHooks Function({
        bool documentsRefs,
        bool projectGlossariesRefs,
        bool projectMemoriesRefs,
        bool mediaAssetsRefs,
        bool projectNarrativeCollectionsRefs,
        bool projectNotesRefs,
        bool projectModulesRefs,
      })
    >;
typedef $$DocumentsTableCreateCompanionBuilder =
    DocumentsCompanion Function({
      required String id,
      required String projectId,
      required String title,
      Value<String?> importTemplate,
      Value<String?> taggedXliff,
      required int position,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$DocumentsTableUpdateCompanionBuilder =
    DocumentsCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> title,
      Value<String?> importTemplate,
      Value<String?> taggedXliff,
      Value<int> position,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$DocumentsTableReferences
    extends BaseReferences<_$KotobaDatabase, $DocumentsTable, Document> {
  $$DocumentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$KotobaDatabase db) =>
      db.projects.createAlias('documents__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SegmentsTable, List<Segment>> _segmentsRefsTable(
    _$KotobaDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.segments,
    aliasName: 'documents__id__segments__document_id',
  );

  $$SegmentsTableProcessedTableManager get segmentsRefs {
    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_segmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SegmentOperationsTable, List<SegmentOperation>>
  _segmentOperationsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.segmentOperations,
        aliasName: 'documents__id__segment_operations__document_id',
      );

  $$SegmentOperationsTableProcessedTableManager get segmentOperationsRefs {
    final manager = $$SegmentOperationsTableTableManager(
      $_db,
      $_db.segmentOperations,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _segmentOperationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MediaAssetsTable, List<MediaAsset>>
  _mediaAssetsRefsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAssets,
    aliasName: 'documents__id__media_assets__document_id',
  );

  $$MediaAssetsTableProcessedTableManager get mediaAssetsRefs {
    final manager = $$MediaAssetsTableTableManager(
      $_db,
      $_db.mediaAssets,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaAssetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DocumentsTableFilterComposer
    extends Composer<_$KotobaDatabase, $DocumentsTable> {
  $$DocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get importTemplate => $composableBuilder(
    column: $table.importTemplate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taggedXliff => $composableBuilder(
    column: $table.taggedXliff,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> segmentsRefs(
    Expression<bool> Function($$SegmentsTableFilterComposer f) f,
  ) {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> segmentOperationsRefs(
    Expression<bool> Function($$SegmentOperationsTableFilterComposer f) f,
  ) {
    final $$SegmentOperationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segmentOperations,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentOperationsTableFilterComposer(
            $db: $db,
            $table: $db.segmentOperations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mediaAssetsRefs(
    Expression<bool> Function($$MediaAssetsTableFilterComposer f) f,
  ) {
    final $$MediaAssetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DocumentsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $DocumentsTable> {
  $$DocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get importTemplate => $composableBuilder(
    column: $table.importTemplate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taggedXliff => $composableBuilder(
    column: $table.taggedXliff,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DocumentsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $DocumentsTable> {
  $$DocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get importTemplate => $composableBuilder(
    column: $table.importTemplate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taggedXliff => $composableBuilder(
    column: $table.taggedXliff,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> segmentsRefs<T extends Object>(
    Expression<T> Function($$SegmentsTableAnnotationComposer a) f,
  ) {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> segmentOperationsRefs<T extends Object>(
    Expression<T> Function($$SegmentOperationsTableAnnotationComposer a) f,
  ) {
    final $$SegmentOperationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.segmentOperations,
          getReferencedColumn: (t) => t.documentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SegmentOperationsTableAnnotationComposer(
                $db: $db,
                $table: $db.segmentOperations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mediaAssetsRefs<T extends Object>(
    Expression<T> Function($$MediaAssetsTableAnnotationComposer a) f,
  ) {
    final $$MediaAssetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DocumentsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $DocumentsTable,
          Document,
          $$DocumentsTableFilterComposer,
          $$DocumentsTableOrderingComposer,
          $$DocumentsTableAnnotationComposer,
          $$DocumentsTableCreateCompanionBuilder,
          $$DocumentsTableUpdateCompanionBuilder,
          (Document, $$DocumentsTableReferences),
          Document,
          PrefetchHooks Function({
            bool projectId,
            bool segmentsRefs,
            bool segmentOperationsRefs,
            bool mediaAssetsRefs,
          })
        > {
  $$DocumentsTableTableManager(_$KotobaDatabase db, $DocumentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> importTemplate = const Value.absent(),
                Value<String?> taggedXliff = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentsCompanion(
                id: id,
                projectId: projectId,
                title: title,
                importTemplate: importTemplate,
                taggedXliff: taggedXliff,
                position: position,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String title,
                Value<String?> importTemplate = const Value.absent(),
                Value<String?> taggedXliff = const Value.absent(),
                required int position,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DocumentsCompanion.insert(
                id: id,
                projectId: projectId,
                title: title,
                importTemplate: importTemplate,
                taggedXliff: taggedXliff,
                position: position,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentsTable, Document>(table),
                  $$DocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                projectId = false,
                segmentsRefs = false,
                segmentOperationsRefs = false,
                mediaAssetsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (segmentsRefs) db.segments,
                    if (segmentOperationsRefs) db.segmentOperations,
                    if (mediaAssetsRefs) db.mediaAssets,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (projectId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.projectId,
                                    referencedTable: $$DocumentsTableReferences
                                        ._projectIdTable(db),
                                    referencedColumn: $$DocumentsTableReferences
                                        ._projectIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (segmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Document,
                          $DocumentsTable,
                          Segment,
                          $SegmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DocumentsTableReferences
                              ._segmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (segmentOperationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Document,
                          $DocumentsTable,
                          SegmentOperation,
                          $SegmentOperationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DocumentsTableReferences
                              ._segmentOperationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentOperationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (mediaAssetsRefs)
                        await $_getPrefetchedDataByColumns<
                          Document,
                          $DocumentsTable,
                          MediaAsset,
                          $MediaAssetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DocumentsTableReferences
                              ._mediaAssetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAssetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $DocumentsTable,
      Document,
      $$DocumentsTableFilterComposer,
      $$DocumentsTableOrderingComposer,
      $$DocumentsTableAnnotationComposer,
      $$DocumentsTableCreateCompanionBuilder,
      $$DocumentsTableUpdateCompanionBuilder,
      (Document, $$DocumentsTableReferences),
      Document,
      PrefetchHooks Function({
        bool projectId,
        bool segmentsRefs,
        bool segmentOperationsRefs,
        bool mediaAssetsRefs,
      })
    >;
typedef $$SegmentsTableCreateCompanionBuilder =
    SegmentsCompanion Function({
      required String id,
      required String documentId,
      required int position,
      required String sourceText,
      Value<String> draftText,
      Value<String> status,
      Value<String> metadata,
      Value<String?> confirmedVersionId,
      Value<bool> isActive,
      Value<String?> provenance,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$SegmentsTableUpdateCompanionBuilder =
    SegmentsCompanion Function({
      Value<String> id,
      Value<String> documentId,
      Value<int> position,
      Value<String> sourceText,
      Value<String> draftText,
      Value<String> status,
      Value<String> metadata,
      Value<String?> confirmedVersionId,
      Value<bool> isActive,
      Value<String?> provenance,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$SegmentsTableReferences
    extends BaseReferences<_$KotobaDatabase, $SegmentsTable, Segment> {
  $$SegmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DocumentsTable _documentIdTable(_$KotobaDatabase db) =>
      db.documents.createAlias('segments__document_id__documents__id');

  $$DocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<String>('document_id')!;

    final manager = $$DocumentsTableTableManager(
      $_db,
      $_db.documents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MemoryContributionsTable,
    List<MemoryContribution>
  >
  _memoryContributionsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.memoryContributions,
        aliasName: 'segments__id__memory_contributions__segment_id',
      );

  $$MemoryContributionsTableProcessedTableManager get memoryContributionsRefs {
    final manager = $$MemoryContributionsTableTableManager(
      $_db,
      $_db.memoryContributions,
    ).filter((f) => f.segmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _memoryContributionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SegmentVisualLinksTable, List<SegmentVisualLink>>
  _segmentVisualLinksRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.segmentVisualLinks,
        aliasName: 'segments__id__segment_visual_links__segment_id',
      );

  $$SegmentVisualLinksTableProcessedTableManager get segmentVisualLinksRefs {
    final manager = $$SegmentVisualLinksTableTableManager(
      $_db,
      $_db.segmentVisualLinks,
    ).filter((f) => f.segmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _segmentVisualLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SegmentCharactersTable, List<SegmentCharacter>>
  _segmentCharactersRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.segmentCharacters,
        aliasName: 'segments__id__segment_characters__segment_id',
      );

  $$SegmentCharactersTableProcessedTableManager get segmentCharactersRefs {
    final manager = $$SegmentCharactersTableTableManager(
      $_db,
      $_db.segmentCharacters,
    ).filter((f) => f.segmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _segmentCharactersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SegmentProposalsTable, List<SegmentProposal>>
  _segmentProposalsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.segmentProposals,
        aliasName: 'segments__id__segment_proposals__segment_id',
      );

  $$SegmentProposalsTableProcessedTableManager get segmentProposalsRefs {
    final manager = $$SegmentProposalsTableTableManager(
      $_db,
      $_db.segmentProposals,
    ).filter((f) => f.segmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _segmentProposalsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TranslationVersionsTable,
    List<TranslationVersion>
  >
  _translationVersionsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.translationVersions,
        aliasName: 'segments__id__translation_versions__segment_id',
      );

  $$TranslationVersionsTableProcessedTableManager get translationVersionsRefs {
    final manager = $$TranslationVersionsTableTableManager(
      $_db,
      $_db.translationVersions,
    ).filter((f) => f.segmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _translationVersionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SegmentsTableFilterComposer
    extends Composer<_$KotobaDatabase, $SegmentsTable> {
  $$SegmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get draftText => $composableBuilder(
    column: $table.draftText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadata => $composableBuilder(
    column: $table.metadata,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmedVersionId => $composableBuilder(
    column: $table.confirmedVersionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provenance => $composableBuilder(
    column: $table.provenance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DocumentsTableFilterComposer get documentId {
    final $$DocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableFilterComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> memoryContributionsRefs(
    Expression<bool> Function($$MemoryContributionsTableFilterComposer f) f,
  ) {
    final $$MemoryContributionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memoryContributions,
      getReferencedColumn: (t) => t.segmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryContributionsTableFilterComposer(
            $db: $db,
            $table: $db.memoryContributions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> segmentVisualLinksRefs(
    Expression<bool> Function($$SegmentVisualLinksTableFilterComposer f) f,
  ) {
    final $$SegmentVisualLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segmentVisualLinks,
      getReferencedColumn: (t) => t.segmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentVisualLinksTableFilterComposer(
            $db: $db,
            $table: $db.segmentVisualLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> segmentCharactersRefs(
    Expression<bool> Function($$SegmentCharactersTableFilterComposer f) f,
  ) {
    final $$SegmentCharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segmentCharacters,
      getReferencedColumn: (t) => t.segmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentCharactersTableFilterComposer(
            $db: $db,
            $table: $db.segmentCharacters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> segmentProposalsRefs(
    Expression<bool> Function($$SegmentProposalsTableFilterComposer f) f,
  ) {
    final $$SegmentProposalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segmentProposals,
      getReferencedColumn: (t) => t.segmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentProposalsTableFilterComposer(
            $db: $db,
            $table: $db.segmentProposals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> translationVersionsRefs(
    Expression<bool> Function($$TranslationVersionsTableFilterComposer f) f,
  ) {
    final $$TranslationVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.translationVersions,
      getReferencedColumn: (t) => t.segmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranslationVersionsTableFilterComposer(
            $db: $db,
            $table: $db.translationVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SegmentsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $SegmentsTable> {
  $$SegmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get draftText => $composableBuilder(
    column: $table.draftText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadata => $composableBuilder(
    column: $table.metadata,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmedVersionId => $composableBuilder(
    column: $table.confirmedVersionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provenance => $composableBuilder(
    column: $table.provenance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DocumentsTableOrderingComposer get documentId {
    final $$DocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $SegmentsTable> {
  $$SegmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get draftText =>
      $composableBuilder(column: $table.draftText, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get metadata =>
      $composableBuilder(column: $table.metadata, builder: (column) => column);

  GeneratedColumn<String> get confirmedVersionId => $composableBuilder(
    column: $table.confirmedVersionId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get provenance => $composableBuilder(
    column: $table.provenance,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$DocumentsTableAnnotationComposer get documentId {
    final $$DocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> memoryContributionsRefs<T extends Object>(
    Expression<T> Function($$MemoryContributionsTableAnnotationComposer a) f,
  ) {
    final $$MemoryContributionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.memoryContributions,
          getReferencedColumn: (t) => t.segmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MemoryContributionsTableAnnotationComposer(
                $db: $db,
                $table: $db.memoryContributions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> segmentVisualLinksRefs<T extends Object>(
    Expression<T> Function($$SegmentVisualLinksTableAnnotationComposer a) f,
  ) {
    final $$SegmentVisualLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.segmentVisualLinks,
          getReferencedColumn: (t) => t.segmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SegmentVisualLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.segmentVisualLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> segmentCharactersRefs<T extends Object>(
    Expression<T> Function($$SegmentCharactersTableAnnotationComposer a) f,
  ) {
    final $$SegmentCharactersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.segmentCharacters,
          getReferencedColumn: (t) => t.segmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SegmentCharactersTableAnnotationComposer(
                $db: $db,
                $table: $db.segmentCharacters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> segmentProposalsRefs<T extends Object>(
    Expression<T> Function($$SegmentProposalsTableAnnotationComposer a) f,
  ) {
    final $$SegmentProposalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segmentProposals,
      getReferencedColumn: (t) => t.segmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentProposalsTableAnnotationComposer(
            $db: $db,
            $table: $db.segmentProposals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> translationVersionsRefs<T extends Object>(
    Expression<T> Function($$TranslationVersionsTableAnnotationComposer a) f,
  ) {
    final $$TranslationVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.translationVersions,
          getReferencedColumn: (t) => t.segmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.translationVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SegmentsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $SegmentsTable,
          Segment,
          $$SegmentsTableFilterComposer,
          $$SegmentsTableOrderingComposer,
          $$SegmentsTableAnnotationComposer,
          $$SegmentsTableCreateCompanionBuilder,
          $$SegmentsTableUpdateCompanionBuilder,
          (Segment, $$SegmentsTableReferences),
          Segment,
          PrefetchHooks Function({
            bool documentId,
            bool memoryContributionsRefs,
            bool segmentVisualLinksRefs,
            bool segmentCharactersRefs,
            bool segmentProposalsRefs,
            bool translationVersionsRefs,
          })
        > {
  $$SegmentsTableTableManager(_$KotobaDatabase db, $SegmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SegmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SegmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SegmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> documentId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> sourceText = const Value.absent(),
                Value<String> draftText = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> metadata = const Value.absent(),
                Value<String?> confirmedVersionId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> provenance = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SegmentsCompanion(
                id: id,
                documentId: documentId,
                position: position,
                sourceText: sourceText,
                draftText: draftText,
                status: status,
                metadata: metadata,
                confirmedVersionId: confirmedVersionId,
                isActive: isActive,
                provenance: provenance,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String documentId,
                required int position,
                required String sourceText,
                Value<String> draftText = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> metadata = const Value.absent(),
                Value<String?> confirmedVersionId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> provenance = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SegmentsCompanion.insert(
                id: id,
                documentId: documentId,
                position: position,
                sourceText: sourceText,
                draftText: draftText,
                status: status,
                metadata: metadata,
                confirmedVersionId: confirmedVersionId,
                isActive: isActive,
                provenance: provenance,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SegmentsTable, Segment>(table),
                  $$SegmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                documentId = false,
                memoryContributionsRefs = false,
                segmentVisualLinksRefs = false,
                segmentCharactersRefs = false,
                segmentProposalsRefs = false,
                translationVersionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (memoryContributionsRefs) db.memoryContributions,
                    if (segmentVisualLinksRefs) db.segmentVisualLinks,
                    if (segmentCharactersRefs) db.segmentCharacters,
                    if (segmentProposalsRefs) db.segmentProposals,
                    if (translationVersionsRefs) db.translationVersions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (documentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.documentId,
                                    referencedTable: $$SegmentsTableReferences
                                        ._documentIdTable(db),
                                    referencedColumn: $$SegmentsTableReferences
                                        ._documentIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (memoryContributionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Segment,
                          $SegmentsTable,
                          MemoryContribution,
                          $MemoryContributionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._memoryContributionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).memoryContributionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'segment_id',
                          typedResults: items,
                        ),
                      if (segmentVisualLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          Segment,
                          $SegmentsTable,
                          SegmentVisualLink,
                          $SegmentVisualLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._segmentVisualLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentVisualLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'segment_id',
                          typedResults: items,
                        ),
                      if (segmentCharactersRefs)
                        await $_getPrefetchedDataByColumns<
                          Segment,
                          $SegmentsTable,
                          SegmentCharacter,
                          $SegmentCharactersTable
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._segmentCharactersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentCharactersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'segment_id',
                          typedResults: items,
                        ),
                      if (segmentProposalsRefs)
                        await $_getPrefetchedDataByColumns<
                          Segment,
                          $SegmentsTable,
                          SegmentProposal,
                          $SegmentProposalsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._segmentProposalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentProposalsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'segment_id',
                          typedResults: items,
                        ),
                      if (translationVersionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Segment,
                          $SegmentsTable,
                          TranslationVersion,
                          $TranslationVersionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._translationVersionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).translationVersionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'segment_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SegmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $SegmentsTable,
      Segment,
      $$SegmentsTableFilterComposer,
      $$SegmentsTableOrderingComposer,
      $$SegmentsTableAnnotationComposer,
      $$SegmentsTableCreateCompanionBuilder,
      $$SegmentsTableUpdateCompanionBuilder,
      (Segment, $$SegmentsTableReferences),
      Segment,
      PrefetchHooks Function({
        bool documentId,
        bool memoryContributionsRefs,
        bool segmentVisualLinksRefs,
        bool segmentCharactersRefs,
        bool segmentProposalsRefs,
        bool translationVersionsRefs,
      })
    >;
typedef $$SegmentOperationsTableCreateCompanionBuilder =
    SegmentOperationsCompanion Function({
      required String id,
      required String documentId,
      required String kind,
      required String beforeState,
      required String createdSegmentIds,
      required int createdAt,
      Value<int?> undoneAt,
      Value<int> rowid,
    });
typedef $$SegmentOperationsTableUpdateCompanionBuilder =
    SegmentOperationsCompanion Function({
      Value<String> id,
      Value<String> documentId,
      Value<String> kind,
      Value<String> beforeState,
      Value<String> createdSegmentIds,
      Value<int> createdAt,
      Value<int?> undoneAt,
      Value<int> rowid,
    });

final class $$SegmentOperationsTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $SegmentOperationsTable,
          SegmentOperation
        > {
  $$SegmentOperationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DocumentsTable _documentIdTable(_$KotobaDatabase db) => db.documents
      .createAlias('segment_operations__document_id__documents__id');

  $$DocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<String>('document_id')!;

    final manager = $$DocumentsTableTableManager(
      $_db,
      $_db.documents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SegmentOperationsTableFilterComposer
    extends Composer<_$KotobaDatabase, $SegmentOperationsTable> {
  $$SegmentOperationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beforeState => $composableBuilder(
    column: $table.beforeState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdSegmentIds => $composableBuilder(
    column: $table.createdSegmentIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get undoneAt => $composableBuilder(
    column: $table.undoneAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DocumentsTableFilterComposer get documentId {
    final $$DocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableFilterComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentOperationsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $SegmentOperationsTable> {
  $$SegmentOperationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beforeState => $composableBuilder(
    column: $table.beforeState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdSegmentIds => $composableBuilder(
    column: $table.createdSegmentIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get undoneAt => $composableBuilder(
    column: $table.undoneAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DocumentsTableOrderingComposer get documentId {
    final $$DocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentOperationsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $SegmentOperationsTable> {
  $$SegmentOperationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get beforeState => $composableBuilder(
    column: $table.beforeState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdSegmentIds => $composableBuilder(
    column: $table.createdSegmentIds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get undoneAt =>
      $composableBuilder(column: $table.undoneAt, builder: (column) => column);

  $$DocumentsTableAnnotationComposer get documentId {
    final $$DocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentOperationsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $SegmentOperationsTable,
          SegmentOperation,
          $$SegmentOperationsTableFilterComposer,
          $$SegmentOperationsTableOrderingComposer,
          $$SegmentOperationsTableAnnotationComposer,
          $$SegmentOperationsTableCreateCompanionBuilder,
          $$SegmentOperationsTableUpdateCompanionBuilder,
          (SegmentOperation, $$SegmentOperationsTableReferences),
          SegmentOperation,
          PrefetchHooks Function({bool documentId})
        > {
  $$SegmentOperationsTableTableManager(
    _$KotobaDatabase db,
    $SegmentOperationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SegmentOperationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SegmentOperationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SegmentOperationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> documentId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> beforeState = const Value.absent(),
                Value<String> createdSegmentIds = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int?> undoneAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SegmentOperationsCompanion(
                id: id,
                documentId: documentId,
                kind: kind,
                beforeState: beforeState,
                createdSegmentIds: createdSegmentIds,
                createdAt: createdAt,
                undoneAt: undoneAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String documentId,
                required String kind,
                required String beforeState,
                required String createdSegmentIds,
                required int createdAt,
                Value<int?> undoneAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SegmentOperationsCompanion.insert(
                id: id,
                documentId: documentId,
                kind: kind,
                beforeState: beforeState,
                createdSegmentIds: createdSegmentIds,
                createdAt: createdAt,
                undoneAt: undoneAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SegmentOperationsTable, SegmentOperation>(table),
                  $$SegmentOperationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({documentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (documentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.documentId,
                                referencedTable:
                                    $$SegmentOperationsTableReferences
                                        ._documentIdTable(db),
                                referencedColumn:
                                    $$SegmentOperationsTableReferences
                                        ._documentIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SegmentOperationsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $SegmentOperationsTable,
      SegmentOperation,
      $$SegmentOperationsTableFilterComposer,
      $$SegmentOperationsTableOrderingComposer,
      $$SegmentOperationsTableAnnotationComposer,
      $$SegmentOperationsTableCreateCompanionBuilder,
      $$SegmentOperationsTableUpdateCompanionBuilder,
      (SegmentOperation, $$SegmentOperationsTableReferences),
      SegmentOperation,
      PrefetchHooks Function({bool documentId})
    >;
typedef $$GlossariesTableCreateCompanionBuilder =
    GlossariesCompanion Function({
      required String id,
      required String name,
      required String sourceLanguage,
      required String targetLanguage,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$GlossariesTableUpdateCompanionBuilder =
    GlossariesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> sourceLanguage,
      Value<String> targetLanguage,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$GlossariesTableReferences
    extends BaseReferences<_$KotobaDatabase, $GlossariesTable, Glossary> {
  $$GlossariesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$GlossaryEntriesTable, List<GlossaryEntry>>
  _glossaryEntriesRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.glossaryEntries,
        aliasName: 'glossaries__id__glossary_entries__glossary_id',
      );

  $$GlossaryEntriesTableProcessedTableManager get glossaryEntriesRefs {
    final manager = $$GlossaryEntriesTableTableManager(
      $_db,
      $_db.glossaryEntries,
    ).filter((f) => f.glossaryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _glossaryEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectGlossariesTable, List<ProjectGlossary>>
  _projectGlossariesRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectGlossaries,
        aliasName: 'glossaries__id__project_glossaries__glossary_id',
      );

  $$ProjectGlossariesTableProcessedTableManager get projectGlossariesRefs {
    final manager = $$ProjectGlossariesTableTableManager(
      $_db,
      $_db.projectGlossaries,
    ).filter((f) => f.glossaryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectGlossariesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GlossariesTableFilterComposer
    extends Composer<_$KotobaDatabase, $GlossariesTable> {
  $$GlossariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> glossaryEntriesRefs(
    Expression<bool> Function($$GlossaryEntriesTableFilterComposer f) f,
  ) {
    final $$GlossaryEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.glossaryEntries,
      getReferencedColumn: (t) => t.glossaryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossaryEntriesTableFilterComposer(
            $db: $db,
            $table: $db.glossaryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectGlossariesRefs(
    Expression<bool> Function($$ProjectGlossariesTableFilterComposer f) f,
  ) {
    final $$ProjectGlossariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectGlossaries,
      getReferencedColumn: (t) => t.glossaryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectGlossariesTableFilterComposer(
            $db: $db,
            $table: $db.projectGlossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GlossariesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $GlossariesTable> {
  $$GlossariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GlossariesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $GlossariesTable> {
  $$GlossariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> glossaryEntriesRefs<T extends Object>(
    Expression<T> Function($$GlossaryEntriesTableAnnotationComposer a) f,
  ) {
    final $$GlossaryEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.glossaryEntries,
      getReferencedColumn: (t) => t.glossaryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossaryEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.glossaryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectGlossariesRefs<T extends Object>(
    Expression<T> Function($$ProjectGlossariesTableAnnotationComposer a) f,
  ) {
    final $$ProjectGlossariesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectGlossaries,
          getReferencedColumn: (t) => t.glossaryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectGlossariesTableAnnotationComposer(
                $db: $db,
                $table: $db.projectGlossaries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$GlossariesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $GlossariesTable,
          Glossary,
          $$GlossariesTableFilterComposer,
          $$GlossariesTableOrderingComposer,
          $$GlossariesTableAnnotationComposer,
          $$GlossariesTableCreateCompanionBuilder,
          $$GlossariesTableUpdateCompanionBuilder,
          (Glossary, $$GlossariesTableReferences),
          Glossary,
          PrefetchHooks Function({
            bool glossaryEntriesRefs,
            bool projectGlossariesRefs,
          })
        > {
  $$GlossariesTableTableManager(_$KotobaDatabase db, $GlossariesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlossariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlossariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GlossariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> sourceLanguage = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlossariesCompanion(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String sourceLanguage,
                required String targetLanguage,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => GlossariesCompanion.insert(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GlossariesTable, Glossary>(table),
                  $$GlossariesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({glossaryEntriesRefs = false, projectGlossariesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (glossaryEntriesRefs) db.glossaryEntries,
                    if (projectGlossariesRefs) db.projectGlossaries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (glossaryEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Glossary,
                          $GlossariesTable,
                          GlossaryEntry,
                          $GlossaryEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$GlossariesTableReferences
                              ._glossaryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GlossariesTableReferences(
                                db,
                                table,
                                p0,
                              ).glossaryEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'glossary_id',
                          typedResults: items,
                        ),
                      if (projectGlossariesRefs)
                        await $_getPrefetchedDataByColumns<
                          Glossary,
                          $GlossariesTable,
                          ProjectGlossary,
                          $ProjectGlossariesTable
                        >(
                          currentTable: table,
                          referencedTable: $$GlossariesTableReferences
                              ._projectGlossariesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GlossariesTableReferences(
                                db,
                                table,
                                p0,
                              ).projectGlossariesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'glossary_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GlossariesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $GlossariesTable,
      Glossary,
      $$GlossariesTableFilterComposer,
      $$GlossariesTableOrderingComposer,
      $$GlossariesTableAnnotationComposer,
      $$GlossariesTableCreateCompanionBuilder,
      $$GlossariesTableUpdateCompanionBuilder,
      (Glossary, $$GlossariesTableReferences),
      Glossary,
      PrefetchHooks Function({
        bool glossaryEntriesRefs,
        bool projectGlossariesRefs,
      })
    >;
typedef $$GlossaryEntriesTableCreateCompanionBuilder =
    GlossaryEntriesCompanion Function({
      required String id,
      required String glossaryId,
      required String sourceTerm,
      required String preferredTarget,
      Value<String> alternatives,
      Value<String?> note,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$GlossaryEntriesTableUpdateCompanionBuilder =
    GlossaryEntriesCompanion Function({
      Value<String> id,
      Value<String> glossaryId,
      Value<String> sourceTerm,
      Value<String> preferredTarget,
      Value<String> alternatives,
      Value<String?> note,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$GlossaryEntriesTableReferences
    extends
        BaseReferences<_$KotobaDatabase, $GlossaryEntriesTable, GlossaryEntry> {
  $$GlossaryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GlossariesTable _glossaryIdTable(_$KotobaDatabase db) => db.glossaries
      .createAlias('glossary_entries__glossary_id__glossaries__id');

  $$GlossariesTableProcessedTableManager get glossaryId {
    final $_column = $_itemColumn<String>('glossary_id')!;

    final manager = $$GlossariesTableTableManager(
      $_db,
      $_db.glossaries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_glossaryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GlossaryEntriesTableFilterComposer
    extends Composer<_$KotobaDatabase, $GlossaryEntriesTable> {
  $$GlossaryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTerm => $composableBuilder(
    column: $table.sourceTerm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredTarget => $composableBuilder(
    column: $table.preferredTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alternatives => $composableBuilder(
    column: $table.alternatives,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$GlossariesTableFilterComposer get glossaryId {
    final $$GlossariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.glossaryId,
      referencedTable: $db.glossaries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossariesTableFilterComposer(
            $db: $db,
            $table: $db.glossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GlossaryEntriesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $GlossaryEntriesTable> {
  $$GlossaryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTerm => $composableBuilder(
    column: $table.sourceTerm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredTarget => $composableBuilder(
    column: $table.preferredTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alternatives => $composableBuilder(
    column: $table.alternatives,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$GlossariesTableOrderingComposer get glossaryId {
    final $$GlossariesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.glossaryId,
      referencedTable: $db.glossaries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossariesTableOrderingComposer(
            $db: $db,
            $table: $db.glossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GlossaryEntriesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $GlossaryEntriesTable> {
  $$GlossaryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceTerm => $composableBuilder(
    column: $table.sourceTerm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredTarget => $composableBuilder(
    column: $table.preferredTarget,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alternatives => $composableBuilder(
    column: $table.alternatives,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$GlossariesTableAnnotationComposer get glossaryId {
    final $$GlossariesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.glossaryId,
      referencedTable: $db.glossaries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossariesTableAnnotationComposer(
            $db: $db,
            $table: $db.glossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GlossaryEntriesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $GlossaryEntriesTable,
          GlossaryEntry,
          $$GlossaryEntriesTableFilterComposer,
          $$GlossaryEntriesTableOrderingComposer,
          $$GlossaryEntriesTableAnnotationComposer,
          $$GlossaryEntriesTableCreateCompanionBuilder,
          $$GlossaryEntriesTableUpdateCompanionBuilder,
          (GlossaryEntry, $$GlossaryEntriesTableReferences),
          GlossaryEntry,
          PrefetchHooks Function({bool glossaryId})
        > {
  $$GlossaryEntriesTableTableManager(
    _$KotobaDatabase db,
    $GlossaryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlossaryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlossaryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GlossaryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> glossaryId = const Value.absent(),
                Value<String> sourceTerm = const Value.absent(),
                Value<String> preferredTarget = const Value.absent(),
                Value<String> alternatives = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlossaryEntriesCompanion(
                id: id,
                glossaryId: glossaryId,
                sourceTerm: sourceTerm,
                preferredTarget: preferredTarget,
                alternatives: alternatives,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String glossaryId,
                required String sourceTerm,
                required String preferredTarget,
                Value<String> alternatives = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => GlossaryEntriesCompanion.insert(
                id: id,
                glossaryId: glossaryId,
                sourceTerm: sourceTerm,
                preferredTarget: preferredTarget,
                alternatives: alternatives,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GlossaryEntriesTable, GlossaryEntry>(table),
                  $$GlossaryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({glossaryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (glossaryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.glossaryId,
                                referencedTable:
                                    $$GlossaryEntriesTableReferences
                                        ._glossaryIdTable(db),
                                referencedColumn:
                                    $$GlossaryEntriesTableReferences
                                        ._glossaryIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$GlossaryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $GlossaryEntriesTable,
      GlossaryEntry,
      $$GlossaryEntriesTableFilterComposer,
      $$GlossaryEntriesTableOrderingComposer,
      $$GlossaryEntriesTableAnnotationComposer,
      $$GlossaryEntriesTableCreateCompanionBuilder,
      $$GlossaryEntriesTableUpdateCompanionBuilder,
      (GlossaryEntry, $$GlossaryEntriesTableReferences),
      GlossaryEntry,
      PrefetchHooks Function({bool glossaryId})
    >;
typedef $$ProjectGlossariesTableCreateCompanionBuilder =
    ProjectGlossariesCompanion Function({
      required String projectId,
      required String glossaryId,
      Value<bool> enabled,
      required int priority,
      Value<int> rowid,
    });
typedef $$ProjectGlossariesTableUpdateCompanionBuilder =
    ProjectGlossariesCompanion Function({
      Value<String> projectId,
      Value<String> glossaryId,
      Value<bool> enabled,
      Value<int> priority,
      Value<int> rowid,
    });

final class $$ProjectGlossariesTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $ProjectGlossariesTable,
          ProjectGlossary
        > {
  $$ProjectGlossariesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$KotobaDatabase db) =>
      db.projects.createAlias('project_glossaries__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $GlossariesTable _glossaryIdTable(_$KotobaDatabase db) => db.glossaries
      .createAlias('project_glossaries__glossary_id__glossaries__id');

  $$GlossariesTableProcessedTableManager get glossaryId {
    final $_column = $_itemColumn<String>('glossary_id')!;

    final manager = $$GlossariesTableTableManager(
      $_db,
      $_db.glossaries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_glossaryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectGlossariesTableFilterComposer
    extends Composer<_$KotobaDatabase, $ProjectGlossariesTable> {
  $$ProjectGlossariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GlossariesTableFilterComposer get glossaryId {
    final $$GlossariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.glossaryId,
      referencedTable: $db.glossaries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossariesTableFilterComposer(
            $db: $db,
            $table: $db.glossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectGlossariesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $ProjectGlossariesTable> {
  $$ProjectGlossariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GlossariesTableOrderingComposer get glossaryId {
    final $$GlossariesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.glossaryId,
      referencedTable: $db.glossaries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossariesTableOrderingComposer(
            $db: $db,
            $table: $db.glossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectGlossariesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $ProjectGlossariesTable> {
  $$ProjectGlossariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GlossariesTableAnnotationComposer get glossaryId {
    final $$GlossariesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.glossaryId,
      referencedTable: $db.glossaries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlossariesTableAnnotationComposer(
            $db: $db,
            $table: $db.glossaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectGlossariesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $ProjectGlossariesTable,
          ProjectGlossary,
          $$ProjectGlossariesTableFilterComposer,
          $$ProjectGlossariesTableOrderingComposer,
          $$ProjectGlossariesTableAnnotationComposer,
          $$ProjectGlossariesTableCreateCompanionBuilder,
          $$ProjectGlossariesTableUpdateCompanionBuilder,
          (ProjectGlossary, $$ProjectGlossariesTableReferences),
          ProjectGlossary,
          PrefetchHooks Function({bool projectId, bool glossaryId})
        > {
  $$ProjectGlossariesTableTableManager(
    _$KotobaDatabase db,
    $ProjectGlossariesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectGlossariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectGlossariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectGlossariesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> projectId = const Value.absent(),
                Value<String> glossaryId = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectGlossariesCompanion(
                projectId: projectId,
                glossaryId: glossaryId,
                enabled: enabled,
                priority: priority,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String projectId,
                required String glossaryId,
                Value<bool> enabled = const Value.absent(),
                required int priority,
                Value<int> rowid = const Value.absent(),
              }) => ProjectGlossariesCompanion.insert(
                projectId: projectId,
                glossaryId: glossaryId,
                enabled: enabled,
                priority: priority,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectGlossariesTable, ProjectGlossary>(table),
                  $$ProjectGlossariesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false, glossaryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.projectId,
                                referencedTable:
                                    $$ProjectGlossariesTableReferences
                                        ._projectIdTable(db),
                                referencedColumn:
                                    $$ProjectGlossariesTableReferences
                                        ._projectIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (glossaryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.glossaryId,
                                referencedTable:
                                    $$ProjectGlossariesTableReferences
                                        ._glossaryIdTable(db),
                                referencedColumn:
                                    $$ProjectGlossariesTableReferences
                                        ._glossaryIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectGlossariesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $ProjectGlossariesTable,
      ProjectGlossary,
      $$ProjectGlossariesTableFilterComposer,
      $$ProjectGlossariesTableOrderingComposer,
      $$ProjectGlossariesTableAnnotationComposer,
      $$ProjectGlossariesTableCreateCompanionBuilder,
      $$ProjectGlossariesTableUpdateCompanionBuilder,
      (ProjectGlossary, $$ProjectGlossariesTableReferences),
      ProjectGlossary,
      PrefetchHooks Function({bool projectId, bool glossaryId})
    >;
typedef $$TranslationMemoriesTableCreateCompanionBuilder =
    TranslationMemoriesCompanion Function({
      required String id,
      required String name,
      required String sourceLanguage,
      required String targetLanguage,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$TranslationMemoriesTableUpdateCompanionBuilder =
    TranslationMemoriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> sourceLanguage,
      Value<String> targetLanguage,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$TranslationMemoriesTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $TranslationMemoriesTable,
          TranslationMemory
        > {
  $$TranslationMemoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$MemoryEntriesTable, List<MemoryEntry>>
  _memoryEntriesRefsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.memoryEntries,
    aliasName: 'translation_memories__id__memory_entries__memory_id',
  );

  $$MemoryEntriesTableProcessedTableManager get memoryEntriesRefs {
    final manager = $$MemoryEntriesTableTableManager(
      $_db,
      $_db.memoryEntries,
    ).filter((f) => f.memoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_memoryEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MemoryContributionsTable,
    List<MemoryContribution>
  >
  _memoryContributionsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.memoryContributions,
        aliasName: 'translation_memories__id__memory_contributions__memory_id',
      );

  $$MemoryContributionsTableProcessedTableManager get memoryContributionsRefs {
    final manager = $$MemoryContributionsTableTableManager(
      $_db,
      $_db.memoryContributions,
    ).filter((f) => f.memoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _memoryContributionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectMemoriesTable, List<ProjectMemory>>
  _projectMemoriesRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectMemories,
        aliasName: 'translation_memories__id__project_memories__memory_id',
      );

  $$ProjectMemoriesTableProcessedTableManager get projectMemoriesRefs {
    final manager = $$ProjectMemoriesTableTableManager(
      $_db,
      $_db.projectMemories,
    ).filter((f) => f.memoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectMemoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TranslationMemoriesTableFilterComposer
    extends Composer<_$KotobaDatabase, $TranslationMemoriesTable> {
  $$TranslationMemoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> memoryEntriesRefs(
    Expression<bool> Function($$MemoryEntriesTableFilterComposer f) f,
  ) {
    final $$MemoryEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memoryEntries,
      getReferencedColumn: (t) => t.memoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryEntriesTableFilterComposer(
            $db: $db,
            $table: $db.memoryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> memoryContributionsRefs(
    Expression<bool> Function($$MemoryContributionsTableFilterComposer f) f,
  ) {
    final $$MemoryContributionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memoryContributions,
      getReferencedColumn: (t) => t.memoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryContributionsTableFilterComposer(
            $db: $db,
            $table: $db.memoryContributions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectMemoriesRefs(
    Expression<bool> Function($$ProjectMemoriesTableFilterComposer f) f,
  ) {
    final $$ProjectMemoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectMemories,
      getReferencedColumn: (t) => t.memoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectMemoriesTableFilterComposer(
            $db: $db,
            $table: $db.projectMemories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TranslationMemoriesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $TranslationMemoriesTable> {
  $$TranslationMemoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TranslationMemoriesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $TranslationMemoriesTable> {
  $$TranslationMemoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> memoryEntriesRefs<T extends Object>(
    Expression<T> Function($$MemoryEntriesTableAnnotationComposer a) f,
  ) {
    final $$MemoryEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memoryEntries,
      getReferencedColumn: (t) => t.memoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.memoryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> memoryContributionsRefs<T extends Object>(
    Expression<T> Function($$MemoryContributionsTableAnnotationComposer a) f,
  ) {
    final $$MemoryContributionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.memoryContributions,
          getReferencedColumn: (t) => t.memoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MemoryContributionsTableAnnotationComposer(
                $db: $db,
                $table: $db.memoryContributions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> projectMemoriesRefs<T extends Object>(
    Expression<T> Function($$ProjectMemoriesTableAnnotationComposer a) f,
  ) {
    final $$ProjectMemoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectMemories,
      getReferencedColumn: (t) => t.memoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectMemoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectMemories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TranslationMemoriesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $TranslationMemoriesTable,
          TranslationMemory,
          $$TranslationMemoriesTableFilterComposer,
          $$TranslationMemoriesTableOrderingComposer,
          $$TranslationMemoriesTableAnnotationComposer,
          $$TranslationMemoriesTableCreateCompanionBuilder,
          $$TranslationMemoriesTableUpdateCompanionBuilder,
          (TranslationMemory, $$TranslationMemoriesTableReferences),
          TranslationMemory,
          PrefetchHooks Function({
            bool memoryEntriesRefs,
            bool memoryContributionsRefs,
            bool projectMemoriesRefs,
          })
        > {
  $$TranslationMemoriesTableTableManager(
    _$KotobaDatabase db,
    $TranslationMemoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TranslationMemoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TranslationMemoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TranslationMemoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> sourceLanguage = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TranslationMemoriesCompanion(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String sourceLanguage,
                required String targetLanguage,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TranslationMemoriesCompanion.insert(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TranslationMemoriesTable, TranslationMemory>(
                    table,
                  ),
                  $$TranslationMemoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                memoryEntriesRefs = false,
                memoryContributionsRefs = false,
                projectMemoriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (memoryEntriesRefs) db.memoryEntries,
                    if (memoryContributionsRefs) db.memoryContributions,
                    if (projectMemoriesRefs) db.projectMemories,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (memoryEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          TranslationMemory,
                          $TranslationMemoriesTable,
                          MemoryEntry,
                          $MemoryEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TranslationMemoriesTableReferences
                              ._memoryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TranslationMemoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).memoryEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'memory_id',
                          typedResults: items,
                        ),
                      if (memoryContributionsRefs)
                        await $_getPrefetchedDataByColumns<
                          TranslationMemory,
                          $TranslationMemoriesTable,
                          MemoryContribution,
                          $MemoryContributionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TranslationMemoriesTableReferences
                              ._memoryContributionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TranslationMemoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).memoryContributionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'memory_id',
                          typedResults: items,
                        ),
                      if (projectMemoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          TranslationMemory,
                          $TranslationMemoriesTable,
                          ProjectMemory,
                          $ProjectMemoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TranslationMemoriesTableReferences
                              ._projectMemoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TranslationMemoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).projectMemoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'memory_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TranslationMemoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $TranslationMemoriesTable,
      TranslationMemory,
      $$TranslationMemoriesTableFilterComposer,
      $$TranslationMemoriesTableOrderingComposer,
      $$TranslationMemoriesTableAnnotationComposer,
      $$TranslationMemoriesTableCreateCompanionBuilder,
      $$TranslationMemoriesTableUpdateCompanionBuilder,
      (TranslationMemory, $$TranslationMemoriesTableReferences),
      TranslationMemory,
      PrefetchHooks Function({
        bool memoryEntriesRefs,
        bool memoryContributionsRefs,
        bool projectMemoriesRefs,
      })
    >;
typedef $$MemoryEntriesTableCreateCompanionBuilder =
    MemoryEntriesCompanion Function({
      required String id,
      required String memoryId,
      required String sourceText,
      required String normalizedSource,
      required String targetText,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$MemoryEntriesTableUpdateCompanionBuilder =
    MemoryEntriesCompanion Function({
      Value<String> id,
      Value<String> memoryId,
      Value<String> sourceText,
      Value<String> normalizedSource,
      Value<String> targetText,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$MemoryEntriesTableReferences
    extends BaseReferences<_$KotobaDatabase, $MemoryEntriesTable, MemoryEntry> {
  $$MemoryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TranslationMemoriesTable _memoryIdTable(_$KotobaDatabase db) => db
      .translationMemories
      .createAlias('memory_entries__memory_id__translation_memories__id');

  $$TranslationMemoriesTableProcessedTableManager get memoryId {
    final $_column = $_itemColumn<String>('memory_id')!;

    final manager = $$TranslationMemoriesTableTableManager(
      $_db,
      $_db.translationMemories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MemoryContributionsTable,
    List<MemoryContribution>
  >
  _memoryContributionsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.memoryContributions,
        aliasName: 'memory_entries__id__memory_contributions__entry_id',
      );

  $$MemoryContributionsTableProcessedTableManager get memoryContributionsRefs {
    final manager = $$MemoryContributionsTableTableManager(
      $_db,
      $_db.memoryContributions,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _memoryContributionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MemoryEntriesTableFilterComposer
    extends Composer<_$KotobaDatabase, $MemoryEntriesTable> {
  $$MemoryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedSource => $composableBuilder(
    column: $table.normalizedSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetText => $composableBuilder(
    column: $table.targetText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TranslationMemoriesTableFilterComposer get memoryId {
    final $$TranslationMemoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memoryId,
      referencedTable: $db.translationMemories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranslationMemoriesTableFilterComposer(
            $db: $db,
            $table: $db.translationMemories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> memoryContributionsRefs(
    Expression<bool> Function($$MemoryContributionsTableFilterComposer f) f,
  ) {
    final $$MemoryContributionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memoryContributions,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryContributionsTableFilterComposer(
            $db: $db,
            $table: $db.memoryContributions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MemoryEntriesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $MemoryEntriesTable> {
  $$MemoryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedSource => $composableBuilder(
    column: $table.normalizedSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetText => $composableBuilder(
    column: $table.targetText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TranslationMemoriesTableOrderingComposer get memoryId {
    final $$TranslationMemoriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.memoryId,
          referencedTable: $db.translationMemories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationMemoriesTableOrderingComposer(
                $db: $db,
                $table: $db.translationMemories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MemoryEntriesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $MemoryEntriesTable> {
  $$MemoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalizedSource => $composableBuilder(
    column: $table.normalizedSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetText => $composableBuilder(
    column: $table.targetText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$TranslationMemoriesTableAnnotationComposer get memoryId {
    final $$TranslationMemoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.memoryId,
          referencedTable: $db.translationMemories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationMemoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.translationMemories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> memoryContributionsRefs<T extends Object>(
    Expression<T> Function($$MemoryContributionsTableAnnotationComposer a) f,
  ) {
    final $$MemoryContributionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.memoryContributions,
          getReferencedColumn: (t) => t.entryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MemoryContributionsTableAnnotationComposer(
                $db: $db,
                $table: $db.memoryContributions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MemoryEntriesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $MemoryEntriesTable,
          MemoryEntry,
          $$MemoryEntriesTableFilterComposer,
          $$MemoryEntriesTableOrderingComposer,
          $$MemoryEntriesTableAnnotationComposer,
          $$MemoryEntriesTableCreateCompanionBuilder,
          $$MemoryEntriesTableUpdateCompanionBuilder,
          (MemoryEntry, $$MemoryEntriesTableReferences),
          MemoryEntry,
          PrefetchHooks Function({bool memoryId, bool memoryContributionsRefs})
        > {
  $$MemoryEntriesTableTableManager(
    _$KotobaDatabase db,
    $MemoryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MemoryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MemoryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MemoryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> memoryId = const Value.absent(),
                Value<String> sourceText = const Value.absent(),
                Value<String> normalizedSource = const Value.absent(),
                Value<String> targetText = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemoryEntriesCompanion(
                id: id,
                memoryId: memoryId,
                sourceText: sourceText,
                normalizedSource: normalizedSource,
                targetText: targetText,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String memoryId,
                required String sourceText,
                required String normalizedSource,
                required String targetText,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => MemoryEntriesCompanion.insert(
                id: id,
                memoryId: memoryId,
                sourceText: sourceText,
                normalizedSource: normalizedSource,
                targetText: targetText,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MemoryEntriesTable, MemoryEntry>(table),
                  $$MemoryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({memoryId = false, memoryContributionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (memoryContributionsRefs) db.memoryContributions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (memoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.memoryId,
                                    referencedTable:
                                        $$MemoryEntriesTableReferences
                                            ._memoryIdTable(db),
                                    referencedColumn:
                                        $$MemoryEntriesTableReferences
                                            ._memoryIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (memoryContributionsRefs)
                        await $_getPrefetchedDataByColumns<
                          MemoryEntry,
                          $MemoryEntriesTable,
                          MemoryContribution,
                          $MemoryContributionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MemoryEntriesTableReferences
                              ._memoryContributionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MemoryEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).memoryContributionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MemoryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $MemoryEntriesTable,
      MemoryEntry,
      $$MemoryEntriesTableFilterComposer,
      $$MemoryEntriesTableOrderingComposer,
      $$MemoryEntriesTableAnnotationComposer,
      $$MemoryEntriesTableCreateCompanionBuilder,
      $$MemoryEntriesTableUpdateCompanionBuilder,
      (MemoryEntry, $$MemoryEntriesTableReferences),
      MemoryEntry,
      PrefetchHooks Function({bool memoryId, bool memoryContributionsRefs})
    >;
typedef $$MemoryContributionsTableCreateCompanionBuilder =
    MemoryContributionsCompanion Function({
      required String id,
      required String memoryId,
      Value<String?> segmentId,
      required String entryId,
      required String sourceSnapshot,
      required String targetSnapshot,
      Value<bool> isCurrent,
      required int contributedAt,
      Value<int?> supersededAt,
      Value<int> rowid,
    });
typedef $$MemoryContributionsTableUpdateCompanionBuilder =
    MemoryContributionsCompanion Function({
      Value<String> id,
      Value<String> memoryId,
      Value<String?> segmentId,
      Value<String> entryId,
      Value<String> sourceSnapshot,
      Value<String> targetSnapshot,
      Value<bool> isCurrent,
      Value<int> contributedAt,
      Value<int?> supersededAt,
      Value<int> rowid,
    });

final class $$MemoryContributionsTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $MemoryContributionsTable,
          MemoryContribution
        > {
  $$MemoryContributionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TranslationMemoriesTable _memoryIdTable(_$KotobaDatabase db) => db
      .translationMemories
      .createAlias('memory_contributions__memory_id__translation_memories__id');

  $$TranslationMemoriesTableProcessedTableManager get memoryId {
    final $_column = $_itemColumn<String>('memory_id')!;

    final manager = $$TranslationMemoriesTableTableManager(
      $_db,
      $_db.translationMemories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SegmentsTable _segmentIdTable(_$KotobaDatabase db) =>
      db.segments.createAlias('memory_contributions__segment_id__segments__id');

  $$SegmentsTableProcessedTableManager? get segmentId {
    final $_column = $_itemColumn<String>('segment_id');
    if ($_column == null) return null;
    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MemoryEntriesTable _entryIdTable(_$KotobaDatabase db) => db
      .memoryEntries
      .createAlias('memory_contributions__entry_id__memory_entries__id');

  $$MemoryEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$MemoryEntriesTableTableManager(
      $_db,
      $_db.memoryEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MemoryContributionsTableFilterComposer
    extends Composer<_$KotobaDatabase, $MemoryContributionsTable> {
  $$MemoryContributionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceSnapshot => $composableBuilder(
    column: $table.sourceSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetSnapshot => $composableBuilder(
    column: $table.targetSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contributedAt => $composableBuilder(
    column: $table.contributedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TranslationMemoriesTableFilterComposer get memoryId {
    final $$TranslationMemoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memoryId,
      referencedTable: $db.translationMemories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranslationMemoriesTableFilterComposer(
            $db: $db,
            $table: $db.translationMemories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SegmentsTableFilterComposer get segmentId {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MemoryEntriesTableFilterComposer get entryId {
    final $$MemoryEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.memoryEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryEntriesTableFilterComposer(
            $db: $db,
            $table: $db.memoryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MemoryContributionsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $MemoryContributionsTable> {
  $$MemoryContributionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceSnapshot => $composableBuilder(
    column: $table.sourceSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetSnapshot => $composableBuilder(
    column: $table.targetSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contributedAt => $composableBuilder(
    column: $table.contributedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TranslationMemoriesTableOrderingComposer get memoryId {
    final $$TranslationMemoriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.memoryId,
          referencedTable: $db.translationMemories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationMemoriesTableOrderingComposer(
                $db: $db,
                $table: $db.translationMemories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SegmentsTableOrderingComposer get segmentId {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MemoryEntriesTableOrderingComposer get entryId {
    final $$MemoryEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.memoryEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.memoryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MemoryContributionsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $MemoryContributionsTable> {
  $$MemoryContributionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceSnapshot => $composableBuilder(
    column: $table.sourceSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetSnapshot => $composableBuilder(
    column: $table.targetSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<int> get contributedAt => $composableBuilder(
    column: $table.contributedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => column,
  );

  $$TranslationMemoriesTableAnnotationComposer get memoryId {
    final $$TranslationMemoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.memoryId,
          referencedTable: $db.translationMemories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationMemoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.translationMemories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SegmentsTableAnnotationComposer get segmentId {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MemoryEntriesTableAnnotationComposer get entryId {
    final $$MemoryEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.memoryEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemoryEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.memoryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MemoryContributionsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $MemoryContributionsTable,
          MemoryContribution,
          $$MemoryContributionsTableFilterComposer,
          $$MemoryContributionsTableOrderingComposer,
          $$MemoryContributionsTableAnnotationComposer,
          $$MemoryContributionsTableCreateCompanionBuilder,
          $$MemoryContributionsTableUpdateCompanionBuilder,
          (MemoryContribution, $$MemoryContributionsTableReferences),
          MemoryContribution,
          PrefetchHooks Function({bool memoryId, bool segmentId, bool entryId})
        > {
  $$MemoryContributionsTableTableManager(
    _$KotobaDatabase db,
    $MemoryContributionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MemoryContributionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MemoryContributionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MemoryContributionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> memoryId = const Value.absent(),
                Value<String?> segmentId = const Value.absent(),
                Value<String> entryId = const Value.absent(),
                Value<String> sourceSnapshot = const Value.absent(),
                Value<String> targetSnapshot = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<int> contributedAt = const Value.absent(),
                Value<int?> supersededAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemoryContributionsCompanion(
                id: id,
                memoryId: memoryId,
                segmentId: segmentId,
                entryId: entryId,
                sourceSnapshot: sourceSnapshot,
                targetSnapshot: targetSnapshot,
                isCurrent: isCurrent,
                contributedAt: contributedAt,
                supersededAt: supersededAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String memoryId,
                Value<String?> segmentId = const Value.absent(),
                required String entryId,
                required String sourceSnapshot,
                required String targetSnapshot,
                Value<bool> isCurrent = const Value.absent(),
                required int contributedAt,
                Value<int?> supersededAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemoryContributionsCompanion.insert(
                id: id,
                memoryId: memoryId,
                segmentId: segmentId,
                entryId: entryId,
                sourceSnapshot: sourceSnapshot,
                targetSnapshot: targetSnapshot,
                isCurrent: isCurrent,
                contributedAt: contributedAt,
                supersededAt: supersededAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MemoryContributionsTable, MemoryContribution>(
                    table,
                  ),
                  $$MemoryContributionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({memoryId = false, segmentId = false, entryId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (memoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.memoryId,
                                    referencedTable:
                                        $$MemoryContributionsTableReferences
                                            ._memoryIdTable(db),
                                    referencedColumn:
                                        $$MemoryContributionsTableReferences
                                            ._memoryIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (segmentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.segmentId,
                                    referencedTable:
                                        $$MemoryContributionsTableReferences
                                            ._segmentIdTable(db),
                                    referencedColumn:
                                        $$MemoryContributionsTableReferences
                                            ._segmentIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (entryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.entryId,
                                    referencedTable:
                                        $$MemoryContributionsTableReferences
                                            ._entryIdTable(db),
                                    referencedColumn:
                                        $$MemoryContributionsTableReferences
                                            ._entryIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$MemoryContributionsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $MemoryContributionsTable,
      MemoryContribution,
      $$MemoryContributionsTableFilterComposer,
      $$MemoryContributionsTableOrderingComposer,
      $$MemoryContributionsTableAnnotationComposer,
      $$MemoryContributionsTableCreateCompanionBuilder,
      $$MemoryContributionsTableUpdateCompanionBuilder,
      (MemoryContribution, $$MemoryContributionsTableReferences),
      MemoryContribution,
      PrefetchHooks Function({bool memoryId, bool segmentId, bool entryId})
    >;
typedef $$ProjectMemoriesTableCreateCompanionBuilder =
    ProjectMemoriesCompanion Function({
      required String projectId,
      required String memoryId,
      Value<bool> enabled,
      required int priority,
      Value<int> rowid,
    });
typedef $$ProjectMemoriesTableUpdateCompanionBuilder =
    ProjectMemoriesCompanion Function({
      Value<String> projectId,
      Value<String> memoryId,
      Value<bool> enabled,
      Value<int> priority,
      Value<int> rowid,
    });

final class $$ProjectMemoriesTableReferences
    extends
        BaseReferences<_$KotobaDatabase, $ProjectMemoriesTable, ProjectMemory> {
  $$ProjectMemoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$KotobaDatabase db) =>
      db.projects.createAlias('project_memories__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TranslationMemoriesTable _memoryIdTable(_$KotobaDatabase db) => db
      .translationMemories
      .createAlias('project_memories__memory_id__translation_memories__id');

  $$TranslationMemoriesTableProcessedTableManager get memoryId {
    final $_column = $_itemColumn<String>('memory_id')!;

    final manager = $$TranslationMemoriesTableTableManager(
      $_db,
      $_db.translationMemories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectMemoriesTableFilterComposer
    extends Composer<_$KotobaDatabase, $ProjectMemoriesTable> {
  $$ProjectMemoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TranslationMemoriesTableFilterComposer get memoryId {
    final $$TranslationMemoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memoryId,
      referencedTable: $db.translationMemories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranslationMemoriesTableFilterComposer(
            $db: $db,
            $table: $db.translationMemories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectMemoriesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $ProjectMemoriesTable> {
  $$ProjectMemoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TranslationMemoriesTableOrderingComposer get memoryId {
    final $$TranslationMemoriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.memoryId,
          referencedTable: $db.translationMemories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationMemoriesTableOrderingComposer(
                $db: $db,
                $table: $db.translationMemories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProjectMemoriesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $ProjectMemoriesTable> {
  $$ProjectMemoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TranslationMemoriesTableAnnotationComposer get memoryId {
    final $$TranslationMemoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.memoryId,
          referencedTable: $db.translationMemories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationMemoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.translationMemories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProjectMemoriesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $ProjectMemoriesTable,
          ProjectMemory,
          $$ProjectMemoriesTableFilterComposer,
          $$ProjectMemoriesTableOrderingComposer,
          $$ProjectMemoriesTableAnnotationComposer,
          $$ProjectMemoriesTableCreateCompanionBuilder,
          $$ProjectMemoriesTableUpdateCompanionBuilder,
          (ProjectMemory, $$ProjectMemoriesTableReferences),
          ProjectMemory,
          PrefetchHooks Function({bool projectId, bool memoryId})
        > {
  $$ProjectMemoriesTableTableManager(
    _$KotobaDatabase db,
    $ProjectMemoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectMemoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectMemoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectMemoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> projectId = const Value.absent(),
                Value<String> memoryId = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectMemoriesCompanion(
                projectId: projectId,
                memoryId: memoryId,
                enabled: enabled,
                priority: priority,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String projectId,
                required String memoryId,
                Value<bool> enabled = const Value.absent(),
                required int priority,
                Value<int> rowid = const Value.absent(),
              }) => ProjectMemoriesCompanion.insert(
                projectId: projectId,
                memoryId: memoryId,
                enabled: enabled,
                priority: priority,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectMemoriesTable, ProjectMemory>(table),
                  $$ProjectMemoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false, memoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.projectId,
                                referencedTable:
                                    $$ProjectMemoriesTableReferences
                                        ._projectIdTable(db),
                                referencedColumn:
                                    $$ProjectMemoriesTableReferences
                                        ._projectIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (memoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.memoryId,
                                referencedTable:
                                    $$ProjectMemoriesTableReferences
                                        ._memoryIdTable(db),
                                referencedColumn:
                                    $$ProjectMemoriesTableReferences
                                        ._memoryIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectMemoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $ProjectMemoriesTable,
      ProjectMemory,
      $$ProjectMemoriesTableFilterComposer,
      $$ProjectMemoriesTableOrderingComposer,
      $$ProjectMemoriesTableAnnotationComposer,
      $$ProjectMemoriesTableCreateCompanionBuilder,
      $$ProjectMemoriesTableUpdateCompanionBuilder,
      (ProjectMemory, $$ProjectMemoriesTableReferences),
      ProjectMemory,
      PrefetchHooks Function({bool projectId, bool memoryId})
    >;
typedef $$MediaAssetsTableCreateCompanionBuilder =
    MediaAssetsCompanion Function({
      required String id,
      required String projectId,
      Value<String?> documentId,
      required String originalName,
      required String storageName,
      required String sha256,
      required String mediaType,
      Value<String> sourceKind,
      required int pageIndex,
      required int width,
      required int height,
      Value<String?> embeddedText,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$MediaAssetsTableUpdateCompanionBuilder =
    MediaAssetsCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String?> documentId,
      Value<String> originalName,
      Value<String> storageName,
      Value<String> sha256,
      Value<String> mediaType,
      Value<String> sourceKind,
      Value<int> pageIndex,
      Value<int> width,
      Value<int> height,
      Value<String?> embeddedText,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$MediaAssetsTableReferences
    extends BaseReferences<_$KotobaDatabase, $MediaAssetsTable, MediaAsset> {
  $$MediaAssetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$KotobaDatabase db) =>
      db.projects.createAlias('media_assets__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DocumentsTable _documentIdTable(_$KotobaDatabase db) =>
      db.documents.createAlias('media_assets__document_id__documents__id');

  $$DocumentsTableProcessedTableManager? get documentId {
    final $_column = $_itemColumn<String>('document_id');
    if ($_column == null) return null;
    final manager = $$DocumentsTableTableManager(
      $_db,
      $_db.documents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$VisualRegionsTable, List<VisualRegion>>
  _visualRegionsRefsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.visualRegions,
    aliasName: 'media_assets__id__visual_regions__asset_id',
  );

  $$VisualRegionsTableProcessedTableManager get visualRegionsRefs {
    final manager = $$VisualRegionsTableTableManager(
      $_db,
      $_db.visualRegions,
    ).filter((f) => f.assetId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_visualRegionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MediaAssetsTableFilterComposer
    extends Composer<_$KotobaDatabase, $MediaAssetsTable> {
  $$MediaAssetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storageName => $composableBuilder(
    column: $table.storageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceKind => $composableBuilder(
    column: $table.sourceKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pageIndex => $composableBuilder(
    column: $table.pageIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get embeddedText => $composableBuilder(
    column: $table.embeddedText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DocumentsTableFilterComposer get documentId {
    final $$DocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableFilterComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> visualRegionsRefs(
    Expression<bool> Function($$VisualRegionsTableFilterComposer f) f,
  ) {
    final $$VisualRegionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.visualRegions,
      getReferencedColumn: (t) => t.assetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualRegionsTableFilterComposer(
            $db: $db,
            $table: $db.visualRegions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MediaAssetsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $MediaAssetsTable> {
  $$MediaAssetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storageName => $composableBuilder(
    column: $table.storageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceKind => $composableBuilder(
    column: $table.sourceKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pageIndex => $composableBuilder(
    column: $table.pageIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get embeddedText => $composableBuilder(
    column: $table.embeddedText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DocumentsTableOrderingComposer get documentId {
    final $$DocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAssetsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $MediaAssetsTable> {
  $$MediaAssetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storageName => $composableBuilder(
    column: $table.storageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<String> get sourceKind => $composableBuilder(
    column: $table.sourceKind,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pageIndex =>
      $composableBuilder(column: $table.pageIndex, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<String> get embeddedText => $composableBuilder(
    column: $table.embeddedText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DocumentsTableAnnotationComposer get documentId {
    final $$DocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> visualRegionsRefs<T extends Object>(
    Expression<T> Function($$VisualRegionsTableAnnotationComposer a) f,
  ) {
    final $$VisualRegionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.visualRegions,
      getReferencedColumn: (t) => t.assetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualRegionsTableAnnotationComposer(
            $db: $db,
            $table: $db.visualRegions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MediaAssetsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $MediaAssetsTable,
          MediaAsset,
          $$MediaAssetsTableFilterComposer,
          $$MediaAssetsTableOrderingComposer,
          $$MediaAssetsTableAnnotationComposer,
          $$MediaAssetsTableCreateCompanionBuilder,
          $$MediaAssetsTableUpdateCompanionBuilder,
          (MediaAsset, $$MediaAssetsTableReferences),
          MediaAsset,
          PrefetchHooks Function({
            bool projectId,
            bool documentId,
            bool visualRegionsRefs,
          })
        > {
  $$MediaAssetsTableTableManager(_$KotobaDatabase db, $MediaAssetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaAssetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaAssetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaAssetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String?> documentId = const Value.absent(),
                Value<String> originalName = const Value.absent(),
                Value<String> storageName = const Value.absent(),
                Value<String> sha256 = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<String> sourceKind = const Value.absent(),
                Value<int> pageIndex = const Value.absent(),
                Value<int> width = const Value.absent(),
                Value<int> height = const Value.absent(),
                Value<String?> embeddedText = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaAssetsCompanion(
                id: id,
                projectId: projectId,
                documentId: documentId,
                originalName: originalName,
                storageName: storageName,
                sha256: sha256,
                mediaType: mediaType,
                sourceKind: sourceKind,
                pageIndex: pageIndex,
                width: width,
                height: height,
                embeddedText: embeddedText,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                Value<String?> documentId = const Value.absent(),
                required String originalName,
                required String storageName,
                required String sha256,
                required String mediaType,
                Value<String> sourceKind = const Value.absent(),
                required int pageIndex,
                required int width,
                required int height,
                Value<String?> embeddedText = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => MediaAssetsCompanion.insert(
                id: id,
                projectId: projectId,
                documentId: documentId,
                originalName: originalName,
                storageName: storageName,
                sha256: sha256,
                mediaType: mediaType,
                sourceKind: sourceKind,
                pageIndex: pageIndex,
                width: width,
                height: height,
                embeddedText: embeddedText,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaAssetsTable, MediaAsset>(table),
                  $$MediaAssetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                projectId = false,
                documentId = false,
                visualRegionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (visualRegionsRefs) db.visualRegions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (projectId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.projectId,
                                    referencedTable:
                                        $$MediaAssetsTableReferences
                                            ._projectIdTable(db),
                                    referencedColumn:
                                        $$MediaAssetsTableReferences
                                            ._projectIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (documentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.documentId,
                                    referencedTable:
                                        $$MediaAssetsTableReferences
                                            ._documentIdTable(db),
                                    referencedColumn:
                                        $$MediaAssetsTableReferences
                                            ._documentIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (visualRegionsRefs)
                        await $_getPrefetchedDataByColumns<
                          MediaAsset,
                          $MediaAssetsTable,
                          VisualRegion,
                          $VisualRegionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MediaAssetsTableReferences
                              ._visualRegionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MediaAssetsTableReferences(
                                db,
                                table,
                                p0,
                              ).visualRegionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'asset_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MediaAssetsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $MediaAssetsTable,
      MediaAsset,
      $$MediaAssetsTableFilterComposer,
      $$MediaAssetsTableOrderingComposer,
      $$MediaAssetsTableAnnotationComposer,
      $$MediaAssetsTableCreateCompanionBuilder,
      $$MediaAssetsTableUpdateCompanionBuilder,
      (MediaAsset, $$MediaAssetsTableReferences),
      MediaAsset,
      PrefetchHooks Function({
        bool projectId,
        bool documentId,
        bool visualRegionsRefs,
      })
    >;
typedef $$VisualRegionsTableCreateCompanionBuilder =
    VisualRegionsCompanion Function({
      required String id,
      required String assetId,
      Value<String?> name,
      required double left,
      required double top,
      required double width,
      required double height,
      Value<String?> polygon,
      required int position,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$VisualRegionsTableUpdateCompanionBuilder =
    VisualRegionsCompanion Function({
      Value<String> id,
      Value<String> assetId,
      Value<String?> name,
      Value<double> left,
      Value<double> top,
      Value<double> width,
      Value<double> height,
      Value<String?> polygon,
      Value<int> position,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$VisualRegionsTableReferences
    extends
        BaseReferences<_$KotobaDatabase, $VisualRegionsTable, VisualRegion> {
  $$VisualRegionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MediaAssetsTable _assetIdTable(_$KotobaDatabase db) =>
      db.mediaAssets.createAlias('visual_regions__asset_id__media_assets__id');

  $$MediaAssetsTableProcessedTableManager get assetId {
    final $_column = $_itemColumn<String>('asset_id')!;

    final manager = $$MediaAssetsTableTableManager(
      $_db,
      $_db.mediaAssets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SegmentVisualLinksTable, List<SegmentVisualLink>>
  _segmentVisualLinksRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.segmentVisualLinks,
        aliasName: 'visual_regions__id__segment_visual_links__region_id',
      );

  $$SegmentVisualLinksTableProcessedTableManager get segmentVisualLinksRefs {
    final manager = $$SegmentVisualLinksTableTableManager(
      $_db,
      $_db.segmentVisualLinks,
    ).filter((f) => f.regionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _segmentVisualLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VisualRegionsTableFilterComposer
    extends Composer<_$KotobaDatabase, $VisualRegionsTable> {
  $$VisualRegionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get left => $composableBuilder(
    column: $table.left,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get top => $composableBuilder(
    column: $table.top,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get polygon => $composableBuilder(
    column: $table.polygon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MediaAssetsTableFilterComposer get assetId {
    final $$MediaAssetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assetId,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> segmentVisualLinksRefs(
    Expression<bool> Function($$SegmentVisualLinksTableFilterComposer f) f,
  ) {
    final $$SegmentVisualLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segmentVisualLinks,
      getReferencedColumn: (t) => t.regionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentVisualLinksTableFilterComposer(
            $db: $db,
            $table: $db.segmentVisualLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VisualRegionsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $VisualRegionsTable> {
  $$VisualRegionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get left => $composableBuilder(
    column: $table.left,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get top => $composableBuilder(
    column: $table.top,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get polygon => $composableBuilder(
    column: $table.polygon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MediaAssetsTableOrderingComposer get assetId {
    final $$MediaAssetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assetId,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableOrderingComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VisualRegionsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $VisualRegionsTable> {
  $$VisualRegionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get left =>
      $composableBuilder(column: $table.left, builder: (column) => column);

  GeneratedColumn<double> get top =>
      $composableBuilder(column: $table.top, builder: (column) => column);

  GeneratedColumn<double> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<double> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<String> get polygon =>
      $composableBuilder(column: $table.polygon, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$MediaAssetsTableAnnotationComposer get assetId {
    final $$MediaAssetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assetId,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> segmentVisualLinksRefs<T extends Object>(
    Expression<T> Function($$SegmentVisualLinksTableAnnotationComposer a) f,
  ) {
    final $$SegmentVisualLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.segmentVisualLinks,
          getReferencedColumn: (t) => t.regionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SegmentVisualLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.segmentVisualLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VisualRegionsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $VisualRegionsTable,
          VisualRegion,
          $$VisualRegionsTableFilterComposer,
          $$VisualRegionsTableOrderingComposer,
          $$VisualRegionsTableAnnotationComposer,
          $$VisualRegionsTableCreateCompanionBuilder,
          $$VisualRegionsTableUpdateCompanionBuilder,
          (VisualRegion, $$VisualRegionsTableReferences),
          VisualRegion,
          PrefetchHooks Function({bool assetId, bool segmentVisualLinksRefs})
        > {
  $$VisualRegionsTableTableManager(
    _$KotobaDatabase db,
    $VisualRegionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisualRegionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisualRegionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisualRegionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> assetId = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<double> left = const Value.absent(),
                Value<double> top = const Value.absent(),
                Value<double> width = const Value.absent(),
                Value<double> height = const Value.absent(),
                Value<String?> polygon = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VisualRegionsCompanion(
                id: id,
                assetId: assetId,
                name: name,
                left: left,
                top: top,
                width: width,
                height: height,
                polygon: polygon,
                position: position,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String assetId,
                Value<String?> name = const Value.absent(),
                required double left,
                required double top,
                required double width,
                required double height,
                Value<String?> polygon = const Value.absent(),
                required int position,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => VisualRegionsCompanion.insert(
                id: id,
                assetId: assetId,
                name: name,
                left: left,
                top: top,
                width: width,
                height: height,
                polygon: polygon,
                position: position,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VisualRegionsTable, VisualRegion>(table),
                  $$VisualRegionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({assetId = false, segmentVisualLinksRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (segmentVisualLinksRefs) db.segmentVisualLinks,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (assetId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.assetId,
                                    referencedTable:
                                        $$VisualRegionsTableReferences
                                            ._assetIdTable(db),
                                    referencedColumn:
                                        $$VisualRegionsTableReferences
                                            ._assetIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (segmentVisualLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          VisualRegion,
                          $VisualRegionsTable,
                          SegmentVisualLink,
                          $SegmentVisualLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$VisualRegionsTableReferences
                              ._segmentVisualLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VisualRegionsTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentVisualLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'region_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VisualRegionsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $VisualRegionsTable,
      VisualRegion,
      $$VisualRegionsTableFilterComposer,
      $$VisualRegionsTableOrderingComposer,
      $$VisualRegionsTableAnnotationComposer,
      $$VisualRegionsTableCreateCompanionBuilder,
      $$VisualRegionsTableUpdateCompanionBuilder,
      (VisualRegion, $$VisualRegionsTableReferences),
      VisualRegion,
      PrefetchHooks Function({bool assetId, bool segmentVisualLinksRefs})
    >;
typedef $$SegmentVisualLinksTableCreateCompanionBuilder =
    SegmentVisualLinksCompanion Function({
      required String segmentId,
      required String regionId,
      required int position,
      Value<int> rowid,
    });
typedef $$SegmentVisualLinksTableUpdateCompanionBuilder =
    SegmentVisualLinksCompanion Function({
      Value<String> segmentId,
      Value<String> regionId,
      Value<int> position,
      Value<int> rowid,
    });

final class $$SegmentVisualLinksTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $SegmentVisualLinksTable,
          SegmentVisualLink
        > {
  $$SegmentVisualLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SegmentsTable _segmentIdTable(_$KotobaDatabase db) =>
      db.segments.createAlias('segment_visual_links__segment_id__segments__id');

  $$SegmentsTableProcessedTableManager get segmentId {
    final $_column = $_itemColumn<String>('segment_id')!;

    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VisualRegionsTable _regionIdTable(_$KotobaDatabase db) => db
      .visualRegions
      .createAlias('segment_visual_links__region_id__visual_regions__id');

  $$VisualRegionsTableProcessedTableManager get regionId {
    final $_column = $_itemColumn<String>('region_id')!;

    final manager = $$VisualRegionsTableTableManager(
      $_db,
      $_db.visualRegions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_regionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SegmentVisualLinksTableFilterComposer
    extends Composer<_$KotobaDatabase, $SegmentVisualLinksTable> {
  $$SegmentVisualLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$SegmentsTableFilterComposer get segmentId {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VisualRegionsTableFilterComposer get regionId {
    final $$VisualRegionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.regionId,
      referencedTable: $db.visualRegions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualRegionsTableFilterComposer(
            $db: $db,
            $table: $db.visualRegions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentVisualLinksTableOrderingComposer
    extends Composer<_$KotobaDatabase, $SegmentVisualLinksTable> {
  $$SegmentVisualLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$SegmentsTableOrderingComposer get segmentId {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VisualRegionsTableOrderingComposer get regionId {
    final $$VisualRegionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.regionId,
      referencedTable: $db.visualRegions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualRegionsTableOrderingComposer(
            $db: $db,
            $table: $db.visualRegions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentVisualLinksTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $SegmentVisualLinksTable> {
  $$SegmentVisualLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$SegmentsTableAnnotationComposer get segmentId {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VisualRegionsTableAnnotationComposer get regionId {
    final $$VisualRegionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.regionId,
      referencedTable: $db.visualRegions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualRegionsTableAnnotationComposer(
            $db: $db,
            $table: $db.visualRegions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentVisualLinksTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $SegmentVisualLinksTable,
          SegmentVisualLink,
          $$SegmentVisualLinksTableFilterComposer,
          $$SegmentVisualLinksTableOrderingComposer,
          $$SegmentVisualLinksTableAnnotationComposer,
          $$SegmentVisualLinksTableCreateCompanionBuilder,
          $$SegmentVisualLinksTableUpdateCompanionBuilder,
          (SegmentVisualLink, $$SegmentVisualLinksTableReferences),
          SegmentVisualLink,
          PrefetchHooks Function({bool segmentId, bool regionId})
        > {
  $$SegmentVisualLinksTableTableManager(
    _$KotobaDatabase db,
    $SegmentVisualLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SegmentVisualLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SegmentVisualLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SegmentVisualLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> segmentId = const Value.absent(),
                Value<String> regionId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SegmentVisualLinksCompanion(
                segmentId: segmentId,
                regionId: regionId,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String segmentId,
                required String regionId,
                required int position,
                Value<int> rowid = const Value.absent(),
              }) => SegmentVisualLinksCompanion.insert(
                segmentId: segmentId,
                regionId: regionId,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SegmentVisualLinksTable, SegmentVisualLink>(
                    table,
                  ),
                  $$SegmentVisualLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({segmentId = false, regionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (segmentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.segmentId,
                                referencedTable:
                                    $$SegmentVisualLinksTableReferences
                                        ._segmentIdTable(db),
                                referencedColumn:
                                    $$SegmentVisualLinksTableReferences
                                        ._segmentIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (regionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.regionId,
                                referencedTable:
                                    $$SegmentVisualLinksTableReferences
                                        ._regionIdTable(db),
                                referencedColumn:
                                    $$SegmentVisualLinksTableReferences
                                        ._regionIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SegmentVisualLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $SegmentVisualLinksTable,
      SegmentVisualLink,
      $$SegmentVisualLinksTableFilterComposer,
      $$SegmentVisualLinksTableOrderingComposer,
      $$SegmentVisualLinksTableAnnotationComposer,
      $$SegmentVisualLinksTableCreateCompanionBuilder,
      $$SegmentVisualLinksTableUpdateCompanionBuilder,
      (SegmentVisualLink, $$SegmentVisualLinksTableReferences),
      SegmentVisualLink,
      PrefetchHooks Function({bool segmentId, bool regionId})
    >;
typedef $$NarrativeCollectionsTableCreateCompanionBuilder =
    NarrativeCollectionsCompanion Function({
      required String id,
      required String name,
      required String sourceLanguage,
      required String targetLanguage,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$NarrativeCollectionsTableUpdateCompanionBuilder =
    NarrativeCollectionsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> sourceLanguage,
      Value<String> targetLanguage,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$NarrativeCollectionsTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $NarrativeCollectionsTable,
          NarrativeCollection
        > {
  $$NarrativeCollectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$CharactersTable, List<Character>>
  _charactersRefsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.characters,
    aliasName: 'narrative_collections__id__characters__collection_id',
  );

  $$CharactersTableProcessedTableManager get charactersRefs {
    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.collectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_charactersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ProjectNarrativeCollectionsTable,
    List<ProjectNarrativeCollection>
  >
  _projectNarrativeCollectionsRefsTable(
    _$KotobaDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.projectNarrativeCollections,
    aliasName:
        'narrative_collections__id__project_narrative_collections__collection_id',
  );

  $$ProjectNarrativeCollectionsTableProcessedTableManager
  get projectNarrativeCollectionsRefs {
    final manager = $$ProjectNarrativeCollectionsTableTableManager(
      $_db,
      $_db.projectNarrativeCollections,
    ).filter((f) => f.collectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectNarrativeCollectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CharacterRelationsTable, List<CharacterRelation>>
  _characterRelationsRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.characterRelations,
        aliasName:
            'narrative_collections__id__character_relations__collection_id',
      );

  $$CharacterRelationsTableProcessedTableManager get characterRelationsRefs {
    final manager = $$CharacterRelationsTableTableManager(
      $_db,
      $_db.characterRelations,
    ).filter((f) => f.collectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _characterRelationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NarrativeCollectionsTableFilterComposer
    extends Composer<_$KotobaDatabase, $NarrativeCollectionsTable> {
  $$NarrativeCollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> charactersRefs(
    Expression<bool> Function($$CharactersTableFilterComposer f) f,
  ) {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectNarrativeCollectionsRefs(
    Expression<bool> Function(
      $$ProjectNarrativeCollectionsTableFilterComposer f,
    )
    f,
  ) {
    final $$ProjectNarrativeCollectionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectNarrativeCollections,
          getReferencedColumn: (t) => t.collectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectNarrativeCollectionsTableFilterComposer(
                $db: $db,
                $table: $db.projectNarrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> characterRelationsRefs(
    Expression<bool> Function($$CharacterRelationsTableFilterComposer f) f,
  ) {
    final $$CharacterRelationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterRelations,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterRelationsTableFilterComposer(
            $db: $db,
            $table: $db.characterRelations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NarrativeCollectionsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $NarrativeCollectionsTable> {
  $$NarrativeCollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NarrativeCollectionsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $NarrativeCollectionsTable> {
  $$NarrativeCollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sourceLanguage => $composableBuilder(
    column: $table.sourceLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> charactersRefs<T extends Object>(
    Expression<T> Function($$CharactersTableAnnotationComposer a) f,
  ) {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectNarrativeCollectionsRefs<T extends Object>(
    Expression<T> Function(
      $$ProjectNarrativeCollectionsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ProjectNarrativeCollectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectNarrativeCollections,
          getReferencedColumn: (t) => t.collectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectNarrativeCollectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.projectNarrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> characterRelationsRefs<T extends Object>(
    Expression<T> Function($$CharacterRelationsTableAnnotationComposer a) f,
  ) {
    final $$CharacterRelationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.characterRelations,
          getReferencedColumn: (t) => t.collectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CharacterRelationsTableAnnotationComposer(
                $db: $db,
                $table: $db.characterRelations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$NarrativeCollectionsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $NarrativeCollectionsTable,
          NarrativeCollection,
          $$NarrativeCollectionsTableFilterComposer,
          $$NarrativeCollectionsTableOrderingComposer,
          $$NarrativeCollectionsTableAnnotationComposer,
          $$NarrativeCollectionsTableCreateCompanionBuilder,
          $$NarrativeCollectionsTableUpdateCompanionBuilder,
          (NarrativeCollection, $$NarrativeCollectionsTableReferences),
          NarrativeCollection,
          PrefetchHooks Function({
            bool charactersRefs,
            bool projectNarrativeCollectionsRefs,
            bool characterRelationsRefs,
          })
        > {
  $$NarrativeCollectionsTableTableManager(
    _$KotobaDatabase db,
    $NarrativeCollectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NarrativeCollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NarrativeCollectionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NarrativeCollectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> sourceLanguage = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NarrativeCollectionsCompanion(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String sourceLanguage,
                required String targetLanguage,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => NarrativeCollectionsCompanion.insert(
                id: id,
                name: name,
                sourceLanguage: sourceLanguage,
                targetLanguage: targetLanguage,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NarrativeCollectionsTable, NarrativeCollection>(
                    table,
                  ),
                  $$NarrativeCollectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                charactersRefs = false,
                projectNarrativeCollectionsRefs = false,
                characterRelationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (charactersRefs) db.characters,
                    if (projectNarrativeCollectionsRefs)
                      db.projectNarrativeCollections,
                    if (characterRelationsRefs) db.characterRelations,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (charactersRefs)
                        await $_getPrefetchedDataByColumns<
                          NarrativeCollection,
                          $NarrativeCollectionsTable,
                          Character,
                          $CharactersTable
                        >(
                          currentTable: table,
                          referencedTable: $$NarrativeCollectionsTableReferences
                              ._charactersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NarrativeCollectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).charactersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'collection_id',
                          typedResults: items,
                        ),
                      if (projectNarrativeCollectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          NarrativeCollection,
                          $NarrativeCollectionsTable,
                          ProjectNarrativeCollection,
                          $ProjectNarrativeCollectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NarrativeCollectionsTableReferences
                              ._projectNarrativeCollectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NarrativeCollectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectNarrativeCollectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'collection_id',
                          typedResults: items,
                        ),
                      if (characterRelationsRefs)
                        await $_getPrefetchedDataByColumns<
                          NarrativeCollection,
                          $NarrativeCollectionsTable,
                          CharacterRelation,
                          $CharacterRelationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NarrativeCollectionsTableReferences
                              ._characterRelationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NarrativeCollectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).characterRelationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'collection_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$NarrativeCollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $NarrativeCollectionsTable,
      NarrativeCollection,
      $$NarrativeCollectionsTableFilterComposer,
      $$NarrativeCollectionsTableOrderingComposer,
      $$NarrativeCollectionsTableAnnotationComposer,
      $$NarrativeCollectionsTableCreateCompanionBuilder,
      $$NarrativeCollectionsTableUpdateCompanionBuilder,
      (NarrativeCollection, $$NarrativeCollectionsTableReferences),
      NarrativeCollection,
      PrefetchHooks Function({
        bool charactersRefs,
        bool projectNarrativeCollectionsRefs,
        bool characterRelationsRefs,
      })
    >;
typedef $$CharactersTableCreateCompanionBuilder =
    CharactersCompanion Function({
      required String id,
      required String collectionId,
      required String name,
      Value<String?> description,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$CharactersTableUpdateCompanionBuilder =
    CharactersCompanion Function({
      Value<String> id,
      Value<String> collectionId,
      Value<String> name,
      Value<String?> description,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$CharactersTableReferences
    extends BaseReferences<_$KotobaDatabase, $CharactersTable, Character> {
  $$CharactersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $NarrativeCollectionsTable _collectionIdTable(_$KotobaDatabase db) =>
      db.narrativeCollections.createAlias(
        'characters__collection_id__narrative_collections__id',
      );

  $$NarrativeCollectionsTableProcessedTableManager get collectionId {
    final $_column = $_itemColumn<String>('collection_id')!;

    final manager = $$NarrativeCollectionsTableTableManager(
      $_db,
      $_db.narrativeCollections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SegmentCharactersTable, List<SegmentCharacter>>
  _segmentCharactersRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.segmentCharacters,
        aliasName: 'characters__id__segment_characters__character_id',
      );

  $$SegmentCharactersTableProcessedTableManager get segmentCharactersRefs {
    final manager = $$SegmentCharactersTableTableManager(
      $_db,
      $_db.segmentCharacters,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _segmentCharactersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CharacterAliasesTable, List<CharacterAliase>>
  _characterAliasesRefsTable(_$KotobaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.characterAliases,
        aliasName: 'characters__id__character_aliases__character_id',
      );

  $$CharacterAliasesTableProcessedTableManager get characterAliasesRefs {
    final manager = $$CharacterAliasesTableTableManager(
      $_db,
      $_db.characterAliases,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _characterAliasesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CharacterRelationsTable, List<CharacterRelation>>
  _outgoingRelationsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.characterRelations,
    aliasName: 'characters__id__character_relations__from_character_id',
  );

  $$CharacterRelationsTableProcessedTableManager get outgoingRelations {
    final manager =
        $$CharacterRelationsTableTableManager(
          $_db,
          $_db.characterRelations,
        ).filter(
          (f) => f.fromCharacterId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_outgoingRelationsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CharacterRelationsTable, List<CharacterRelation>>
  _incomingRelationsTable(_$KotobaDatabase db) => MultiTypedResultKey.fromTable(
    db.characterRelations,
    aliasName: 'characters__id__character_relations__to_character_id',
  );

  $$CharacterRelationsTableProcessedTableManager get incomingRelations {
    final manager = $$CharacterRelationsTableTableManager(
      $_db,
      $_db.characterRelations,
    ).filter((f) => f.toCharacterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_incomingRelationsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CharactersTableFilterComposer
    extends Composer<_$KotobaDatabase, $CharactersTable> {
  $$CharactersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$NarrativeCollectionsTableFilterComposer get collectionId {
    final $$NarrativeCollectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.narrativeCollections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NarrativeCollectionsTableFilterComposer(
            $db: $db,
            $table: $db.narrativeCollections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> segmentCharactersRefs(
    Expression<bool> Function($$SegmentCharactersTableFilterComposer f) f,
  ) {
    final $$SegmentCharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segmentCharacters,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentCharactersTableFilterComposer(
            $db: $db,
            $table: $db.segmentCharacters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> characterAliasesRefs(
    Expression<bool> Function($$CharacterAliasesTableFilterComposer f) f,
  ) {
    final $$CharacterAliasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterAliases,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterAliasesTableFilterComposer(
            $db: $db,
            $table: $db.characterAliases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> outgoingRelations(
    Expression<bool> Function($$CharacterRelationsTableFilterComposer f) f,
  ) {
    final $$CharacterRelationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterRelations,
      getReferencedColumn: (t) => t.fromCharacterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterRelationsTableFilterComposer(
            $db: $db,
            $table: $db.characterRelations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> incomingRelations(
    Expression<bool> Function($$CharacterRelationsTableFilterComposer f) f,
  ) {
    final $$CharacterRelationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterRelations,
      getReferencedColumn: (t) => t.toCharacterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterRelationsTableFilterComposer(
            $db: $db,
            $table: $db.characterRelations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CharactersTableOrderingComposer
    extends Composer<_$KotobaDatabase, $CharactersTable> {
  $$CharactersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$NarrativeCollectionsTableOrderingComposer get collectionId {
    final $$NarrativeCollectionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.collectionId,
          referencedTable: $db.narrativeCollections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NarrativeCollectionsTableOrderingComposer(
                $db: $db,
                $table: $db.narrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CharactersTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $CharactersTable> {
  $$CharactersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$NarrativeCollectionsTableAnnotationComposer get collectionId {
    final $$NarrativeCollectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.collectionId,
          referencedTable: $db.narrativeCollections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NarrativeCollectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.narrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> segmentCharactersRefs<T extends Object>(
    Expression<T> Function($$SegmentCharactersTableAnnotationComposer a) f,
  ) {
    final $$SegmentCharactersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.segmentCharacters,
          getReferencedColumn: (t) => t.characterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SegmentCharactersTableAnnotationComposer(
                $db: $db,
                $table: $db.segmentCharacters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> characterAliasesRefs<T extends Object>(
    Expression<T> Function($$CharacterAliasesTableAnnotationComposer a) f,
  ) {
    final $$CharacterAliasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterAliases,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterAliasesTableAnnotationComposer(
            $db: $db,
            $table: $db.characterAliases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> outgoingRelations<T extends Object>(
    Expression<T> Function($$CharacterRelationsTableAnnotationComposer a) f,
  ) {
    final $$CharacterRelationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.characterRelations,
          getReferencedColumn: (t) => t.fromCharacterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CharacterRelationsTableAnnotationComposer(
                $db: $db,
                $table: $db.characterRelations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> incomingRelations<T extends Object>(
    Expression<T> Function($$CharacterRelationsTableAnnotationComposer a) f,
  ) {
    final $$CharacterRelationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.characterRelations,
          getReferencedColumn: (t) => t.toCharacterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CharacterRelationsTableAnnotationComposer(
                $db: $db,
                $table: $db.characterRelations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CharactersTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $CharactersTable,
          Character,
          $$CharactersTableFilterComposer,
          $$CharactersTableOrderingComposer,
          $$CharactersTableAnnotationComposer,
          $$CharactersTableCreateCompanionBuilder,
          $$CharactersTableUpdateCompanionBuilder,
          (Character, $$CharactersTableReferences),
          Character,
          PrefetchHooks Function({
            bool collectionId,
            bool segmentCharactersRefs,
            bool characterAliasesRefs,
            bool outgoingRelations,
            bool incomingRelations,
          })
        > {
  $$CharactersTableTableManager(_$KotobaDatabase db, $CharactersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharactersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharactersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharactersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> collectionId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharactersCompanion(
                id: id,
                collectionId: collectionId,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String collectionId,
                required String name,
                Value<String?> description = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CharactersCompanion.insert(
                id: id,
                collectionId: collectionId,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharactersTable, Character>(table),
                  $$CharactersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                collectionId = false,
                segmentCharactersRefs = false,
                characterAliasesRefs = false,
                outgoingRelations = false,
                incomingRelations = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (segmentCharactersRefs) db.segmentCharacters,
                    if (characterAliasesRefs) db.characterAliases,
                    if (outgoingRelations) db.characterRelations,
                    if (incomingRelations) db.characterRelations,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (collectionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.collectionId,
                                    referencedTable: $$CharactersTableReferences
                                        ._collectionIdTable(db),
                                    referencedColumn:
                                        $$CharactersTableReferences
                                            ._collectionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (segmentCharactersRefs)
                        await $_getPrefetchedDataByColumns<
                          Character,
                          $CharactersTable,
                          SegmentCharacter,
                          $SegmentCharactersTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._segmentCharactersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentCharactersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'character_id',
                          typedResults: items,
                        ),
                      if (characterAliasesRefs)
                        await $_getPrefetchedDataByColumns<
                          Character,
                          $CharactersTable,
                          CharacterAliase,
                          $CharacterAliasesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._characterAliasesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).characterAliasesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'character_id',
                          typedResults: items,
                        ),
                      if (outgoingRelations)
                        await $_getPrefetchedDataByColumns<
                          Character,
                          $CharactersTable,
                          CharacterRelation,
                          $CharacterRelationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._outgoingRelationsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).outgoingRelations,
                          currentColumn: 'id',
                          referencedColumn: 'from_character_id',
                          typedResults: items,
                        ),
                      if (incomingRelations)
                        await $_getPrefetchedDataByColumns<
                          Character,
                          $CharactersTable,
                          CharacterRelation,
                          $CharacterRelationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._incomingRelationsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).incomingRelations,
                          currentColumn: 'id',
                          referencedColumn: 'to_character_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CharactersTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $CharactersTable,
      Character,
      $$CharactersTableFilterComposer,
      $$CharactersTableOrderingComposer,
      $$CharactersTableAnnotationComposer,
      $$CharactersTableCreateCompanionBuilder,
      $$CharactersTableUpdateCompanionBuilder,
      (Character, $$CharactersTableReferences),
      Character,
      PrefetchHooks Function({
        bool collectionId,
        bool segmentCharactersRefs,
        bool characterAliasesRefs,
        bool outgoingRelations,
        bool incomingRelations,
      })
    >;
typedef $$SegmentCharactersTableCreateCompanionBuilder =
    SegmentCharactersCompanion Function({
      required String segmentId,
      required String characterId,
      Value<int> rowid,
    });
typedef $$SegmentCharactersTableUpdateCompanionBuilder =
    SegmentCharactersCompanion Function({
      Value<String> segmentId,
      Value<String> characterId,
      Value<int> rowid,
    });

final class $$SegmentCharactersTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $SegmentCharactersTable,
          SegmentCharacter
        > {
  $$SegmentCharactersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SegmentsTable _segmentIdTable(_$KotobaDatabase db) =>
      db.segments.createAlias('segment_characters__segment_id__segments__id');

  $$SegmentsTableProcessedTableManager get segmentId {
    final $_column = $_itemColumn<String>('segment_id')!;

    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _characterIdTable(_$KotobaDatabase db) => db
      .characters
      .createAlias('segment_characters__character_id__characters__id');

  $$CharactersTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<String>('character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SegmentCharactersTableFilterComposer
    extends Composer<_$KotobaDatabase, $SegmentCharactersTable> {
  $$SegmentCharactersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SegmentsTableFilterComposer get segmentId {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableFilterComposer get characterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentCharactersTableOrderingComposer
    extends Composer<_$KotobaDatabase, $SegmentCharactersTable> {
  $$SegmentCharactersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SegmentsTableOrderingComposer get segmentId {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableOrderingComposer get characterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentCharactersTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $SegmentCharactersTable> {
  $$SegmentCharactersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SegmentsTableAnnotationComposer get segmentId {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableAnnotationComposer get characterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentCharactersTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $SegmentCharactersTable,
          SegmentCharacter,
          $$SegmentCharactersTableFilterComposer,
          $$SegmentCharactersTableOrderingComposer,
          $$SegmentCharactersTableAnnotationComposer,
          $$SegmentCharactersTableCreateCompanionBuilder,
          $$SegmentCharactersTableUpdateCompanionBuilder,
          (SegmentCharacter, $$SegmentCharactersTableReferences),
          SegmentCharacter,
          PrefetchHooks Function({bool segmentId, bool characterId})
        > {
  $$SegmentCharactersTableTableManager(
    _$KotobaDatabase db,
    $SegmentCharactersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SegmentCharactersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SegmentCharactersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SegmentCharactersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> segmentId = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SegmentCharactersCompanion(
                segmentId: segmentId,
                characterId: characterId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String segmentId,
                required String characterId,
                Value<int> rowid = const Value.absent(),
              }) => SegmentCharactersCompanion.insert(
                segmentId: segmentId,
                characterId: characterId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SegmentCharactersTable, SegmentCharacter>(table),
                  $$SegmentCharactersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({segmentId = false, characterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (segmentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.segmentId,
                                referencedTable:
                                    $$SegmentCharactersTableReferences
                                        ._segmentIdTable(db),
                                referencedColumn:
                                    $$SegmentCharactersTableReferences
                                        ._segmentIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (characterId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.characterId,
                                referencedTable:
                                    $$SegmentCharactersTableReferences
                                        ._characterIdTable(db),
                                referencedColumn:
                                    $$SegmentCharactersTableReferences
                                        ._characterIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SegmentCharactersTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $SegmentCharactersTable,
      SegmentCharacter,
      $$SegmentCharactersTableFilterComposer,
      $$SegmentCharactersTableOrderingComposer,
      $$SegmentCharactersTableAnnotationComposer,
      $$SegmentCharactersTableCreateCompanionBuilder,
      $$SegmentCharactersTableUpdateCompanionBuilder,
      (SegmentCharacter, $$SegmentCharactersTableReferences),
      SegmentCharacter,
      PrefetchHooks Function({bool segmentId, bool characterId})
    >;
typedef $$SegmentProposalsTableCreateCompanionBuilder =
    SegmentProposalsCompanion Function({
      required String id,
      required String segmentId,
      required String proposalText,
      Value<String?> author,
      Value<String> state,
      required int createdAt,
      Value<int?> acceptedAt,
      Value<int> rowid,
    });
typedef $$SegmentProposalsTableUpdateCompanionBuilder =
    SegmentProposalsCompanion Function({
      Value<String> id,
      Value<String> segmentId,
      Value<String> proposalText,
      Value<String?> author,
      Value<String> state,
      Value<int> createdAt,
      Value<int?> acceptedAt,
      Value<int> rowid,
    });

final class $$SegmentProposalsTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $SegmentProposalsTable,
          SegmentProposal
        > {
  $$SegmentProposalsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SegmentsTable _segmentIdTable(_$KotobaDatabase db) =>
      db.segments.createAlias('segment_proposals__segment_id__segments__id');

  $$SegmentsTableProcessedTableManager get segmentId {
    final $_column = $_itemColumn<String>('segment_id')!;

    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SegmentProposalsTableFilterComposer
    extends Composer<_$KotobaDatabase, $SegmentProposalsTable> {
  $$SegmentProposalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proposalText => $composableBuilder(
    column: $table.proposalText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get acceptedAt => $composableBuilder(
    column: $table.acceptedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SegmentsTableFilterComposer get segmentId {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentProposalsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $SegmentProposalsTable> {
  $$SegmentProposalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proposalText => $composableBuilder(
    column: $table.proposalText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get acceptedAt => $composableBuilder(
    column: $table.acceptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SegmentsTableOrderingComposer get segmentId {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentProposalsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $SegmentProposalsTable> {
  $$SegmentProposalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get proposalText => $composableBuilder(
    column: $table.proposalText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get acceptedAt => $composableBuilder(
    column: $table.acceptedAt,
    builder: (column) => column,
  );

  $$SegmentsTableAnnotationComposer get segmentId {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentProposalsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $SegmentProposalsTable,
          SegmentProposal,
          $$SegmentProposalsTableFilterComposer,
          $$SegmentProposalsTableOrderingComposer,
          $$SegmentProposalsTableAnnotationComposer,
          $$SegmentProposalsTableCreateCompanionBuilder,
          $$SegmentProposalsTableUpdateCompanionBuilder,
          (SegmentProposal, $$SegmentProposalsTableReferences),
          SegmentProposal,
          PrefetchHooks Function({bool segmentId})
        > {
  $$SegmentProposalsTableTableManager(
    _$KotobaDatabase db,
    $SegmentProposalsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SegmentProposalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SegmentProposalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SegmentProposalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> segmentId = const Value.absent(),
                Value<String> proposalText = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int?> acceptedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SegmentProposalsCompanion(
                id: id,
                segmentId: segmentId,
                proposalText: proposalText,
                author: author,
                state: state,
                createdAt: createdAt,
                acceptedAt: acceptedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String segmentId,
                required String proposalText,
                Value<String?> author = const Value.absent(),
                Value<String> state = const Value.absent(),
                required int createdAt,
                Value<int?> acceptedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SegmentProposalsCompanion.insert(
                id: id,
                segmentId: segmentId,
                proposalText: proposalText,
                author: author,
                state: state,
                createdAt: createdAt,
                acceptedAt: acceptedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SegmentProposalsTable, SegmentProposal>(table),
                  $$SegmentProposalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({segmentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (segmentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.segmentId,
                                referencedTable:
                                    $$SegmentProposalsTableReferences
                                        ._segmentIdTable(db),
                                referencedColumn:
                                    $$SegmentProposalsTableReferences
                                        ._segmentIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SegmentProposalsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $SegmentProposalsTable,
      SegmentProposal,
      $$SegmentProposalsTableFilterComposer,
      $$SegmentProposalsTableOrderingComposer,
      $$SegmentProposalsTableAnnotationComposer,
      $$SegmentProposalsTableCreateCompanionBuilder,
      $$SegmentProposalsTableUpdateCompanionBuilder,
      (SegmentProposal, $$SegmentProposalsTableReferences),
      SegmentProposal,
      PrefetchHooks Function({bool segmentId})
    >;
typedef $$ProjectNarrativeCollectionsTableCreateCompanionBuilder =
    ProjectNarrativeCollectionsCompanion Function({
      required String projectId,
      required String collectionId,
      required int priority,
      Value<int> rowid,
    });
typedef $$ProjectNarrativeCollectionsTableUpdateCompanionBuilder =
    ProjectNarrativeCollectionsCompanion Function({
      Value<String> projectId,
      Value<String> collectionId,
      Value<int> priority,
      Value<int> rowid,
    });

final class $$ProjectNarrativeCollectionsTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $ProjectNarrativeCollectionsTable,
          ProjectNarrativeCollection
        > {
  $$ProjectNarrativeCollectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$KotobaDatabase db) => db.projects
      .createAlias('project_narrative_collections__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NarrativeCollectionsTable _collectionIdTable(
    _$KotobaDatabase db,
  ) => db.narrativeCollections.createAlias(
    'project_narrative_collections__collection_id__narrative_collections__id',
  );

  $$NarrativeCollectionsTableProcessedTableManager get collectionId {
    final $_column = $_itemColumn<String>('collection_id')!;

    final manager = $$NarrativeCollectionsTableTableManager(
      $_db,
      $_db.narrativeCollections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectNarrativeCollectionsTableFilterComposer
    extends Composer<_$KotobaDatabase, $ProjectNarrativeCollectionsTable> {
  $$ProjectNarrativeCollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NarrativeCollectionsTableFilterComposer get collectionId {
    final $$NarrativeCollectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.narrativeCollections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NarrativeCollectionsTableFilterComposer(
            $db: $db,
            $table: $db.narrativeCollections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectNarrativeCollectionsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $ProjectNarrativeCollectionsTable> {
  $$ProjectNarrativeCollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NarrativeCollectionsTableOrderingComposer get collectionId {
    final $$NarrativeCollectionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.collectionId,
          referencedTable: $db.narrativeCollections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NarrativeCollectionsTableOrderingComposer(
                $db: $db,
                $table: $db.narrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProjectNarrativeCollectionsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $ProjectNarrativeCollectionsTable> {
  $$ProjectNarrativeCollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NarrativeCollectionsTableAnnotationComposer get collectionId {
    final $$NarrativeCollectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.collectionId,
          referencedTable: $db.narrativeCollections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NarrativeCollectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.narrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProjectNarrativeCollectionsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $ProjectNarrativeCollectionsTable,
          ProjectNarrativeCollection,
          $$ProjectNarrativeCollectionsTableFilterComposer,
          $$ProjectNarrativeCollectionsTableOrderingComposer,
          $$ProjectNarrativeCollectionsTableAnnotationComposer,
          $$ProjectNarrativeCollectionsTableCreateCompanionBuilder,
          $$ProjectNarrativeCollectionsTableUpdateCompanionBuilder,
          (
            ProjectNarrativeCollection,
            $$ProjectNarrativeCollectionsTableReferences,
          ),
          ProjectNarrativeCollection,
          PrefetchHooks Function({bool projectId, bool collectionId})
        > {
  $$ProjectNarrativeCollectionsTableTableManager(
    _$KotobaDatabase db,
    $ProjectNarrativeCollectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectNarrativeCollectionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ProjectNarrativeCollectionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProjectNarrativeCollectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> projectId = const Value.absent(),
                Value<String> collectionId = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectNarrativeCollectionsCompanion(
                projectId: projectId,
                collectionId: collectionId,
                priority: priority,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String projectId,
                required String collectionId,
                required int priority,
                Value<int> rowid = const Value.absent(),
              }) => ProjectNarrativeCollectionsCompanion.insert(
                projectId: projectId,
                collectionId: collectionId,
                priority: priority,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ProjectNarrativeCollectionsTable,
                    ProjectNarrativeCollection
                  >(table),
                  $$ProjectNarrativeCollectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false, collectionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.projectId,
                                referencedTable:
                                    $$ProjectNarrativeCollectionsTableReferences
                                        ._projectIdTable(db),
                                referencedColumn:
                                    $$ProjectNarrativeCollectionsTableReferences
                                        ._projectIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (collectionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.collectionId,
                                referencedTable:
                                    $$ProjectNarrativeCollectionsTableReferences
                                        ._collectionIdTable(db),
                                referencedColumn:
                                    $$ProjectNarrativeCollectionsTableReferences
                                        ._collectionIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectNarrativeCollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $ProjectNarrativeCollectionsTable,
      ProjectNarrativeCollection,
      $$ProjectNarrativeCollectionsTableFilterComposer,
      $$ProjectNarrativeCollectionsTableOrderingComposer,
      $$ProjectNarrativeCollectionsTableAnnotationComposer,
      $$ProjectNarrativeCollectionsTableCreateCompanionBuilder,
      $$ProjectNarrativeCollectionsTableUpdateCompanionBuilder,
      (
        ProjectNarrativeCollection,
        $$ProjectNarrativeCollectionsTableReferences,
      ),
      ProjectNarrativeCollection,
      PrefetchHooks Function({bool projectId, bool collectionId})
    >;
typedef $$CharacterAliasesTableCreateCompanionBuilder =
    CharacterAliasesCompanion Function({
      required String id,
      required String characterId,
      required String alias,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$CharacterAliasesTableUpdateCompanionBuilder =
    CharacterAliasesCompanion Function({
      Value<String> id,
      Value<String> characterId,
      Value<String> alias,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$CharacterAliasesTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $CharacterAliasesTable,
          CharacterAliase
        > {
  $$CharacterAliasesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CharactersTable _characterIdTable(_$KotobaDatabase db) => db
      .characters
      .createAlias('character_aliases__character_id__characters__id');

  $$CharactersTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<String>('character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CharacterAliasesTableFilterComposer
    extends Composer<_$KotobaDatabase, $CharacterAliasesTable> {
  $$CharacterAliasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alias => $composableBuilder(
    column: $table.alias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CharactersTableFilterComposer get characterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterAliasesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $CharacterAliasesTable> {
  $$CharacterAliasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alias => $composableBuilder(
    column: $table.alias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharactersTableOrderingComposer get characterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterAliasesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $CharacterAliasesTable> {
  $$CharacterAliasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get alias =>
      $composableBuilder(column: $table.alias, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CharactersTableAnnotationComposer get characterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterAliasesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $CharacterAliasesTable,
          CharacterAliase,
          $$CharacterAliasesTableFilterComposer,
          $$CharacterAliasesTableOrderingComposer,
          $$CharacterAliasesTableAnnotationComposer,
          $$CharacterAliasesTableCreateCompanionBuilder,
          $$CharacterAliasesTableUpdateCompanionBuilder,
          (CharacterAliase, $$CharacterAliasesTableReferences),
          CharacterAliase,
          PrefetchHooks Function({bool characterId})
        > {
  $$CharacterAliasesTableTableManager(
    _$KotobaDatabase db,
    $CharacterAliasesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterAliasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterAliasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterAliasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<String> alias = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharacterAliasesCompanion(
                id: id,
                characterId: characterId,
                alias: alias,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String characterId,
                required String alias,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CharacterAliasesCompanion.insert(
                id: id,
                characterId: characterId,
                alias: alias,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharacterAliasesTable, CharacterAliase>(table),
                  $$CharacterAliasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({characterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (characterId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.characterId,
                                referencedTable:
                                    $$CharacterAliasesTableReferences
                                        ._characterIdTable(db),
                                referencedColumn:
                                    $$CharacterAliasesTableReferences
                                        ._characterIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CharacterAliasesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $CharacterAliasesTable,
      CharacterAliase,
      $$CharacterAliasesTableFilterComposer,
      $$CharacterAliasesTableOrderingComposer,
      $$CharacterAliasesTableAnnotationComposer,
      $$CharacterAliasesTableCreateCompanionBuilder,
      $$CharacterAliasesTableUpdateCompanionBuilder,
      (CharacterAliase, $$CharacterAliasesTableReferences),
      CharacterAliase,
      PrefetchHooks Function({bool characterId})
    >;
typedef $$CharacterRelationsTableCreateCompanionBuilder =
    CharacterRelationsCompanion Function({
      required String id,
      required String collectionId,
      required String fromCharacterId,
      required String toCharacterId,
      required String relationType,
      Value<String?> note,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$CharacterRelationsTableUpdateCompanionBuilder =
    CharacterRelationsCompanion Function({
      Value<String> id,
      Value<String> collectionId,
      Value<String> fromCharacterId,
      Value<String> toCharacterId,
      Value<String> relationType,
      Value<String?> note,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$CharacterRelationsTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $CharacterRelationsTable,
          CharacterRelation
        > {
  $$CharacterRelationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $NarrativeCollectionsTable _collectionIdTable(_$KotobaDatabase db) =>
      db.narrativeCollections.createAlias(
        'character_relations__collection_id__narrative_collections__id',
      );

  $$NarrativeCollectionsTableProcessedTableManager get collectionId {
    final $_column = $_itemColumn<String>('collection_id')!;

    final manager = $$NarrativeCollectionsTableTableManager(
      $_db,
      $_db.narrativeCollections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _fromCharacterIdTable(_$KotobaDatabase db) => db
      .characters
      .createAlias('character_relations__from_character_id__characters__id');

  $$CharactersTableProcessedTableManager get fromCharacterId {
    final $_column = $_itemColumn<String>('from_character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fromCharacterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _toCharacterIdTable(_$KotobaDatabase db) => db
      .characters
      .createAlias('character_relations__to_character_id__characters__id');

  $$CharactersTableProcessedTableManager get toCharacterId {
    final $_column = $_itemColumn<String>('to_character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_toCharacterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CharacterRelationsTableFilterComposer
    extends Composer<_$KotobaDatabase, $CharacterRelationsTable> {
  $$CharacterRelationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relationType => $composableBuilder(
    column: $table.relationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$NarrativeCollectionsTableFilterComposer get collectionId {
    final $$NarrativeCollectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.narrativeCollections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NarrativeCollectionsTableFilterComposer(
            $db: $db,
            $table: $db.narrativeCollections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableFilterComposer get fromCharacterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fromCharacterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableFilterComposer get toCharacterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.toCharacterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterRelationsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $CharacterRelationsTable> {
  $$CharacterRelationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relationType => $composableBuilder(
    column: $table.relationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$NarrativeCollectionsTableOrderingComposer get collectionId {
    final $$NarrativeCollectionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.collectionId,
          referencedTable: $db.narrativeCollections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NarrativeCollectionsTableOrderingComposer(
                $db: $db,
                $table: $db.narrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$CharactersTableOrderingComposer get fromCharacterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fromCharacterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableOrderingComposer get toCharacterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.toCharacterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterRelationsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $CharacterRelationsTable> {
  $$CharacterRelationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get relationType => $composableBuilder(
    column: $table.relationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$NarrativeCollectionsTableAnnotationComposer get collectionId {
    final $$NarrativeCollectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.collectionId,
          referencedTable: $db.narrativeCollections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NarrativeCollectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.narrativeCollections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$CharactersTableAnnotationComposer get fromCharacterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fromCharacterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableAnnotationComposer get toCharacterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.toCharacterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterRelationsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $CharacterRelationsTable,
          CharacterRelation,
          $$CharacterRelationsTableFilterComposer,
          $$CharacterRelationsTableOrderingComposer,
          $$CharacterRelationsTableAnnotationComposer,
          $$CharacterRelationsTableCreateCompanionBuilder,
          $$CharacterRelationsTableUpdateCompanionBuilder,
          (CharacterRelation, $$CharacterRelationsTableReferences),
          CharacterRelation,
          PrefetchHooks Function({
            bool collectionId,
            bool fromCharacterId,
            bool toCharacterId,
          })
        > {
  $$CharacterRelationsTableTableManager(
    _$KotobaDatabase db,
    $CharacterRelationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterRelationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterRelationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterRelationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> collectionId = const Value.absent(),
                Value<String> fromCharacterId = const Value.absent(),
                Value<String> toCharacterId = const Value.absent(),
                Value<String> relationType = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharacterRelationsCompanion(
                id: id,
                collectionId: collectionId,
                fromCharacterId: fromCharacterId,
                toCharacterId: toCharacterId,
                relationType: relationType,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String collectionId,
                required String fromCharacterId,
                required String toCharacterId,
                required String relationType,
                Value<String?> note = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CharacterRelationsCompanion.insert(
                id: id,
                collectionId: collectionId,
                fromCharacterId: fromCharacterId,
                toCharacterId: toCharacterId,
                relationType: relationType,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharacterRelationsTable, CharacterRelation>(
                    table,
                  ),
                  $$CharacterRelationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                collectionId = false,
                fromCharacterId = false,
                toCharacterId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (collectionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.collectionId,
                                    referencedTable:
                                        $$CharacterRelationsTableReferences
                                            ._collectionIdTable(db),
                                    referencedColumn:
                                        $$CharacterRelationsTableReferences
                                            ._collectionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (fromCharacterId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.fromCharacterId,
                                    referencedTable:
                                        $$CharacterRelationsTableReferences
                                            ._fromCharacterIdTable(db),
                                    referencedColumn:
                                        $$CharacterRelationsTableReferences
                                            ._fromCharacterIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (toCharacterId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.toCharacterId,
                                    referencedTable:
                                        $$CharacterRelationsTableReferences
                                            ._toCharacterIdTable(db),
                                    referencedColumn:
                                        $$CharacterRelationsTableReferences
                                            ._toCharacterIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$CharacterRelationsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $CharacterRelationsTable,
      CharacterRelation,
      $$CharacterRelationsTableFilterComposer,
      $$CharacterRelationsTableOrderingComposer,
      $$CharacterRelationsTableAnnotationComposer,
      $$CharacterRelationsTableCreateCompanionBuilder,
      $$CharacterRelationsTableUpdateCompanionBuilder,
      (CharacterRelation, $$CharacterRelationsTableReferences),
      CharacterRelation,
      PrefetchHooks Function({
        bool collectionId,
        bool fromCharacterId,
        bool toCharacterId,
      })
    >;
typedef $$ProjectNotesTableCreateCompanionBuilder =
    ProjectNotesCompanion Function({
      required String id,
      required String projectId,
      required String targetType,
      required String targetId,
      required String body,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ProjectNotesTableUpdateCompanionBuilder =
    ProjectNotesCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> targetType,
      Value<String> targetId,
      Value<String> body,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$ProjectNotesTableReferences
    extends BaseReferences<_$KotobaDatabase, $ProjectNotesTable, ProjectNote> {
  $$ProjectNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$KotobaDatabase db) =>
      db.projects.createAlias('project_notes__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectNotesTableFilterComposer
    extends Composer<_$KotobaDatabase, $ProjectNotesTable> {
  $$ProjectNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectNotesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $ProjectNotesTable> {
  $$ProjectNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectNotesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $ProjectNotesTable> {
  $$ProjectNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectNotesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $ProjectNotesTable,
          ProjectNote,
          $$ProjectNotesTableFilterComposer,
          $$ProjectNotesTableOrderingComposer,
          $$ProjectNotesTableAnnotationComposer,
          $$ProjectNotesTableCreateCompanionBuilder,
          $$ProjectNotesTableUpdateCompanionBuilder,
          (ProjectNote, $$ProjectNotesTableReferences),
          ProjectNote,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectNotesTableTableManager(_$KotobaDatabase db, $ProjectNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectNotesCompanion(
                id: id,
                projectId: projectId,
                targetType: targetType,
                targetId: targetId,
                body: body,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String targetType,
                required String targetId,
                required String body,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProjectNotesCompanion.insert(
                id: id,
                projectId: projectId,
                targetType: targetType,
                targetId: targetId,
                body: body,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectNotesTable, ProjectNote>(table),
                  $$ProjectNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.projectId,
                                referencedTable: $$ProjectNotesTableReferences
                                    ._projectIdTable(db),
                                referencedColumn: $$ProjectNotesTableReferences
                                    ._projectIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $ProjectNotesTable,
      ProjectNote,
      $$ProjectNotesTableFilterComposer,
      $$ProjectNotesTableOrderingComposer,
      $$ProjectNotesTableAnnotationComposer,
      $$ProjectNotesTableCreateCompanionBuilder,
      $$ProjectNotesTableUpdateCompanionBuilder,
      (ProjectNote, $$ProjectNotesTableReferences),
      ProjectNote,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$ProjectModulesTableCreateCompanionBuilder =
    ProjectModulesCompanion Function({
      required String projectId,
      required String moduleKey,
      Value<bool> enabled,
      Value<int> rowid,
    });
typedef $$ProjectModulesTableUpdateCompanionBuilder =
    ProjectModulesCompanion Function({
      Value<String> projectId,
      Value<String> moduleKey,
      Value<bool> enabled,
      Value<int> rowid,
    });

final class $$ProjectModulesTableReferences
    extends
        BaseReferences<_$KotobaDatabase, $ProjectModulesTable, ProjectModule> {
  $$ProjectModulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$KotobaDatabase db) =>
      db.projects.createAlias('project_modules__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectModulesTableFilterComposer
    extends Composer<_$KotobaDatabase, $ProjectModulesTable> {
  $$ProjectModulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get moduleKey => $composableBuilder(
    column: $table.moduleKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectModulesTableOrderingComposer
    extends Composer<_$KotobaDatabase, $ProjectModulesTable> {
  $$ProjectModulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get moduleKey => $composableBuilder(
    column: $table.moduleKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectModulesTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $ProjectModulesTable> {
  $$ProjectModulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get moduleKey =>
      $composableBuilder(column: $table.moduleKey, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectModulesTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $ProjectModulesTable,
          ProjectModule,
          $$ProjectModulesTableFilterComposer,
          $$ProjectModulesTableOrderingComposer,
          $$ProjectModulesTableAnnotationComposer,
          $$ProjectModulesTableCreateCompanionBuilder,
          $$ProjectModulesTableUpdateCompanionBuilder,
          (ProjectModule, $$ProjectModulesTableReferences),
          ProjectModule,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectModulesTableTableManager(
    _$KotobaDatabase db,
    $ProjectModulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectModulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectModulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectModulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> projectId = const Value.absent(),
                Value<String> moduleKey = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectModulesCompanion(
                projectId: projectId,
                moduleKey: moduleKey,
                enabled: enabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String projectId,
                required String moduleKey,
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectModulesCompanion.insert(
                projectId: projectId,
                moduleKey: moduleKey,
                enabled: enabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectModulesTable, ProjectModule>(table),
                  $$ProjectModulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.projectId,
                                referencedTable: $$ProjectModulesTableReferences
                                    ._projectIdTable(db),
                                referencedColumn:
                                    $$ProjectModulesTableReferences
                                        ._projectIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectModulesTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $ProjectModulesTable,
      ProjectModule,
      $$ProjectModulesTableFilterComposer,
      $$ProjectModulesTableOrderingComposer,
      $$ProjectModulesTableAnnotationComposer,
      $$ProjectModulesTableCreateCompanionBuilder,
      $$ProjectModulesTableUpdateCompanionBuilder,
      (ProjectModule, $$ProjectModulesTableReferences),
      ProjectModule,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$TranslationVersionsTableCreateCompanionBuilder =
    TranslationVersionsCompanion Function({
      required String id,
      required String segmentId,
      required int versionNumber,
      required String targetText,
      required int confirmedAt,
      Value<int> rowid,
    });
typedef $$TranslationVersionsTableUpdateCompanionBuilder =
    TranslationVersionsCompanion Function({
      Value<String> id,
      Value<String> segmentId,
      Value<int> versionNumber,
      Value<String> targetText,
      Value<int> confirmedAt,
      Value<int> rowid,
    });

final class $$TranslationVersionsTableReferences
    extends
        BaseReferences<
          _$KotobaDatabase,
          $TranslationVersionsTable,
          TranslationVersion
        > {
  $$TranslationVersionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SegmentsTable _segmentIdTable(_$KotobaDatabase db) =>
      db.segments.createAlias('translation_versions__segment_id__segments__id');

  $$SegmentsTableProcessedTableManager get segmentId {
    final $_column = $_itemColumn<String>('segment_id')!;

    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ReviewsTable, List<Review>> _reviewsRefsTable(
    _$KotobaDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.reviews,
    aliasName: 'translation_versions__id__reviews__version_id',
  );

  $$ReviewsTableProcessedTableManager get reviewsRefs {
    final manager = $$ReviewsTableTableManager(
      $_db,
      $_db.reviews,
    ).filter((f) => f.versionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reviewsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TranslationVersionsTableFilterComposer
    extends Composer<_$KotobaDatabase, $TranslationVersionsTable> {
  $$TranslationVersionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetText => $composableBuilder(
    column: $table.targetText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get confirmedAt => $composableBuilder(
    column: $table.confirmedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SegmentsTableFilterComposer get segmentId {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> reviewsRefs(
    Expression<bool> Function($$ReviewsTableFilterComposer f) f,
  ) {
    final $$ReviewsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviews,
      getReferencedColumn: (t) => t.versionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewsTableFilterComposer(
            $db: $db,
            $table: $db.reviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TranslationVersionsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $TranslationVersionsTable> {
  $$TranslationVersionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetText => $composableBuilder(
    column: $table.targetText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get confirmedAt => $composableBuilder(
    column: $table.confirmedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SegmentsTableOrderingComposer get segmentId {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TranslationVersionsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $TranslationVersionsTable> {
  $$TranslationVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetText => $composableBuilder(
    column: $table.targetText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get confirmedAt => $composableBuilder(
    column: $table.confirmedAt,
    builder: (column) => column,
  );

  $$SegmentsTableAnnotationComposer get segmentId {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segmentId,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> reviewsRefs<T extends Object>(
    Expression<T> Function($$ReviewsTableAnnotationComposer a) f,
  ) {
    final $$ReviewsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviews,
      getReferencedColumn: (t) => t.versionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewsTableAnnotationComposer(
            $db: $db,
            $table: $db.reviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TranslationVersionsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $TranslationVersionsTable,
          TranslationVersion,
          $$TranslationVersionsTableFilterComposer,
          $$TranslationVersionsTableOrderingComposer,
          $$TranslationVersionsTableAnnotationComposer,
          $$TranslationVersionsTableCreateCompanionBuilder,
          $$TranslationVersionsTableUpdateCompanionBuilder,
          (TranslationVersion, $$TranslationVersionsTableReferences),
          TranslationVersion,
          PrefetchHooks Function({bool segmentId, bool reviewsRefs})
        > {
  $$TranslationVersionsTableTableManager(
    _$KotobaDatabase db,
    $TranslationVersionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TranslationVersionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TranslationVersionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TranslationVersionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> segmentId = const Value.absent(),
                Value<int> versionNumber = const Value.absent(),
                Value<String> targetText = const Value.absent(),
                Value<int> confirmedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TranslationVersionsCompanion(
                id: id,
                segmentId: segmentId,
                versionNumber: versionNumber,
                targetText: targetText,
                confirmedAt: confirmedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String segmentId,
                required int versionNumber,
                required String targetText,
                required int confirmedAt,
                Value<int> rowid = const Value.absent(),
              }) => TranslationVersionsCompanion.insert(
                id: id,
                segmentId: segmentId,
                versionNumber: versionNumber,
                targetText: targetText,
                confirmedAt: confirmedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TranslationVersionsTable, TranslationVersion>(
                    table,
                  ),
                  $$TranslationVersionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({segmentId = false, reviewsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (reviewsRefs) db.reviews],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (segmentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.segmentId,
                                referencedTable:
                                    $$TranslationVersionsTableReferences
                                        ._segmentIdTable(db),
                                referencedColumn:
                                    $$TranslationVersionsTableReferences
                                        ._segmentIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reviewsRefs)
                    await $_getPrefetchedDataByColumns<
                      TranslationVersion,
                      $TranslationVersionsTable,
                      Review,
                      $ReviewsTable
                    >(
                      currentTable: table,
                      referencedTable: $$TranslationVersionsTableReferences
                          ._reviewsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TranslationVersionsTableReferences(
                            db,
                            table,
                            p0,
                          ).reviewsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'version_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TranslationVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $TranslationVersionsTable,
      TranslationVersion,
      $$TranslationVersionsTableFilterComposer,
      $$TranslationVersionsTableOrderingComposer,
      $$TranslationVersionsTableAnnotationComposer,
      $$TranslationVersionsTableCreateCompanionBuilder,
      $$TranslationVersionsTableUpdateCompanionBuilder,
      (TranslationVersion, $$TranslationVersionsTableReferences),
      TranslationVersion,
      PrefetchHooks Function({bool segmentId, bool reviewsRefs})
    >;
typedef $$ReviewsTableCreateCompanionBuilder =
    ReviewsCompanion Function({
      required String id,
      required String versionId,
      Value<String?> reviewer,
      Value<String?> note,
      required int reviewedAt,
      Value<int> rowid,
    });
typedef $$ReviewsTableUpdateCompanionBuilder =
    ReviewsCompanion Function({
      Value<String> id,
      Value<String> versionId,
      Value<String?> reviewer,
      Value<String?> note,
      Value<int> reviewedAt,
      Value<int> rowid,
    });

final class $$ReviewsTableReferences
    extends BaseReferences<_$KotobaDatabase, $ReviewsTable, Review> {
  $$ReviewsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TranslationVersionsTable _versionIdTable(_$KotobaDatabase db) => db
      .translationVersions
      .createAlias('reviews__version_id__translation_versions__id');

  $$TranslationVersionsTableProcessedTableManager get versionId {
    final $_column = $_itemColumn<String>('version_id')!;

    final manager = $$TranslationVersionsTableTableManager(
      $_db,
      $_db.translationVersions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_versionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReviewsTableFilterComposer
    extends Composer<_$KotobaDatabase, $ReviewsTable> {
  $$ReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewer => $composableBuilder(
    column: $table.reviewer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TranslationVersionsTableFilterComposer get versionId {
    final $$TranslationVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.versionId,
      referencedTable: $db.translationVersions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranslationVersionsTableFilterComposer(
            $db: $db,
            $table: $db.translationVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewsTableOrderingComposer
    extends Composer<_$KotobaDatabase, $ReviewsTable> {
  $$ReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewer => $composableBuilder(
    column: $table.reviewer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TranslationVersionsTableOrderingComposer get versionId {
    final $$TranslationVersionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.versionId,
          referencedTable: $db.translationVersions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationVersionsTableOrderingComposer(
                $db: $db,
                $table: $db.translationVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ReviewsTableAnnotationComposer
    extends Composer<_$KotobaDatabase, $ReviewsTable> {
  $$ReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reviewer =>
      $composableBuilder(column: $table.reviewer, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );

  $$TranslationVersionsTableAnnotationComposer get versionId {
    final $$TranslationVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.versionId,
          referencedTable: $db.translationVersions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranslationVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.translationVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ReviewsTableTableManager
    extends
        RootTableManager<
          _$KotobaDatabase,
          $ReviewsTable,
          Review,
          $$ReviewsTableFilterComposer,
          $$ReviewsTableOrderingComposer,
          $$ReviewsTableAnnotationComposer,
          $$ReviewsTableCreateCompanionBuilder,
          $$ReviewsTableUpdateCompanionBuilder,
          (Review, $$ReviewsTableReferences),
          Review,
          PrefetchHooks Function({bool versionId})
        > {
  $$ReviewsTableTableManager(_$KotobaDatabase db, $ReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> versionId = const Value.absent(),
                Value<String?> reviewer = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> reviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReviewsCompanion(
                id: id,
                versionId: versionId,
                reviewer: reviewer,
                note: note,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String versionId,
                Value<String?> reviewer = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required int reviewedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReviewsCompanion.insert(
                id: id,
                versionId: versionId,
                reviewer: reviewer,
                note: note,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReviewsTable, Review>(table),
                  $$ReviewsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({versionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (versionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.versionId,
                                referencedTable: $$ReviewsTableReferences
                                    ._versionIdTable(db),
                                referencedColumn: $$ReviewsTableReferences
                                    ._versionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$KotobaDatabase,
      $ReviewsTable,
      Review,
      $$ReviewsTableFilterComposer,
      $$ReviewsTableOrderingComposer,
      $$ReviewsTableAnnotationComposer,
      $$ReviewsTableCreateCompanionBuilder,
      $$ReviewsTableUpdateCompanionBuilder,
      (Review, $$ReviewsTableReferences),
      Review,
      PrefetchHooks Function({bool versionId})
    >;

class $KotobaDatabaseManager {
  final _$KotobaDatabase _db;
  $KotobaDatabaseManager(this._db);
  $$ProjectsTableTableManager get projects =>
      $$ProjectsTableTableManager(_db, _db.projects);
  $$DocumentsTableTableManager get documents =>
      $$DocumentsTableTableManager(_db, _db.documents);
  $$SegmentsTableTableManager get segments =>
      $$SegmentsTableTableManager(_db, _db.segments);
  $$SegmentOperationsTableTableManager get segmentOperations =>
      $$SegmentOperationsTableTableManager(_db, _db.segmentOperations);
  $$GlossariesTableTableManager get glossaries =>
      $$GlossariesTableTableManager(_db, _db.glossaries);
  $$GlossaryEntriesTableTableManager get glossaryEntries =>
      $$GlossaryEntriesTableTableManager(_db, _db.glossaryEntries);
  $$ProjectGlossariesTableTableManager get projectGlossaries =>
      $$ProjectGlossariesTableTableManager(_db, _db.projectGlossaries);
  $$TranslationMemoriesTableTableManager get translationMemories =>
      $$TranslationMemoriesTableTableManager(_db, _db.translationMemories);
  $$MemoryEntriesTableTableManager get memoryEntries =>
      $$MemoryEntriesTableTableManager(_db, _db.memoryEntries);
  $$MemoryContributionsTableTableManager get memoryContributions =>
      $$MemoryContributionsTableTableManager(_db, _db.memoryContributions);
  $$ProjectMemoriesTableTableManager get projectMemories =>
      $$ProjectMemoriesTableTableManager(_db, _db.projectMemories);
  $$MediaAssetsTableTableManager get mediaAssets =>
      $$MediaAssetsTableTableManager(_db, _db.mediaAssets);
  $$VisualRegionsTableTableManager get visualRegions =>
      $$VisualRegionsTableTableManager(_db, _db.visualRegions);
  $$SegmentVisualLinksTableTableManager get segmentVisualLinks =>
      $$SegmentVisualLinksTableTableManager(_db, _db.segmentVisualLinks);
  $$NarrativeCollectionsTableTableManager get narrativeCollections =>
      $$NarrativeCollectionsTableTableManager(_db, _db.narrativeCollections);
  $$CharactersTableTableManager get characters =>
      $$CharactersTableTableManager(_db, _db.characters);
  $$SegmentCharactersTableTableManager get segmentCharacters =>
      $$SegmentCharactersTableTableManager(_db, _db.segmentCharacters);
  $$SegmentProposalsTableTableManager get segmentProposals =>
      $$SegmentProposalsTableTableManager(_db, _db.segmentProposals);
  $$ProjectNarrativeCollectionsTableTableManager
  get projectNarrativeCollections =>
      $$ProjectNarrativeCollectionsTableTableManager(
        _db,
        _db.projectNarrativeCollections,
      );
  $$CharacterAliasesTableTableManager get characterAliases =>
      $$CharacterAliasesTableTableManager(_db, _db.characterAliases);
  $$CharacterRelationsTableTableManager get characterRelations =>
      $$CharacterRelationsTableTableManager(_db, _db.characterRelations);
  $$ProjectNotesTableTableManager get projectNotes =>
      $$ProjectNotesTableTableManager(_db, _db.projectNotes);
  $$ProjectModulesTableTableManager get projectModules =>
      $$ProjectModulesTableTableManager(_db, _db.projectModules);
  $$TranslationVersionsTableTableManager get translationVersions =>
      $$TranslationVersionsTableTableManager(_db, _db.translationVersions);
  $$ReviewsTableTableManager get reviews =>
      $$ReviewsTableTableManager(_db, _db.reviews);
}
