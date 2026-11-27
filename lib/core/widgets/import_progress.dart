import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';

class ImportProgress {
  const ImportProgress(this.label, [this.current, this.total]);

  final String label;
  final int? current;
  final int? total;
}

Future<T> withImportProgress<T>(
  BuildContext context,
  Future<T> Function(void Function(ImportProgress) report) operation,
) async {
  final strings = AppLocalizations.of(context)!;
  final progress = ValueNotifier(ImportProgress(strings.preparingImport));
  final dialog = showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(
        title: Text(strings.preparingOperation),
        content: ValueListenableBuilder<ImportProgress>(
          valueListenable: progress,
          builder: (context, value, _) {
            final total = value.total;
            final current = value.current;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value.label),
                if (current != null && total != null)
                  Text(strings.progressOf(current, total)),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: current != null && total != null && total > 0
                      ? current / total
                      : null,
                ),
              ],
            );
          },
        ),
      ),
    ),
  );
  await Future<void>.delayed(Duration.zero);
  try {
    return await operation((value) => progress.value = value);
  } finally {
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
    await dialog;
    progress.dispose();
  }
}
