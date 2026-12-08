import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';
import '../../../core/widgets/import_progress.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'visual_import_localization.dart';
import '../../editor/data/segment_repository.dart';
import '../data/pdf_embedded_text.dart';
import '../data/visual_ocr_service.dart';
import 'visual_ocr_review_dialog.dart';

Future<void> extractVisualSegments(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required List<String> documentIds,
  VisualOcrService Function(String language)? recognizerFactory,
  bool? ocrSupported,
}) async {
  final strings = AppLocalizations.of(context)!;
  final db = ref.read(databaseProvider);
  final visuals = ref.read(visualAssetRepositoryProvider);
  final project = await (db.select(
    db.projects,
  )..where((item) => item.id.equals(projectId))).getSingle();
  final documents = await (db.select(
    db.documents,
  )..where((item) => item.id.isIn(documentIds))).get();
  final eligible = <String>{};
  for (final document in documents) {
    final existing =
        await (db.select(db.segments)
              ..where((item) => item.documentId.equals(document.id))
              ..limit(1))
            .get();
    if (existing.isEmpty) eligible.add(document.id);
  }
  final assets = (await visuals.assetsForProject(
    projectId,
  )).where((asset) => eligible.contains(asset.documentId)).toList();
  if (!context.mounted) return;
  if (assets.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          eligible.isEmpty ? strings.ocrEmptyDocumentsOnly : strings.ocrNoPages,
        ),
      ),
    );
    return;
  }
  var useEmbeddedText = true;
  if (assets.any((asset) => asset.embeddedText != null)) {
    final choice = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.pdfTextTitle),
        content: Text(strings.pdfTextChoiceHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.useOcr),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.usePdfText),
          ),
        ],
      ),
    );
    if (choice == null || !context.mounted) return;
    useEmbeddedText = choice;
  }
  final needsOcr = assets.any(
    (asset) => !useEmbeddedText || asset.embeddedText == null,
  );
  final canOcr = ocrSupported ?? VisualOcrService.isSupported;
  final hasEmbeddedText =
      useEmbeddedText && assets.any((asset) => asset.embeddedText != null);
  if (needsOcr && !canOcr && !hasEmbeddedText) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(strings.ocrUnavailablePlatforms)));
    return;
  }
  final titles = {
    for (final document in documents) document.id: document.title,
  };
  final positions = {
    for (final document in documents) document.id: document.position,
  };
  assets.sort((a, b) {
    final order = (positions[a.documentId] ?? 0).compareTo(
      positions[b.documentId] ?? 0,
    );
    return order == 0 ? a.pageIndex.compareTo(b.pageIndex) : order;
  });
  final drafts = <VisualOcrDraft>[];
  final errors = <String>[];
  final ocr = needsOcr && canOcr
      ? (recognizerFactory ?? VisualOcrService.new)(project.sourceLanguage)
      : null;
  await withImportProgress(context, (report) async {
    try {
      for (var index = 0; index < assets.length; index++) {
        final asset = assets[index];
        report(
          ImportProgress(strings.extractingPageText, index, assets.length),
        );
        try {
          if ((!useEmbeddedText || asset.embeddedText == null) && ocr == null) {
            errors.add(strings.ocrUnavailableForPage(asset.originalName));
            continue;
          }
          final detected = useEmbeddedText && asset.embeddedText != null
              ? decodePdfTextLines(asset.embeddedText!)
              : kIsWeb
              ? await ocr!.recognizeBytes(await visuals.readAssetBytes(asset))
              : await ocr!.recognize(await visuals.managedPath(asset));
          for (final item in detected) {
            final box = item.boundingBox;
            drafts.add(
              VisualOcrDraft(
                documentId: asset.documentId!,
                documentTitle: titles[asset.documentId] ?? strings.document,
                pageIndex: asset.pageIndex,
                source: item.text,
                boundingBox:
                    box != null &&
                        box.x + box.width <= asset.width &&
                        box.y + box.height <= asset.height
                    ? box
                    : null,
              ),
            );
          }
        } catch (error) {
          errors.add(
            '${asset.originalName}: ${localizeVisualError(strings, error)}',
          );
        }
      }
      report(
        ImportProgress(
          strings.extractingPageText,
          assets.length,
          assets.length,
        ),
      );
    } finally {
      await ocr?.close();
    }
  });
  if (!context.mounted) return;
  if (drafts.isEmpty) {
    final hint = !kIsWeb && Platform.isWindows
        ? strings.ocrCheckWindowsLanguage
        : strings.ocrCheckSource;
    final hasErrors = errors.isNotEmpty;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(hasErrors ? strings.ocrIncomplete : strings.noTextDetected),
        content: SingleChildScrollView(
          child: Text(
            hasErrors
                ? strings.ocrPagesFailedDetails(
                    errors.length,
                    assets.length,
                    errors.join('\n\n'),
                  )
                : hint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.close),
          ),
        ],
      ),
    );
    return;
  }
  final reviewed = await showDialog<List<VisualOcrDraft>>(
    context: context,
    builder: (_) => VisualOcrReviewDialog(drafts: drafts, pageErrors: errors),
  );
  if (reviewed == null || !context.mounted) return;
  final pdfPages = {
    for (final asset in assets)
      if (asset.sourceKind == 'pdf') (asset.documentId, asset.pageIndex),
  };
  final rows = <String, List<SegmentImportRow>>{};
  for (final draft in reviewed) {
    if (draft.source.trim().isEmpty) continue;
    rows
        .putIfAbsent(draft.documentId, () => [])
        .add(
          SegmentImportRow(
            source: draft.source.trim(),
            boundingBox: pdfPages.contains((draft.documentId, draft.pageIndex))
                ? draft.boundingBox
                : null,
            visibleBoundingBoxRegion: true,
            metadata: {
              'page': draft.pageIndex + 1,
              if (draft.boundingBox case final box?)
                'ocr': {
                  'x': box.x,
                  'y': box.y,
                  'width': box.width,
                  'height': box.height,
                },
            },
          ),
        );
  }
  await withImportProgress(context, (report) async {
    var index = 0;
    for (final entry in rows.entries) {
      report(ImportProgress(strings.savingSegments, index++, rows.length));
      await db.transaction(() async {
        final existing =
            await (db.select(db.segments)
                  ..where((item) => item.documentId.equals(entry.key))
                  ..limit(1))
                .get();
        if (existing.isNotEmpty) {
          throw StateError(strings.ocrDocumentHasSegments);
        }
        await ref
            .read(segmentRepositoryProvider)
            .importSegments(
              entry.key,
              entry.value,
              provenance:
                  useEmbeddedText &&
                      assets.any(
                        (asset) =>
                            asset.documentId == entry.key &&
                            asset.embeddedText != null,
                      )
                  ? 'visual:pdf-text-or-ocr'
                  : 'ocr:visual-assets',
            );
      });
    }
  });
  if (context.mounted) {
    final count = rows.values.fold<int>(
      0,
      (total, items) => total + items.length,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(strings.segmentsCreatedForReview(count))),
    );
  }
}
