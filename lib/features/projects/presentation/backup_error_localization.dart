import '../../../l10n/generated/app_localizations.dart';
import '../data/backup_problem.dart';

String localizeBackupError(AppLocalizations strings, Object error) {
  if (error is! BackupProblem) return '$error';
  final value = error.value ?? '';
  return switch (error.kind) {
    BackupProblemKind.missingVisual => strings.backupMissingVisual(value),
    BackupProblemKind.corruptVisual => strings.backupCorruptVisual(value),
    BackupProblemKind.sizeLimit => strings.backupSizeLimit,
    BackupProblemKind.invalidSize => strings.backupInvalidSize,
    BackupProblemKind.invalidPaths => strings.backupInvalidPaths,
    BackupProblemKind.missingManifest => strings.backupMissingManifest,
    BackupProblemKind.incompatible => strings.backupIncompatible,
    BackupProblemKind.incomplete => strings.backupIncomplete,
    BackupProblemKind.unknownTable => strings.backupUnknownTable,
    BackupProblemKind.forbiddenFile => strings.backupForbiddenFile,
    BackupProblemKind.integrity => strings.backupIntegrity(value),
    BackupProblemKind.invalidMediaTable => strings.backupInvalidMediaTable,
    BackupProblemKind.invalidMediaReference =>
      strings.backupInvalidMediaReference,
    BackupProblemKind.duplicateMedia => strings.backupDuplicateMedia,
    BackupProblemKind.missingMedia => strings.backupMissingMedia,
    BackupProblemKind.invalidMediaHash => strings.backupInvalidMediaHash(value),
    BackupProblemKind.libraryNotEmpty => strings.backupLibraryNotEmpty,
    BackupProblemKind.missingTable => strings.backupMissingTable(value),
    BackupProblemKind.invalidMediaName => strings.backupInvalidMediaName,
    BackupProblemKind.existingFile => strings.backupExistingFile(value),
    BackupProblemKind.libraryChanged => strings.backupLibraryChanged,
    BackupProblemKind.invalidTable => strings.backupInvalidTable(value),
    BackupProblemKind.invalidRow => strings.backupInvalidRow(value),
  };
}
