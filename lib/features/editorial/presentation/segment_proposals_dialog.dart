import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'editorial_error_localization.dart';

class SegmentProposalsDialog extends ConsumerStatefulWidget {
  const SegmentProposalsDialog({
    super.key,
    required this.projectId,
    required this.segmentId,
    required this.segmentNumber,
    this.embedded = false,
  });

  final String projectId;
  final String segmentId;
  final int segmentNumber;
  final bool embedded;

  @override
  ConsumerState<SegmentProposalsDialog> createState() =>
      _SegmentProposalsDialogState();
}

class _SegmentProposalsDialogState
    extends ConsumerState<SegmentProposalsDialog> {
  final _text = TextEditingController();
  final _author = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _text.dispose();
    _author.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(editorialRepositoryProvider)
          .addProposal(
            segmentId: widget.segmentId,
            text: _text.text,
            author: _author.text,
          );
      if (mounted) {
        _text.clear();
        _author.clear();
      }
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _accept(String proposalId) async {
    final strings = AppLocalizations.of(context)!;
    try {
      await ref.read(editorialRepositoryProvider).acceptProposal(proposalId);
      if (mounted) {
        _message(strings.proposalAccepted);
      }
    } catch (error) {
      if (mounted) _message(localizeEditorialError(strings, error));
    }
  }

  Future<void> _dismiss(String proposalId) async {
    try {
      await ref.read(editorialRepositoryProvider).dismissProposal(proposalId);
    } catch (error) {
      if (mounted) {
        _message(localizeEditorialError(AppLocalizations.of(context)!, error));
      }
    }
  }

  void _message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final dialog = AlertDialog(
      title: Text(strings.proposalsForSegment(widget.segmentNumber)),
      content: SizedBox(
        width: widget.embedded ? double.infinity : 660,
        height: widget.embedded ? double.infinity : 540,
        child: Column(
          children: [
            TextField(
              controller: _text,
              minLines: 3,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: strings.translationProposal,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _author,
                    decoration: InputDecoration(
                      labelText: strings.optionalAuthor,
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _busy ? null : _add,
                  child: Text(_busy ? strings.saving : strings.propose),
                ),
              ],
            ),
            const Divider(height: 24),
            Expanded(
              child: StreamBuilder(
                stream: ref
                    .watch(editorialRepositoryProvider)
                    .watchProposals(widget.segmentId),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('${snapshot.error}'));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final proposals = snapshot.data!;
                  if (proposals.isEmpty) {
                    return Center(child: Text(strings.noProposals));
                  }
                  return ListView.builder(
                    itemCount: proposals.length,
                    itemBuilder: (context, index) {
                      final proposal = proposals[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(proposal.proposalText),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      [
                                        if (proposal.author != null)
                                          proposal.author!,
                                        proposal.state == 'accepted'
                                            ? strings.proposalUsed
                                            : proposal.state == 'dismissed'
                                            ? strings.proposalDismissed
                                            : strings.statusPending,
                                      ].join(' · '),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.labelSmall,
                                    ),
                                  ),
                                  if (proposal.state == 'proposed') ...[
                                    TextButton(
                                      onPressed: () => _dismiss(proposal.id),
                                      child: Text(strings.discard),
                                    ),
                                    FilledButton(
                                      onPressed: () => _accept(proposal.id),
                                      child: Text(strings.useProposal),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.close),
        ),
      ],
    );
    if (!widget.embedded) return dialog;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.proposalsForSegment(widget.segmentNumber),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Expanded(child: dialog.content!),
      ],
    );
  }
}
