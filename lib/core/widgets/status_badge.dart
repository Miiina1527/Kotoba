import 'package:flutter/material.dart';

import '../../features/editor/domain/segment_status.dart';
import '../../l10n/generated/app_localizations.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final parsed = SegmentStatus.parse(status);
    final (icon, color) = switch (parsed) {
      SegmentStatus.pending => (
        Icons.radio_button_unchecked,
        theme.colorScheme.outline,
      ),
      SegmentStatus.inProgress => (
        Icons.edit_outlined,
        theme.colorScheme.primary,
      ),
      SegmentStatus.translated => (
        Icons.check_circle_outline,
        theme.colorScheme.secondary,
      ),
      SegmentStatus.reviewed => (
        Icons.verified_outlined,
        theme.colorScheme.tertiary,
      ),
    };
    return Chip(
      visualDensity: VisualDensity.compact,
      backgroundColor: color.withValues(alpha: 0.10),
      avatar: Icon(icon, size: 16, color: color),
      label: Text(
        parsed.localizedLabel(AppLocalizations.of(context)!),
        style: theme.textTheme.labelSmall,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 3),
    );
  }
}
