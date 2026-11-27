import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';

class ReviewInput {
  const ReviewInput({required this.reviewer, required this.note});
  final String reviewer;
  final String note;
}

class ReviewSegmentDialog extends StatefulWidget {
  const ReviewSegmentDialog({super.key});

  @override
  State<ReviewSegmentDialog> createState() => _ReviewSegmentDialogState();
}

class _ReviewSegmentDialogState extends State<ReviewSegmentDialog> {
  final _reviewer = TextEditingController();
  final _note = TextEditingController();

  @override
  void dispose() {
    _reviewer.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.markReviewed),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _reviewer,
              decoration: InputDecoration(labelText: strings.optionalReviewer),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _note,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: strings.optionalReviewNote,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            ReviewInput(reviewer: _reviewer.text, note: _note.text),
          ),
          child: Text(strings.statusReviewed),
        ),
      ],
    );
  }
}
