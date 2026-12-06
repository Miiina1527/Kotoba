import 'dart:convert';
import 'dart:ui';

import 'package:drift/drift.dart' show innerJoin;

import '../../../core/database/kotoba_database.dart';
import '../data/visual_asset_repository.dart';

enum VisualLayoutMode { comic, document }

class DocumentLayoutBlock {
  const DocumentLayoutBlock({
    required this.bounds,
    required this.segments,
  });

  final Rect bounds;
  final List<Segment> segments;
}

class DocumentLayoutPlan {
  const DocumentLayoutPlan({
    required this.blocks,
    required this.unplaced,
  });

  final List<DocumentLayoutBlock> blocks;
  final Set<String> unplaced;
}

Rect? _ocrBounds(Segment segment, MediaAsset asset) {
  if (segment.provenance != 'ocr:visual-assets' &&
      segment.provenance != 'visual:pdf-text-or-ocr') {
    return null;
  }
  try {
    final metadata = jsonDecode(segment.metadata);
    if (metadata is! Map ||
        metadata['page'].toString() != '${asset.pageIndex + 1}') {
      return null;
    }
    final box = metadata['ocr'];
    if (box is! Map) return null;
    final coordinates = [box['x'], box['y'], box['width'], box['height']];
    if (coordinates.any((value) => value is! num)) return null;
    final values = coordinates.cast<num>().map((value) => value.toDouble()).toList();
    if (values.any((value) => !value.isFinite)) return null;
    final rect = Rect.fromLTWH(values[0], values[1], values[2], values[3]);
    if (rect.left < 0 || rect.top < 0 || rect.width <= 0 || rect.height <= 0 ||
        rect.right > asset.width || rect.bottom > asset.height) {
      return null;
    }
    return rect;
  } on FormatException {
    return null;
  }
}

bool _belongsToPage(Segment segment, MediaAsset asset) {
  try {
    final metadata = jsonDecode(segment.metadata);
    if (metadata is! Map || metadata['page'] == null) {
      return true;
    }
    return metadata['page'].toString() == '${asset.pageIndex + 1}';
  } on FormatException {
    return true;
  }
}

Future<DocumentLayoutPlan> planDocumentLayout(
  VisualAssetRepository repository,
  MediaAsset asset,
  List<Segment> segments,
) async {
  final pageSegments = segments
      .where((segment) => segment.isActive && segment.documentId == asset.documentId)
      .toList();
  final blocks = <DocumentLayoutBlock>[];
  final claimed = <String>{};
  if (asset.documentId != null) {
    final db = repository.db;
    final query = db.select(db.segmentVisualLinks).join([
      innerJoin(
        db.visualRegions,
        db.visualRegions.id.equalsExp(db.segmentVisualLinks.regionId),
      ),
      innerJoin(
        db.mediaAssets,
        db.mediaAssets.id.equalsExp(db.visualRegions.assetId),
      ),
    ])..where(db.mediaAssets.documentId.equals(asset.documentId!));
    for (final row in await query.get()) {
      final region = row.readTable(db.visualRegions);
      if (!RegExp(r'^OCR\s+\d+$').hasMatch(region.name?.trim() ?? '')) {
        claimed.add(row.readTable(db.segmentVisualLinks).segmentId);
      }
    }
  }
  final unplaced = <String>{};
  final regions = await repository.regionsForAsset(asset.id);
  for (final region in regions) {
    if (RegExp(r'^OCR\s+\d+$').hasMatch(region.name?.trim() ?? '')) continue;
    final linked = await repository.segmentsForRegion(region.id);
    final translated = linked.where((segment) => segment.draftText.trim().isNotEmpty).toList();
    if (translated.isEmpty) continue;
    claimed.addAll(translated.map((segment) => segment.id));
    if (region.polygon != null) {
      unplaced.addAll(translated.map((segment) => segment.id));
      continue;
    }
    final bounds = Rect.fromLTWH(
      region.left * asset.width,
      region.top * asset.height,
      region.width * asset.width,
      region.height * asset.height,
    );
    blocks.add(DocumentLayoutBlock(bounds: bounds, segments: translated));
  }

  final detected = <String, Rect>{};
  for (final segment in pageSegments) {
    final rect = _ocrBounds(segment, asset);
    if (rect != null) detected[segment.id] = rect;
  }
  final candidates = <({Rect bounds, String? segmentId, int? blockIndex})>[
    for (final entry in detected.entries)
      (bounds: entry.value, segmentId: entry.key, blockIndex: null),
    for (var index = 0; index < blocks.length; index++)
      (bounds: blocks[index].bounds, segmentId: null, blockIndex: index),
  ]..sort((a, b) => a.bounds.top.compareTo(b.bounds.top));
  final conflictingSegments = <String>{};
  final conflictingBlocks = <int>{};
  for (var i = 0; i < candidates.length; i++) {
    final first = candidates[i];
    for (var j = i + 1;
        j < candidates.length && candidates[j].bounds.top < first.bounds.bottom;
        j++) {
      final second = candidates[j];
      if (!first.bounds.overlaps(second.bounds)) continue;
      if (first.segmentId != null) conflictingSegments.add(first.segmentId!);
      if (second.segmentId != null) conflictingSegments.add(second.segmentId!);
      if (first.blockIndex != null && second.blockIndex != null) {
        conflictingBlocks.add(first.blockIndex!);
        conflictingBlocks.add(second.blockIndex!);
      } else if (first.blockIndex != null &&
          second.segmentId != null &&
          !blocks[first.blockIndex!].segments.any(
            (segment) => segment.id == second.segmentId,
          )) {
        conflictingBlocks.add(first.blockIndex!);
      } else if (second.blockIndex != null &&
          first.segmentId != null &&
          !blocks[second.blockIndex!].segments.any(
            (segment) => segment.id == first.segmentId,
          )) {
        conflictingBlocks.add(second.blockIndex!);
      }
    }
  }
  for (final index in conflictingBlocks) {
    unplaced.addAll(blocks[index].segments.map((segment) => segment.id));
  }
  for (final segment in pageSegments) {
    if (segment.draftText.trim().isEmpty ||
        claimed.contains(segment.id) ||
        !_belongsToPage(segment, asset)) {
      continue;
    }
    final bounds = detected[segment.id];
    if (bounds == null || conflictingSegments.contains(segment.id)) {
      unplaced.add(segment.id);
      continue;
    }
    blocks.add(DocumentLayoutBlock(bounds: bounds, segments: [segment]));
  }
  return DocumentLayoutPlan(
    blocks: [
      for (var index = 0; index < blocks.length; index++)
        if (!conflictingBlocks.contains(index)) blocks[index],
    ],
    unplaced: unplaced,
  );
}
