import 'dart:io';

enum BackupProblemKind {
  missingVisual,
  corruptVisual,
  sizeLimit,
  invalidSize,
  invalidPaths,
  missingManifest,
  incompatible,
  incomplete,
  unknownTable,
  forbiddenFile,
  integrity,
  invalidMediaTable,
  invalidMediaReference,
  duplicateMedia,
  missingMedia,
  invalidMediaHash,
  libraryNotEmpty,
  missingTable,
  invalidMediaName,
  existingFile,
  libraryChanged,
  invalidTable,
  invalidRow,
}

abstract interface class BackupProblem {
  BackupProblemKind get kind;
  String? get value;
}

class BackupFormatException extends FormatException implements BackupProblem {
  const BackupFormatException(this.kind, super.message, {this.value});
  @override
  final BackupProblemKind kind;
  @override
  final String? value;
}

class BackupStateError extends StateError implements BackupProblem {
  BackupStateError(this.kind, super.message, {this.value});
  @override
  final BackupProblemKind kind;
  @override
  final String? value;
}

class BackupArgumentError extends ArgumentError implements BackupProblem {
  BackupArgumentError(this.kind, super.message, {this.value});
  @override
  final BackupProblemKind kind;
  @override
  final String? value;
}

class BackupFileSystemException extends FileSystemException
    implements BackupProblem {
  const BackupFileSystemException(this.kind, String message, String path)
    : value = path,
      super(message, path);
  @override
  final BackupProblemKind kind;
  @override
  final String? value;
}
