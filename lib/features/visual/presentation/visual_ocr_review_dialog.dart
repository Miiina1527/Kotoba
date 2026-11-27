import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';

class VisualOcrDraft {
  VisualOcrDraft({
    required this.documentId,
    required this.documentTitle,
    required this.pageIndex,
    required this.source,
    this.boundingBox,
  });

  final String documentId;
  final String documentTitle;
  final int pageIndex;
  final ({double x, double y, double width, double height})? boundingBox;
  String source;
}

class VisualOcrReviewDialog extends StatefulWidget {
  const VisualOcrReviewDialog({
    super.key,
    required this.drafts,
    this.pageErrors = const [],
  });

  final List<VisualOcrDraft> drafts;
  final List<String> pageErrors;

  @override
  State<VisualOcrReviewDialog> createState() => _VisualOcrReviewDialogState();
}

class _VisualOcrReviewDialogState extends State<VisualOcrReviewDialog> {
  late final List<VisualOcrDraft> _drafts = List.of(widget.drafts);
  List<VisualOcrDraft>? _beforeGrouping;

  bool _canMerge(int index) =>
      index > 0 &&
      _drafts[index - 1].documentId == _drafts[index].documentId &&
      _drafts[index - 1].pageIndex == _drafts[index].pageIndex;

  VisualOcrDraft _mergedDraft(VisualOcrDraft previous, VisualOcrDraft current) {
    final first = previous.boundingBox;
    final second = current.boundingBox;
    final left = first == null || second == null
        ? null
        : math.min(first.x, second.x);
    final top = first == null || second == null
        ? null
        : math.min(first.y, second.y);
    return VisualOcrDraft(
      documentId: previous.documentId,
      documentTitle: previous.documentTitle,
      pageIndex: previous.pageIndex,
      source: [
        previous.source.trim(),
        current.source.trim(),
      ].where((part) => part.isNotEmpty).join(' '),
      boundingBox: left == null || top == null
          ? null
          : (
              x: left,
              y: top,
              width:
                  math.max(first!.x + first.width, second!.x + second.width) -
                  left,
              height:
                  math.max(first.y + first.height, second.y + second.height) -
                  top,
            ),
    );
  }

  void _mergeWithPrevious(int index) {
    setState(() {
      _beforeGrouping = null;
      _drafts[index - 1] = _mergedDraft(_drafts[index - 1], _drafts[index]);
      _drafts.removeAt(index);
    });
  }

  void _groupLikelyLines() {
    final strings = AppLocalizations.of(context)!;
    if (_drafts.length < 2) return;
    final grouped = <VisualOcrDraft>[];
    var lastLine = _drafts.first;
    var current = lastLine;
    for (final next in _drafts.skip(1)) {
      final a = lastLine.boundingBox;
      final b = next.boundingBox;
      final canMerge =
          lastLine.documentId == next.documentId &&
          lastLine.pageIndex == next.pageIndex &&
          a != null &&
          b != null &&
          !RegExp(r'[.!?。！？:：]\s*$').hasMatch(lastLine.source) &&
          a.width >= a.height * 2 &&
          b.width >= b.height * 2 &&
          (a.height - b.height).abs() <= math.max(a.height, b.height) * 0.4 &&
          b.y >= a.y &&
          b.y - (a.y + a.height) >= -a.height * 0.3 &&
          b.y - (a.y + a.height) <= a.height &&
          (a.x - b.x).abs() <= math.max(a.height, b.height) * 1.5 &&
          b.x < a.x + a.width;
      if (canMerge) {
        current = _mergedDraft(current, next);
      } else {
        grouped.add(current);
        current = next;
      }
      lastLine = next;
    }
    grouped.add(current);
    final mergedCount = _drafts.length - grouped.length;
    if (mergedCount > 0) {
      setState(() {
        _beforeGrouping = List.of(_drafts);
        _drafts
          ..clear()
          ..addAll(grouped);
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(strings.mergedLinesNotice(mergedCount))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.detectedTextReview),
      content: SizedBox(
        width: 820,
        height: 560,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(strings.detectedSegmentsSummary(_drafts.length)),
            Wrap(
              children: [
                TextButton.icon(
                  onPressed: _drafts.length < 2 ? null : _groupLikelyLines,
                  icon: const Icon(Icons.view_agenda_outlined),
                  label: Text(strings.groupSimilarLines),
                ),
                if (_beforeGrouping != null)
                  TextButton(
                    onPressed: () => setState(() {
                      _drafts
                        ..clear()
                        ..addAll(_beforeGrouping!);
                      _beforeGrouping = null;
                    }),
                    child: Text(strings.undoGrouping),
                  ),
              ],
            ),
            if (widget.pageErrors.isNotEmpty) ...[
              const SizedBox(height: 8),
              ExpansionTile(
                title: Text(
                  strings.failedOcrPages(widget.pageErrors.length),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 140),
                    child: SingleChildScrollView(
                      child: SelectableText(widget.pageErrors.join('\n\n')),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Expanded(
              child: _drafts.isEmpty
                  ? Center(child: Text(strings.emptyOcrReview))
                  : ListView.builder(
                      itemCount: _drafts.length,
                      itemBuilder: (context, index) {
                        final draft = _drafts[index];
                        return Card(
                          key: ObjectKey(draft),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${draft.documentTitle} · ${strings.pageNumber('${draft.pageIndex + 1}')}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelLarge,
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: strings.mergeWithPreviousSegment,
                                      onPressed: _canMerge(index)
                                          ? () => _mergeWithPrevious(index)
                                          : null,
                                      icon: const Icon(Icons.merge_type),
                                    ),
                                    IconButton(
                                      tooltip: strings.removeDetectedSegment,
                                      onPressed: () => setState(() {
                                        _beforeGrouping = null;
                                        _drafts.removeAt(index);
                                      }),
                                      icon: const Icon(Icons.delete_outline),
                                    ),
                                  ],
                                ),
                                TextFormField(
                                  key: ValueKey(draft),
                                  initialValue: draft.source,
                                  minLines: 1,
                                  maxLines: 4,
                                  decoration: InputDecoration(
                                    labelText: strings.sourceText,
                                  ),
                                  onChanged: (value) {
                                    draft.source = value;
                                    if (_beforeGrouping != null) {
                                      setState(() => _beforeGrouping = null);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton.icon(
          onPressed: _drafts.isEmpty
              ? null
              : () => Navigator.of(context).pop(_drafts),
          icon: const Icon(Icons.check),
          label: Text(strings.createSegments),
        ),
      ],
    );
  }
}
