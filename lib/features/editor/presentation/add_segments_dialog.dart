import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'segment_error_localization.dart';

class AddSegmentsDialog extends StatefulWidget {
  const AddSegmentsDialog({super.key, required this.onAdd});

  final Future<void> Function(List<String> originals) onAdd;

  @override
  State<AddSegmentsDialog> createState() => _AddSegmentsDialogState();
}

class _AddSegmentsDialogState extends State<AddSegmentsDialog> {
  final _controller = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final lines = _controller.text.split(RegExp(r'\r?\n'));
      await widget.onAdd(lines);
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeSegmentError(
            AppLocalizations.of(context)!,
            error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.addSourceSegments),
      content: SizedBox(
        width: 580,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.pasteSegmentsHint),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                autofocus: true,
                minLines: 6,
                maxLines: 12,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  labelText: strings.sourceText,
                  alignLabelWithHint: true,
                  hintText: strings.exampleLines,
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: Text(_busy ? strings.adding : strings.add),
        ),
      ],
    );
  }
}
