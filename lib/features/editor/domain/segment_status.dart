import '../../../l10n/generated/app_localizations.dart';

enum SegmentStatus {
  pending('pending', 'Pendiente'),
  inProgress('in_progress', 'En progreso'),
  translated('translated', 'Traducido'),
  reviewed('reviewed', 'Revisado');

  const SegmentStatus(this.value, this.label);

  final String value;
  final String label;

  String localizedLabel(AppLocalizations strings) => switch (this) {
    SegmentStatus.pending => strings.statusPending,
    SegmentStatus.inProgress => strings.statusInProgress,
    SegmentStatus.translated => strings.statusTranslated,
    SegmentStatus.reviewed => strings.statusReviewed,
  };

  static SegmentStatus parse(String value) {
    return SegmentStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => SegmentStatus.pending,
    );
  }
}

/// El borrador puede estar vacio aunque haya una confirmacion historica.
String statusAfterEdit({
  required String newDraft,
  required bool hasConfirmation,
}) {
  if (newDraft.trim().isEmpty && !hasConfirmation) {
    return SegmentStatus.pending.value;
  }
  return SegmentStatus.inProgress.value;
}
