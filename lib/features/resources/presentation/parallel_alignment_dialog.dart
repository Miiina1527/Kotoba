import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../data/translation_memory_repository.dart';

class ParallelAlignmentDialog extends StatefulWidget {
  const ParallelAlignmentDialog({
    super.key,
    required this.source,
    required this.target,
    required this.sourceName,
    required this.targetName,
    required this.sourceLanguage,
    required this.targetLanguage,
  });

  final List<String> source;
  final List<String> target;
  final String sourceName;
  final String targetName;
  final String sourceLanguage;
  final String targetLanguage;

  @override
  State<ParallelAlignmentDialog> createState() =>
      _ParallelAlignmentDialogState();
}

class _Unit {
  _Unit(this.text);
  String text;
}

class _ParallelAlignmentDialogState extends State<ParallelAlignmentDialog> {
  late final _source = widget.source.map(_Unit.new).toList();
  late final _target = widget.target.map(_Unit.new).toList();
  final Set<int> _reviewed = {};
  String? _error;

  int get _count => math.max(_source.length, _target.length);

  void _changed() {
    _reviewed.clear();
    _error = null;
  }

  Future<void> _remove(List<_Unit> units, int index) async {
    final unit = units[index];
    final strings = AppLocalizations.of(context)!;
    if (unit.text.trim().isNotEmpty) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(strings.discardLine),
          content: Text(strings.discardLineWarning),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(strings.discard),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }
    setState(() {
      units.removeAt(index);
      _changed();
    });
  }

  void _finish() {
    final strings = AppLocalizations.of(context)!;
    final rows = <TranslationMemoryImportRow>[];
    for (var index = 0; index < _count; index++) {
      final source = index < _source.length ? _source[index].text.trim() : '';
      final target = index < _target.length ? _target[index].text.trim() : '';
      if (source.isEmpty && target.isEmpty) continue;
      if (source.isEmpty || target.isEmpty) {
        setState(() => _error = strings.incompletePair(index + 1));
        return;
      }
      if (!_reviewed.contains(index)) {
        setState(() => _error = strings.reviewPairFirst(index + 1));
        return;
      }
      rows.add(TranslationMemoryImportRow(source: source, target: target));
    }
    if (rows.isEmpty) {
      setState(() => _error = strings.noPairsToImport);
      return;
    }
    if (rows.length > 5000) {
      setState(() => _error = strings.tooManyPairs);
      return;
    }
    Navigator.pop(context, rows);
  }

  Widget _side(List<_Unit> units, int index, String label) {
    final strings = AppLocalizations.of(context)!;
    if (index >= units.length) {
      return Text(
        strings.missingLine(label),
        style: Theme.of(context).textTheme.bodySmall,
      );
    }
    final unit = units[index];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          key: ObjectKey(unit),
          initialValue: unit.text,
          minLines: 1,
          maxLines: 5,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
          onChanged: (value) => setState(() {
            unit.text = value;
            _reviewed.remove(index);
            _error = null;
          }),
        ),
        Wrap(
          children: [
            IconButton(
              tooltip: strings.insertBlankIn(label),
              onPressed: units.length >= 10000
                  ? null
                  : () => setState(() {
                      units.insert(index, _Unit(''));
                      _changed();
                    }),
              icon: const Icon(Icons.playlist_add),
            ),
            IconButton(
              tooltip: strings.mergeNextIn(label),
              onPressed:
                  index + 1 >= units.length ||
                      unit.text.trim().isEmpty ||
                      units[index + 1].text.trim().isEmpty
                  ? null
                  : () => setState(() {
                      units[index] = _Unit(
                        '${unit.text.trimRight()} ${units[index + 1].text.trimLeft()}',
                      );
                      units.removeAt(index + 1);
                      _changed();
                    }),
              icon: const Icon(Icons.merge_type),
            ),
            IconButton(
              tooltip: strings.splitLineIn(label),
              onPressed: units.length >= 10000 || !unit.text.contains('\n')
                  ? null
                  : () {
                      final split = unit.text.indexOf('\n');
                      final before = unit.text.substring(0, split).trim();
                      final after = unit.text.substring(split + 1).trim();
                      if (before.isEmpty || after.isEmpty) {
                        setState(() => _error = strings.splitNeedsText);
                        return;
                      }
                      setState(() {
                        units[index] = _Unit(before);
                        units.insert(index + 1, _Unit(after));
                        _changed();
                      });
                    },
              icon: const Icon(Icons.call_split),
            ),
            IconButton(
              tooltip: strings.removeLineIn(label),
              onPressed: () => _remove(units, index),
              icon: const Icon(Icons.remove_circle_outline),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Dialog(
      child: SizedBox(
        width: 900,
        height: MediaQuery.sizeOf(context).height * .9,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.alignmentTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                '${widget.sourceLanguage}: ${widget.sourceName}\n'
                '${widget.targetLanguage}: ${widget.targetName}',
              ),
              Text(strings.alignmentInstructions),
              Text(strings.reviewedPairsCount(_reviewed.length, _count)),
              Expanded(
                child: ListView.builder(
                  itemCount: _count,
                  itemBuilder: (context, index) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CheckboxListTile(
                            title: Text(strings.pairReviewed(index + 1)),
                            value: _reviewed.contains(index),
                            onChanged: (value) => setState(() {
                              if (value == true) {
                                _reviewed.add(index);
                              } else {
                                _reviewed.remove(index);
                              }
                              _error = null;
                            }),
                          ),
                          _side(
                            _source,
                            index,
                            strings.originalLanguage(widget.sourceLanguage),
                          ),
                          _side(
                            _target,
                            index,
                            strings.translationLanguage(widget.targetLanguage),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              Wrap(
                alignment: WrapAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(strings.cancel),
                  ),
                  FilledButton(
                    onPressed: _finish,
                    child: Text(strings.importReviewedPairs),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
