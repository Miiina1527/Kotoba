import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb, listEquals;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as image;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pdf;

import '../../../core/database/kotoba_database.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/import_progress.dart';
import 'visual_import_localization.dart';
import '../data/visual_asset_repository.dart';
import '../data/visual_problem.dart';
import '../domain/magnetic_lasso.dart';
import '../domain/document_layout.dart';
import '../domain/visual_text_appearance.dart';
import 'visual_ocr_import.dart';
import 'visual_polygon_editor.dart';

class _LayoutModeNotifier extends ValueNotifier<VisualLayoutMode> {
  _LayoutModeNotifier() : super(VisualLayoutMode.comic);

  void invalidate() => notifyListeners();
}

final _layoutModeProvider = Provider.family<_LayoutModeNotifier, String>((
  ref,
  documentId,
) {
  final mode = _LayoutModeNotifier();
  ref.onDispose(mode.dispose);
  return mode;
});

class VisualContextDialog extends ConsumerStatefulWidget {
  const VisualContextDialog({
    super.key,
    required this.projectId,
    required this.documentId,
    required this.segments,
    this.focusedSegmentId,
    this.onSegmentFocused,
    this.embedded = false,
    this.compactControls = false,
  });

  final String projectId;
  final String documentId;
  final List<Segment> segments;
  final String? focusedSegmentId;
  final ValueChanged<String>? onSegmentFocused;
  final bool embedded;
  final bool compactControls;

  @override
  ConsumerState<VisualContextDialog> createState() =>
      _VisualContextDialogState();
}

class _TranslationPainter extends CustomPainter {
  const _TranslationPainter({
    required this.text,
    required this.background,
    required this.textDirection,
    this.sourceText = '',
    this.sourceInk,
    this.sourceFontFamily,
    this.polygon,
    this.document = false,
  });

  final String text;
  final String sourceText;
  final Color background;
  final Color? sourceInk;
  final String? sourceFontFamily;
  final TextDirection textDirection;
  final List<Offset>? polygon;
  final bool document;

  Color get _ink => usesSameWritingSystem(sourceText, text) && sourceInk != null
      ? sourceInk!
      : defaultOverlayInk(background);
  String? get _fontFamily =>
      usesSameWritingSystem(sourceText, text) ? sourceFontFamily : null;

  TextPainter? _fitText(Size size) {
    // Never cover original text with a background when the translation could
    // only be shown at an unreadable size. OCR boxes often have this problem.
    if (size.width < 24 || size.height < 16) return null;
    final maxFontSize = document
        ? math.min(size.width * 0.25, size.height * 0.85)
        : math.min(size.width * 0.18, size.height * 0.24);
    final maxTextWidth = size.width * (document ? 0.96 : 0.88);
    final maxTextHeight = size.height * (document ? 0.96 : 0.84);
    for (var fontSize = maxFontSize; fontSize >= 6.5; fontSize -= 0.5) {
      final candidate = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontSize: fontSize,
            fontFamily: _fontFamily,
            color: _ink,
            fontWeight: document ? FontWeight.normal : FontWeight.w600,
          ),
        ),
        textAlign: document ? TextAlign.start : TextAlign.center,
        textDirection: textDirection,
      )..layout(maxWidth: maxTextWidth);
      if (candidate.height <= maxTextHeight &&
          candidate.computeLineMetrics().every(
            (line) => line.width <= maxTextWidth + 1,
          ) &&
          !candidate.didExceedMaxLines) {
        return candidate;
      }
      candidate.dispose();
    }
    return null;
  }

  bool fits(Size size) {
    final painter = _fitText(size);
    if (painter == null) return false;
    painter.dispose();
    return true;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final fitted = _fitText(size);
    if (fitted == null) return;
    final bounds = Offset.zero & size;
    final shape = Path();
    if (polygon != null && polygon!.length >= 3) {
      shape.moveTo(
        polygon!.first.dx * size.width,
        polygon!.first.dy * size.height,
      );
      for (final point in polygon!.skip(1)) {
        shape.lineTo(point.dx * size.width, point.dy * size.height);
      }
      shape.close();
    } else {
      shape.addRect(bounds);
    }

    canvas
      ..save()
      ..clipPath(shape)
      ..drawPath(shape, Paint()..color = background);

    final offset = document
        ? Offset(
            textDirection == TextDirection.rtl
                ? size.width * 0.98 - fitted.width
                : size.width * 0.02,
            size.height * 0.02,
          )
        : Offset(
            (size.width - fitted.width) / 2,
            (size.height - fitted.height) / 2,
          );
    fitted.paint(canvas, offset);
    fitted.dispose();
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _TranslationPainter oldDelegate) =>
      oldDelegate.text != text ||
      oldDelegate.sourceText != sourceText ||
      oldDelegate.background != background ||
      oldDelegate.sourceInk != sourceInk ||
      oldDelegate.sourceFontFamily != sourceFontFamily ||
      oldDelegate.textDirection != textDirection ||
      oldDelegate.polygon != polygon ||
      oldDelegate.document != document;
}

// Before UX02 OCR created editable visual regions from text detection boxes.
// They are recognition guides, not user-approved typesetting areas.
bool isLegacyOcrGuideName(String? name) =>
    RegExp(r'^OCR\s+\d+$').hasMatch(name?.trim() ?? '');

bool isLegacyOcrGuide(VisualRegion region) => isLegacyOcrGuideName(region.name);

bool _isAutomaticPdfRegion(VisualRegion region) =>
    RegExp(r'^PDF\s+\d+$').hasMatch(region.name?.trim() ?? '');

List<Offset>? _regionPolygon(VisualRegion region) {
  if (region.polygon == null) return null;
  final decoded = jsonDecode(region.polygon!);
  if (decoded is! List || decoded.length < 3) {
    throw const VisualFormatException(
      VisualProblemKind.storedContour,
      'Contorno visual inválido.',
    );
  }
  return decoded.map((value) {
    if (value is! List ||
        value.length != 2 ||
        value[0] is! num ||
        value[1] is! num) {
      throw const VisualFormatException(
        VisualProblemKind.storedContourPoint,
        'Punto de contorno visual inválido.',
      );
    }
    return Offset(
      ((value[0] as num).toDouble() - region.left) / region.width,
      ((value[1] as num).toDouble() - region.top) / region.height,
    );
  }).toList();
}

Color _sampleColor(image.Image decoded, VisualRegion region) {
  return _sampleBounds(
    decoded,
    Rect.fromLTWH(region.left, region.top, region.width, region.height),
    polygon: _regionPolygon(region),
  );
}

Color _sampleBounds(image.Image decoded, Rect bounds, {List<Offset>? polygon}) {
  final left = (bounds.left * decoded.width).floor();
  final top = (bounds.top * decoded.height).floor();
  final width = math.max(1, (bounds.width * decoded.width).round());
  final height = math.max(1, (bounds.height * decoded.height).round());
  final reds = <int>[];
  final greens = <int>[];
  final blues = <int>[];
  for (var row = 1; row <= 9; row++) {
    final normalizedY = row / 10;
    for (var column = 1; column <= 9; column++) {
      final normalizedX = column / 10;
      if (polygon != null &&
          !_containsPoint(polygon, Offset(normalizedX, normalizedY))) {
        continue;
      }
      final x = (left + width * normalizedX).round().clamp(
        0,
        decoded.width - 1,
      );
      final y = (top + height * normalizedY).round().clamp(
        0,
        decoded.height - 1,
      );
      final pixel = decoded.getPixel(x, y);
      reds.add(pixel.r.round());
      greens.add(pixel.g.round());
      blues.add(pixel.b.round());
    }
  }
  if (reds.isEmpty) {
    final pixel = decoded.getPixel(
      (left + width ~/ 2).clamp(0, decoded.width - 1),
      (top + height ~/ 2).clamp(0, decoded.height - 1),
    );
    return Color.fromARGB(
      255,
      pixel.r.round(),
      pixel.g.round(),
      pixel.b.round(),
    );
  }
  int median(List<int> values) {
    values.sort();
    return values[values.length ~/ 2];
  }

  return Color.fromARGB(255, median(reds), median(greens), median(blues));
}

bool _containsPoint(List<Offset> polygon, Offset point) {
  var contains = false;
  for (var i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    final current = polygon[i];
    final previous = polygon[j];
    if ((current.dy > point.dy) != (previous.dy > point.dy) &&
        point.dx <
            (previous.dx - current.dx) *
                    (point.dy - current.dy) /
                    (previous.dy - current.dy) +
                current.dx) {
      contains = !contains;
    }
  }
  return contains;
}

class _PreparedDocumentBlock {
  const _PreparedDocumentBlock(this.bounds, this.painter);

  final Rect bounds;
  final _TranslationPainter painter;
}

class _PreparedDocumentPage {
  const _PreparedDocumentPage(this.blocks, this.unplaced, this.overflows);

  final List<_PreparedDocumentBlock> blocks;
  final Set<String> unplaced;
  final int overflows;

  void paint(Canvas canvas) {
    for (final block in blocks) {
      canvas.save();
      canvas.translate(block.bounds.left, block.bounds.top);
      block.painter.paint(canvas, block.bounds.size);
      canvas.restore();
    }
  }
}

Future<_PreparedDocumentPage> _prepareDocumentPage({
  required VisualAssetRepository repository,
  required MediaAsset asset,
  required List<Segment> segments,
  required image.Image source,
  required TextDirection direction,
}) async {
  final plan = await planDocumentLayout(repository, asset, segments);
  final prepared = <_PreparedDocumentBlock>[];
  var overflows = 0;
  for (final block in plan.blocks) {
    final bounds = block.bounds;
    final normalized = Rect.fromLTWH(
      bounds.left / asset.width,
      bounds.top / asset.height,
      bounds.width / asset.width,
      bounds.height / asset.height,
    );
    final background = _sampleBounds(source, normalized);
    final painter = _TranslationPainter(
      text: block.segments.map((segment) => segment.draftText).join('\n'),
      sourceText: block.segments
          .map((segment) => segment.sourceText)
          .join('\n'),
      background: background,
      sourceInk: estimateSourceInk(
        source,
        left: normalized.left,
        top: normalized.top,
        width: normalized.width,
        height: normalized.height,
        background: background,
      ),
      textDirection: direction,
      document: true,
    );
    if (!painter.fits(bounds.size)) {
      overflows++;
      continue;
    }
    prepared.add(_PreparedDocumentBlock(bounds, painter));
  }
  return _PreparedDocumentPage(prepared, plan.unplaced, overflows);
}

class _DocumentPagePainter extends CustomPainter {
  const _DocumentPagePainter(this.page, this.asset);

  final _PreparedDocumentPage page;
  final MediaAsset asset;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / asset.width, size.height / asset.height);
    page.paint(canvas);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DocumentPagePainter oldDelegate) =>
      oldDelegate.page != page || oldDelegate.asset != asset;
}

@visibleForTesting
Future<({Uint8List bytes, int overflows, int regions, int unplaced})>
buildVisualPdf({
  required VisualAssetRepository repository,
  required List<MediaAsset> assets,
  required TextDirection direction,
  required AppLocalizations strings,
  required void Function(ImportProgress) report,
  VisualLayoutMode mode = VisualLayoutMode.comic,
}) async {
  if (assets.isEmpty) throw StateError(strings.noPagesToExport);
  final totalPixels = assets.fold<int>(
    0,
    (total, asset) => total + asset.width * asset.height,
  );
  if (totalPixels > 20000000 ||
      assets.any((asset) => asset.width * asset.height > 12000000)) {
    throw StateError(strings.visualPdfPixelLimit);
  }
  final output = pdf.Document();
  var overflows = 0;
  var renderedRegions = 0;
  var imageBytes = 0;
  final unplaced = <String>{};
  final segmentsByDocument = <String, List<Segment>>{};
  for (var index = 0; index < assets.length; index++) {
    final asset = assets[index];
    report(ImportProgress(strings.preparingVisualPdf, index, assets.length));
    final bytes = await repository.readAssetBytes(asset);
    final source = image.decodeImage(bytes);
    if (source == null) {
      throw FormatException(strings.visualOpenError(asset.originalName));
    }
    final codec = await ui.instantiateImageCodec(bytes);
    ui.Image? decoded;
    ui.Picture? picture;
    ui.Image? rendered;
    try {
      decoded = (await codec.getNextFrame()).image;
      if (decoded.width != asset.width || decoded.height != asset.height) {
        throw StateError(strings.visualDimensionsChanged(asset.originalName));
      }
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      canvas.drawImage(decoded, Offset.zero, Paint());
      if (mode == VisualLayoutMode.document) {
        final documentId = asset.documentId;
        if (documentId == null) {
          throw StateError(strings.visualDocumentMissing);
        }
        final segments = segmentsByDocument[documentId] ??=
            await (repository.db.select(
              repository.db.segments,
            )..where((segment) => segment.documentId.equals(documentId))).get();
        final page = await _prepareDocumentPage(
          repository: repository,
          asset: asset,
          segments: segments,
          source: source,
          direction: direction,
        );
        page.paint(canvas);
        renderedRegions += page.blocks.length;
        overflows += page.overflows;
        unplaced.addAll(page.unplaced);
      } else {
        final regions = await repository.regionsForAsset(asset.id);
        for (final region in regions) {
          if (isLegacyOcrGuide(region)) continue;
          final linked = await repository.segmentsForRegion(region.id);
          final sourceText = linked
              .map((segment) => segment.sourceText)
              .join('\n');
          final text = linked
              .map((segment) => segment.draftText)
              .where((text) => text.isNotEmpty)
              .join('\n');
          if (text.isEmpty) continue;
          final size = Size(
            region.width * asset.width,
            region.height * asset.height,
          );
          final background = _sampleColor(source, region);
          final painter = _TranslationPainter(
            text: text,
            sourceText: sourceText,
            background: background,
            sourceInk: estimateSourceInk(
              source,
              left: region.left,
              top: region.top,
              width: region.width,
              height: region.height,
              background: background,
            ),
            textDirection: direction,
            polygon: _regionPolygon(region),
            document: _isAutomaticPdfRegion(region),
          );
          if (!painter.fits(size)) {
            overflows++;
            // Keep the original page untouched rather than hiding content
            // behind an empty/illegibly small text bubble.
            continue;
          }
          canvas.save();
          canvas.translate(
            region.left * asset.width,
            region.top * asset.height,
          );
          painter.paint(canvas, size);
          canvas.restore();
          renderedRegions++;
        }
      }
      picture = recorder.endRecording();
      rendered = await picture.toImage(asset.width, asset.height);
      final png = await rendered.toByteData(format: ui.ImageByteFormat.png);
      if (png == null) {
        throw StateError(strings.visualEncodeError);
      }
      imageBytes += png.lengthInBytes;
      if (imageBytes > 96 * 1024 * 1024) {
        throw StateError(strings.visualPdfMemoryLimit);
      }
      final pageImage = pdf.MemoryImage(
        png.buffer.asUint8List(png.offsetInBytes, png.lengthInBytes),
      );
      final scale = math.min(1.0, 14400 / math.max(asset.width, asset.height));
      output.addPage(
        pdf.Page(
          pageFormat: PdfPageFormat(asset.width * scale, asset.height * scale),
          margin: pdf.EdgeInsets.zero,
          build: (_) => pdf.Image(pageImage, fit: pdf.BoxFit.fill),
        ),
      );
    } finally {
      rendered?.dispose();
      picture?.dispose();
      decoded?.dispose();
      codec.dispose();
    }
  }
  report(ImportProgress(strings.savingVisualPdf, assets.length, assets.length));
  return (
    bytes: await output.save(),
    overflows: overflows,
    regions: renderedRegions,
    unplaced: unplaced.length,
  );
}

class _PageRangeDialog extends StatefulWidget {
  const _PageRangeDialog({required this.pageCount});

  final int pageCount;

  @override
  State<_PageRangeDialog> createState() => _PageRangeDialogState();
}

class _PageRangeDialogState extends State<_PageRangeDialog> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController(text: '1');
  late final _last = TextEditingController(text: '${widget.pageCount}');

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.pageRange),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(strings.documentPageCount(widget.pageCount)),
              TextFormField(
                controller: _first,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: strings.from),
                validator: (value) {
                  final number = int.tryParse(value ?? '');
                  if (number == null ||
                      number < 1 ||
                      number > widget.pageCount) {
                    return strings.invalidPage;
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _last,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: strings.to),
                validator: (value) {
                  final number = int.tryParse(value ?? '');
                  final start = int.tryParse(_first.text);
                  if (number == null ||
                      number > widget.pageCount ||
                      start == null ||
                      number < start) {
                    return strings.invalidEndPage;
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, (
                int.parse(_first.text),
                int.parse(_last.text),
              ));
            }
          },
          child: Text(strings.continueAction),
        ),
      ],
    );
  }
}

class _RegionPainter extends CustomPainter {
  const _RegionPainter(this.points, this.color);

  final List<Offset> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(points.first.dx * size.width, points.first.dy * size.height);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx * size.width, point.dy * size.height);
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color.withValues(alpha: 0.18));
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _RegionPainter oldDelegate) => true;
}

class _VisualContextDialogState extends ConsumerState<VisualContextDialog> {
  late final _LayoutModeNotifier _layoutMode;
  final Map<String, Future<_PreparedDocumentPage>> _documentPages = {};
  late Future<List<MediaAsset>> _assets;
  Future<List<VisualRegion>>? _regions;
  String? _assetId;
  String? _regionId;
  bool _drawMode = false;
  bool _showTranslation = false;
  Offset? _dragStart;
  Offset? _dragCurrent;
  bool _freeDraw = false;
  MagneticEdgeMap? _magneticEdges;
  String? _magneticAssetId;
  bool _magneticLoading = false;
  int _magneticRequest = 0;
  int _focusSyncRequest = 0;
  Offset? _lastPointer;
  final List<Offset> _drawPoints = [];
  bool _busy = false;
  bool _showRegions = false;
  final TransformationController _imageTransform = TransformationController();
  double _imageScale = 1;
  Size _imageViewport = Size.zero;
  String? _zoomedAssetId;
  final Map<String, Future<List<Segment>>> _linkedSegments = {};
  final Map<String, Future<({Color background, Color foreground})>>
  _sampledBackgrounds = {};

  @override
  void initState() {
    super.initState();
    _layoutMode = ref.read(_layoutModeProvider(widget.documentId));
    _layoutMode.addListener(_onLayoutChanged);
    _reloadAssets();
  }

  void _onLayoutChanged() {
    if (mounted) setState(() => _documentPages.clear());
  }

  void _reloadAssets({String? chooseId}) {
    _assets = ref
        .read(visualAssetRepositoryProvider)
        .assetsForDocument(widget.documentId);
    if (chooseId != null) {
      _assetId = chooseId;
      _reloadRegions(chooseId);
    }
  }

  void _reloadRegions(String assetId, {bool syncFocus = false}) {
    _documentPages.clear();
    if (_magneticAssetId != assetId) {
      _magneticEdges = null;
      _magneticAssetId = null;
      _magneticLoading = false;
      _magneticRequest++;
    }
    if (_zoomedAssetId != assetId) {
      _resetImageZoom();
      _zoomedAssetId = assetId;
    }
    _linkedSegments.clear();
    _regions = ref.read(visualAssetRepositoryProvider).regionsForAsset(assetId);
    if (syncFocus) {
      unawaited(_syncFocusedRegion());
    } else {
      _focusSyncRequest++;
    }
  }

  void _zoomImage(double factor) {
    final nextScale = (_imageScale * factor).clamp(1.0, 5.0);
    final previous = _imageTransform.value;
    final ratio = nextScale / _imageScale;
    final center = _imageViewport.center(Offset.zero);
    final x = center.dx - (center.dx - previous.storage[12]) * ratio;
    final y = center.dy - (center.dy - previous.storage[13]) * ratio;
    _imageTransform.value = Matrix4.diagonal3Values(nextScale, nextScale, 1)
      ..setTranslationRaw(x, y, 0);
    setState(() => _imageScale = nextScale);
  }

  void _resetImageZoom() {
    _imageTransform.value = Matrix4.identity();
    _imageScale = 1;
  }

  @override
  void dispose() {
    _layoutMode.removeListener(_onLayoutChanged);
    _imageTransform.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant VisualContextDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(oldWidget.segments, widget.segments)) {
      _documentPages.clear();
      _linkedSegments.clear();
    }
    if (widget.focusedSegmentId != oldWidget.focusedSegmentId) {
      unawaited(_syncFocusedRegion());
    }
  }

  Future<void> _syncFocusedRegion() async {
    final request = ++_focusSyncRequest;
    final segmentId = widget.focusedSegmentId;
    if (segmentId == null) {
      if (mounted && _regionId != null) {
        setState(() => _regionId = null);
      }
      return;
    }
    try {
      final visualContext = await ref
          .read(visualAssetRepositoryProvider)
          .visualContextForSegment(segmentId);
      if (!mounted ||
          request != _focusSyncRequest ||
          widget.focusedSegmentId != segmentId) {
        return;
      }
      setState(() {
        _regionId = visualContext?.region.id;
        if (visualContext != null && _assetId != visualContext.asset.id) {
          _assetId = visualContext.asset.id;
          _magneticEdges = null;
          _magneticAssetId = null;
          _magneticLoading = false;
          _magneticRequest++;
          _regions = ref
              .read(visualAssetRepositoryProvider)
              .regionsForAsset(visualContext.asset.id);
          _linkedSegments.clear();
        }
      });
    } catch (error) {
      if (mounted) {
        _message(AppLocalizations.of(context)!.visualSyncError('$error'));
      }
    }
  }

  Future<List<Segment>> _segmentsForRegion(String regionId) =>
      _linkedSegments.putIfAbsent(
        regionId,
        () =>
            ref.read(visualAssetRepositoryProvider).segmentsForRegion(regionId),
      );

  Future<_PreparedDocumentPage> _documentPage(MediaAsset asset) {
    final direction = Directionality.of(context);
    final strings = AppLocalizations.of(context)!;
    return _documentPages.putIfAbsent('${asset.id}:$direction', () async {
      final repository = ref.read(visualAssetRepositoryProvider);
      final bytes = await repository.readAssetBytes(asset);
      final decoded = image.decodeImage(bytes);
      if (decoded == null) {
        throw FormatException(strings.visualAnalyzeError(asset.originalName));
      }
      if (decoded.width != asset.width || decoded.height != asset.height) {
        throw StateError(strings.visualDimensionsChanged(asset.originalName));
      }
      return _prepareDocumentPage(
        repository: repository,
        asset: asset,
        segments: widget.segments,
        source: decoded,
        direction: direction,
      );
    });
  }

  Future<void> _import() async {
    if (_busy) return;
    final strings = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final files = await FilePicker.pickFiles(
        dialogTitle: strings.addVisualContext,
        type: FileType.custom,
        allowedExtensions: const [
          'png',
          'jpg',
          'jpeg',
          'cbz',
          'zip',
          'pdf',
          'docx',
          'tex',
        ],
      );
      if (files.isEmpty || !mounted) return;
      final file = files.first;
      final repository = ref.read(visualAssetRepositoryProvider);
      final assets = await withImportProgress(
        context,
        (report) async => file.name.toLowerCase().endsWith('.tex')
            ? await repository.importTexFile(
                projectId: widget.projectId,
                documentId: widget.documentId,
                filePath:
                    file.path ??
                    (throw StateError(strings.fileReadError(file.name))),
              )
            : await _importVisualFile(repository, file, report),
      );
      if (!mounted) return;
      setState(() {
        _assetId = assets.last.id;
        _regionId = null;
        _reloadAssets(chooseId: assets.last.id);
      });
      _message(strings.fileAdded(file.name));
      if (widget.segments.isEmpty) {
        await _extractText();
      }
    } catch (error) {
      if (mounted) {
        _message(strings.fileImportError(localizeVisualError(strings, error)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _extractText() async {
    final strings = AppLocalizations.of(context)!;
    try {
      await extractVisualSegments(
        context,
        ref,
        projectId: widget.projectId,
        documentIds: [widget.documentId],
      );
    } catch (error) {
      if (mounted) {
        _message(
          strings.textExtractionError(localizeVisualError(strings, error)),
        );
      }
    }
  }

  Future<void> _retryExtraction() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _extractText();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportVisualPdf() async {
    if (_busy) return;
    final strings = AppLocalizations.of(context)!;
    final mode = _layoutMode.value;
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.exportVisualPdf),
        content: Text(
          mode == VisualLayoutMode.document
              ? strings.visualDocumentPdfWarning
              : strings.visualPdfWarning,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.preparePdf),
          ),
        ],
      ),
    );
    if (approved != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final repository = ref.read(visualAssetRepositoryProvider);
      final direction = Directionality.of(context);
      final assets = await repository.assetsForDocument(widget.documentId);
      if (assets.isEmpty) throw StateError(strings.noPagesToExport);
      if (!mounted) return;
      final range = await showDialog<(int, int)>(
        context: context,
        builder: (_) => _PageRangeDialog(pageCount: assets.length),
      );
      if (range == null || !mounted) return;
      final selectedAssets = assets.sublist(range.$1 - 1, range.$2);
      final result = await withImportProgress(
        context,
        (report) => buildVisualPdf(
          repository: repository,
          assets: selectedAssets,
          direction: direction,
          strings: strings,
          report: report,
          mode: mode,
        ),
      );
      if (!mounted) return;
      if (result.overflows > 0 || result.unplaced > 0 || result.regions == 0) {
        final proceed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(strings.reviewExport),
            content: Text(
              mode == VisualLayoutMode.document
                  ? strings.visualDocumentStatus(
                      result.regions,
                      result.overflows,
                      result.unplaced,
                    )
                  : result.overflows > 0
                  ? strings.visualPdfOverflow(result.overflows)
                  : strings.visualPdfNoTranslations,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(strings.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(strings.saveAnyway),
              ),
            ],
          ),
        );
        if (proceed != true || !mounted) return;
      }
      final path = await FilePicker.saveFile(
        dialogTitle: strings.exportVisualPdf,
        fileName: 'kotoba-visual-${range.$1}-${range.$2}.pdf',
        bytes: result.bytes,
        mimeType: 'application/pdf',
      );
      if (path != null && mounted) _message(strings.visualPdfExported);
    } catch (error) {
      if (mounted) {
        _message(
          strings.visualPdfExportError(localizeVisualError(strings, error)),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<List<MediaAsset>> _importVisualFile(
    VisualAssetRepository repository,
    PlatformFile file,
    void Function(ImportProgress) report,
  ) async {
    final strings = AppLocalizations.of(context)!;
    final size = await file.length();
    if (size != null && size > VisualAssetRepository.maxInputBytes) {
      throw FormatException(strings.visualFileTooLarge);
    }
    return repository.importFile(
      projectId: widget.projectId,
      documentId: widget.documentId,
      fileName: file.name,
      bytes: Uint8List.fromList(await file.readAsBytes()),
      onProgress: (phase, current, total) => report(
        ImportProgress(
          localizeVisualImportPhase(strings, phase),
          current,
          total,
        ),
      ),
    );
  }

  Future<void> _deleteAsset(MediaAsset asset) async {
    final strings = AppLocalizations.of(context)!;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.deleteVisualPage),
        content: Text(strings.deleteVisualPageWarning(asset.originalName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.delete),
          ),
        ],
      ),
    );
    if (accepted != true || !mounted) return;
    try {
      await ref.read(visualAssetRepositoryProvider).deleteAsset(asset);
      if (!mounted) return;
      setState(() {
        _assetId = null;
        _regionId = null;
        _regions = null;
        _reloadAssets();
      });
      _layoutMode.invalidate();
    } catch (error) {
      if (mounted) _message(strings.deleteVisualPageError('$error'));
    }
  }

  Future<void> _createRegion(Offset end, Size size) async {
    final start = _dragStart;
    if (start == null) return;
    if (_freeDraw && _drawPoints.length >= 10000) {
      _message(AppLocalizations.of(context)!.contourTooLong);
      return;
    }
    final points = _freeDraw
        ? _drawPoints
              .map(
                (point) => Offset(
                  (point.dx / size.width).clamp(0, 1),
                  (point.dy / size.height).clamp(0, 1),
                ),
              )
              .toList()
        : <Offset>[];
    if (_freeDraw && points.length < 3) {
      _message(AppLocalizations.of(context)!.contourNeedsPoints);
      return;
    }
    final left = _freeDraw
        ? points.map((p) => p.dx).reduce(math.min)
        : (math.min(start.dx, end.dx) / size.width).clamp(0.0, 1.0);
    final top = _freeDraw
        ? points.map((p) => p.dy).reduce(math.min)
        : (math.min(start.dy, end.dy) / size.height).clamp(0.0, 1.0);
    final right = _freeDraw
        ? points.map((p) => p.dx).reduce(math.max)
        : (math.max(start.dx, end.dx) / size.width).clamp(0.0, 1.0);
    final bottom = _freeDraw
        ? points.map((p) => p.dy).reduce(math.max)
        : (math.max(start.dy, end.dy) / size.height).clamp(0.0, 1.0);
    final assetId = _assetId;
    if (assetId == null) return;
    try {
      final id = await ref
          .read(visualAssetRepositoryProvider)
          .createRegion(
            assetId: assetId,
            left: left,
            top: top,
            width: right - left,
            height: bottom - top,
            polygon: _freeDraw
                ? [for (final point in points) (x: point.dx, y: point.dy)]
                : null,
          );
      if (!mounted) return;
      setState(() {
        _regionId = id;
        _reloadRegions(assetId);
      });
      if (widget.segments.isNotEmpty) {
        final regions = await _regions!;
        if (!mounted) return;
        final region = regions.firstWhere((region) => region.id == id);
        await _linkSegments(region);
      }
    } catch (error) {
      if (mounted) {
        _message(localizeVisualError(AppLocalizations.of(context)!, error));
      }
    }
  }

  Future<void> _setMagneticMode(MediaAsset asset, bool enabled) async {
    final strings = AppLocalizations.of(context)!;
    if (!enabled) {
      setState(() {
        _magneticRequest++;
        _magneticEdges = null;
        _magneticAssetId = null;
        _magneticLoading = false;
      });
      return;
    }
    final request = ++_magneticRequest;
    setState(() => _magneticLoading = true);
    try {
      final repository = ref.read(visualAssetRepositoryProvider);
      final edges = kIsWeb
          ? await loadMagneticEdgeMapFromBytes(
              await repository.readAssetBytes(asset),
              asset.width,
              asset.height,
            )
          : await loadMagneticEdgeMap(
              await repository.managedPath(asset),
              asset.width,
              asset.height,
            );
      if (!mounted || request != _magneticRequest || _assetId != asset.id) {
        return;
      }
      setState(() {
        _magneticEdges = edges;
        _magneticAssetId = asset.id;
        _magneticLoading = false;
        _freeDraw = true;
      });
    } catch (error) {
      if (!mounted || request != _magneticRequest) return;
      setState(() => _magneticLoading = false);
      _message(strings.magneticLassoError(localizeVisualError(strings, error)));
    }
  }

  void _appendMagneticPoints(Offset position, Size size) {
    final edges = _magneticEdges!;
    final previous = _lastPointer ?? position;
    final distance = (position - previous).distance;
    final steps = math.max(1, (distance * _imageScale / 4).ceil());
    final remaining = 10000 - _drawPoints.length;
    for (var i = 1; i <= math.min(steps, remaining); i++) {
      final point = Offset.lerp(previous, position, i / steps)!;
      final snapped = edges.snap(
        point,
        size,
        radius: 12 * size.width / edges.width / _imageScale,
      );
      if (_drawPoints.isEmpty || (_drawPoints.last - snapped).distance > 0.1) {
        _drawPoints.add(snapped);
      }
    }
    _lastPointer = position;
  }

  Future<void> _linkSegments(VisualRegion region) async {
    final strings = AppLocalizations.of(context)!;
    final repository = ref.read(visualAssetRepositoryProvider);
    final current = await repository.segmentsForRegion(region.id);
    if (!mounted) return;
    final selected = current.map((segment) => segment.id).toList();
    final result = await showDialog<List<String>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(strings.linkToRegion(region.position + 1)),
          content: SizedBox(
            width: 540,
            height: 480,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(strings.linkRegionsHint),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.segments.length,
                    itemBuilder: (context, index) {
                      final segment = widget.segments[index];
                      return CheckboxListTile(
                        value: selected.contains(segment.id),
                        title: Text(
                          '#${index + 1} ${segment.sourceText}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: segment.draftText.isEmpty
                            ? null
                            : Text(
                                segment.draftText,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                        onChanged: (value) => setDialogState(() {
                          if (value == true) {
                            selected.add(segment.id);
                          } else {
                            selected.remove(segment.id);
                          }
                        }),
                      );
                    },
                  ),
                ),
                Text(strings.linkedSegmentsCount(selected.length)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, selected),
              child: Text(strings.saveLinks),
            ),
          ],
        ),
      ),
    );
    if (result == null || !mounted) return;
    try {
      await repository.setSegmentsForRegion(region.id, result);
      _linkedSegments.remove(region.id);
      if (mounted) _layoutMode.invalidate();
    } catch (error) {
      if (mounted) _message(localizeVisualError(strings, error));
    }
  }

  Future<void> _deleteRegion(VisualRegion region) async {
    try {
      await ref.read(visualAssetRepositoryProvider).deleteRegion(region.id);
      if (!mounted) return;
      setState(() {
        if (_regionId == region.id) _regionId = null;
        if (_assetId != null) _reloadRegions(_assetId!);
      });
      _layoutMode.invalidate();
    } catch (error) {
      if (mounted) {
        _message(localizeVisualError(AppLocalizations.of(context)!, error));
      }
    }
  }

  Future<void> _editPolygon(VisualRegion region, MediaAsset asset) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final localPoints = _regionPolygon(region);
      if (localPoints == null) {
        throw StateError(strings.noFreeformContour);
      }
      final repository = ref.read(visualAssetRepositoryProvider);
      final bytes = kIsWeb ? await repository.readAssetBytes(asset) : null;
      final path = kIsWeb ? null : await repository.managedPath(asset);
      if (!mounted) return;
      final saved = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => VisualPolygonEditor(
          imageBytes: bytes,
          imagePath: path,
          imageWidth: asset.width,
          imageHeight: asset.height,
          points: [
            for (final point in localPoints)
              Offset(
                region.left + point.dx * region.width,
                region.top + point.dy * region.height,
              ),
          ],
          onSave: (points) =>
              ref.read(visualAssetRepositoryProvider).updateRegionPolygon(
                region.id,
                [for (final point in points) (x: point.dx, y: point.dy)],
              ),
        ),
      );
      if (saved != true || !mounted) return;
      setState(() {
        _regionId = region.id;
        _sampledBackgrounds.remove('${asset.id}:${region.id}');
        _documentPages.clear();
        _regions = ref
            .read(visualAssetRepositoryProvider)
            .regionsForAsset(asset.id);
      });
      _layoutMode.invalidate();
      _message(strings.contourUpdated);
    } catch (error) {
      if (mounted) {
        _message(
          strings.contourUpdateError(localizeVisualError(strings, error)),
        );
      }
    }
  }

  Future<void> _moveLinkedSegment(
    VisualRegion region,
    List<Segment> linked,
    int from,
    int delta,
  ) async {
    final to = from + delta;
    if (to < 0 || to >= linked.length) return;
    final reordered = linked.map((segment) => segment.id).toList();
    final moved = reordered.removeAt(from);
    reordered.insert(to, moved);
    try {
      await ref
          .read(visualAssetRepositoryProvider)
          .setSegmentsForRegion(region.id, reordered);
      _linkedSegments.remove(region.id);
      if (mounted) _layoutMode.invalidate();
    } catch (error) {
      if (mounted) {
        _message(localizeVisualError(AppLocalizations.of(context)!, error));
      }
    }
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Widget _layoutSelector() {
    final strings = AppLocalizations.of(context)!;
    return PopupMenuButton<VisualLayoutMode>(
      key: const ValueKey('visual-layout-mode'),
      tooltip: strings.visualLayoutMode,
      icon: const Icon(Icons.text_format),
      onSelected: (mode) {
        if (mode == VisualLayoutMode.document) {
          setState(() => _showTranslation = true);
        }
        _layoutMode.value = mode;
      },
      itemBuilder: (_) => [
        CheckedPopupMenuItem(
          value: VisualLayoutMode.comic,
          checked: _layoutMode.value == VisualLayoutMode.comic,
          child: Text(strings.visualLayoutComic),
        ),
        CheckedPopupMenuItem(
          value: VisualLayoutMode.document,
          checked: _layoutMode.value == VisualLayoutMode.document,
          child: Text(strings.visualLayoutDocument),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final dialog = AlertDialog(
      title: Text(strings.visualContext),
      content: SizedBox(
        width: widget.embedded ? double.infinity : 1120,
        height: widget.embedded ? double.infinity : 680,
        child: FutureBuilder<List<MediaAsset>>(
          future: _assets,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text('${snapshot.error}'));
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final assets = snapshot.data!;
            final current =
                assets.where((asset) => asset.id == _assetId).firstOrNull ??
                assets.firstOrNull;
            if (current != null && _assetId == null) {
              _assetId = current.id;
              _reloadRegions(current.id, syncFocus: true);
            }
            final compact =
                widget.compactControls ||
                MediaQuery.sizeOf(context).width < 600;
            final pageSelector = assets.isEmpty
                ? Text(strings.noVisualPages)
                : DropdownButtonFormField<String>(
                    key: ValueKey(current?.id),
                    initialValue: current?.id,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: strings.page,
                      isDense: true,
                    ),
                    items: [
                      for (final asset in assets)
                        DropdownMenuItem(
                          value: asset.id,
                          child: Text(
                            '${asset.pageIndex + 1}. ${asset.originalName}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (id) {
                      if (id == null) return;
                      setState(() {
                        _assetId = id;
                        _regionId = null;
                        _reloadRegions(id, syncFocus: false);
                      });
                    },
                  );
            return Column(
              children: [
                if (compact)
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final narrow = constraints.maxWidth < 360;
                      return Row(
                        children: [
                          Expanded(child: pageSelector),
                          _layoutSelector(),
                          if (!narrow)
                            IconButton(
                              tooltip: strings.addFiles,
                              onPressed: _busy ? null : _import,
                              icon: const Icon(
                                Icons.add_photo_alternate_outlined,
                              ),
                            ),
                          if (!narrow && current != null)
                            IconButton(
                              tooltip: _showRegions
                                  ? strings.viewPage
                                  : strings.balloonsAndSegments,
                              isSelected: _showRegions,
                              onPressed: () =>
                                  setState(() => _showRegions = !_showRegions),
                              icon: Icon(
                                _showRegions
                                    ? Icons.image_outlined
                                    : Icons.forum_outlined,
                              ),
                            ),
                          PopupMenuButton<String>(
                            tooltip: strings.visualOptions,
                            onSelected: (action) {
                              if (action == 'ocr') _retryExtraction();
                              if (action == 'import') _import();
                              if (action == 'regions') {
                                setState(() => _showRegions = !_showRegions);
                              }
                              if (action == 'export') _exportVisualPdf();
                              if (action == 'delete' && current != null) {
                                _deleteAsset(current);
                              }
                              if (action == 'overlay') {
                                setState(
                                  () => _showTranslation = !_showTranslation,
                                );
                              }
                            },
                            itemBuilder: (_) => [
                              if (narrow)
                                PopupMenuItem(
                                  value: 'import',
                                  enabled: !_busy,
                                  child: Text(strings.addFiles),
                                ),
                              if (narrow && current != null)
                                PopupMenuItem(
                                  value: 'regions',
                                  child: Text(
                                    _showRegions
                                        ? strings.viewPage
                                        : strings.balloonsAndSegments,
                                  ),
                                ),
                              if (current != null && widget.segments.isEmpty)
                                PopupMenuItem(
                                  value: 'ocr',
                                  child: Text(strings.extractText),
                                ),
                              if (current != null)
                                PopupMenuItem(
                                  value: 'export',
                                  child: Text(strings.exportVisualPdf),
                                ),
                              PopupMenuItem(
                                value: 'overlay',
                                child: Text(
                                  _showTranslation
                                      ? strings.hideLinkedTranslations
                                      : strings.showLinkedTranslations,
                                ),
                              ),
                              if (current != null)
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text(strings.deletePage),
                                ),
                            ],
                          ),
                        ],
                      );
                    },
                  )
                else ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: widget.embedded
                            ? double.infinity
                            : math.min(
                                440,
                                MediaQuery.sizeOf(context).width - 100,
                              ),
                        child: pageSelector,
                      ),
                      _layoutSelector(),
                      Text(
                        _layoutMode.value == VisualLayoutMode.document
                            ? strings.visualLayoutDocument
                            : strings.visualLayoutComic,
                      ),
                      FilledButton.icon(
                        onPressed: _busy ? null : _import,
                        icon: const Icon(Icons.add_photo_alternate_outlined),
                        label: Text(strings.addFiles),
                      ),
                      if (current != null)
                        TextButton.icon(
                          onPressed: _busy ? null : _exportVisualPdf,
                          icon: const Icon(Icons.picture_as_pdf_outlined),
                          label: Text(strings.exportVisualPdf),
                        ),
                      if (current != null && widget.segments.isEmpty)
                        TextButton.icon(
                          onPressed: _busy ? null : _retryExtraction,
                          icon: const Icon(Icons.document_scanner_outlined),
                          label: Text(strings.extractText),
                        ),
                      if (current != null)
                        IconButton(
                          tooltip: strings.deletePage,
                          onPressed: () => _deleteAsset(current),
                          icon: const Icon(Icons.delete_outline),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(strings.showOverlaySwitch),
                    value: _showTranslation,
                    onChanged: (value) =>
                        setState(() => _showTranslation = value),
                  ),
                ],
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final imageView = current == null
                          ? Center(
                              child: widget.embedded
                                  ? Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.image_outlined,
                                          size: 32,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          strings.addImageHint,
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    )
                                  : Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.image_outlined,
                                          size: 52,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(strings.addImageHint),
                                        const SizedBox(height: 12),
                                        FilledButton(
                                          onPressed: _busy ? null : _import,
                                          child: Text(strings.importImage),
                                        ),
                                      ],
                                    ),
                            )
                          : _imageViewer(
                              current,
                              showRegionToggle: constraints.maxWidth >= 760,
                            );
                      if (constraints.maxWidth < 760) {
                        return Column(
                          children: [
                            if (!compact && current != null)
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: () => setState(
                                    () => _showRegions = !_showRegions,
                                  ),
                                  icon: Icon(
                                    _showRegions
                                        ? Icons.image_outlined
                                        : Icons.forum_outlined,
                                  ),
                                  label: Text(
                                    _showRegions
                                        ? strings.viewPage
                                        : strings.balloonsAndSegments,
                                  ),
                                ),
                              ),
                            Expanded(
                              child: _showRegions && current != null
                                  ? _regionPanel(current)
                                  : imageView,
                            ),
                          ],
                        );
                      }
                      if (_showRegions && current != null) {
                        return Row(
                          children: [
                            Expanded(child: imageView),
                            const VerticalDivider(width: 1),
                            SizedBox(
                              width: math.min(320, constraints.maxWidth * 0.36),
                              child: _regionPanel(current),
                            ),
                          ],
                        );
                      }
                      return imageView;
                    },
                  ),
                ),
              ],
            );
          },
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
        if (!widget.compactControls &&
            MediaQuery.sizeOf(context).width >= 600) ...[
          Text(
            strings.visualContext,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
        ],
        Expanded(child: dialog.content!),
      ],
    );
  }

  Widget _imageViewer(MediaAsset asset, {required bool showRegionToggle}) {
    final strings = AppLocalizations.of(context)!;
    final repository = ref.read(visualAssetRepositoryProvider);
    return FutureBuilder<ImageProvider>(
      future: kIsWeb
          ? repository
                .readAssetBytes(asset)
                .then<ImageProvider>(MemoryImage.new)
          : repository
                .managedPath(asset)
                .then<ImageProvider>((path) => FileImage(File(path))),
      builder: (context, pathSnapshot) {
        if (pathSnapshot.hasError) {
          return Center(child: Text('${pathSnapshot.error}'));
        }
        if (!pathSnapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                if (widget.compactControls ||
                    MediaQuery.sizeOf(context).width < 600)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: strings.drawRegion,
                          isSelected: _drawMode,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          icon: const Icon(Icons.crop_free, size: 21),
                          onPressed: () => setState(() {
                            _drawMode = !_drawMode;
                            if (!_drawMode) {
                              _magneticRequest++;
                              _magneticLoading = false;
                            }
                            _dragStart = null;
                            _dragCurrent = null;
                          }),
                        ),
                        if (_drawMode)
                          PopupMenuButton<String>(
                            tooltip: strings.visualOptions,
                            icon: const Icon(Icons.tune_outlined, size: 21),
                            onSelected: (value) {
                              if (value == 'freeform') {
                                setState(() {
                                  _freeDraw = !_freeDraw;
                                  if (!_freeDraw) {
                                    _magneticRequest++;
                                    _magneticEdges = null;
                                    _magneticAssetId = null;
                                    _magneticLoading = false;
                                  }
                                  _drawPoints.clear();
                                });
                              } else if (value == 'magnetic' &&
                                  !_magneticLoading) {
                                _setMagneticMode(
                                  asset,
                                  !(_magneticEdges != null &&
                                      _magneticAssetId == asset.id),
                                );
                              }
                            },
                            itemBuilder: (_) => [
                              CheckedPopupMenuItem<String>(
                                value: 'freeform',
                                checked: _freeDraw,
                                child: Text(strings.freeform),
                              ),
                              CheckedPopupMenuItem<String>(
                                value: 'magnetic',
                                enabled: !_magneticLoading,
                                checked:
                                    _magneticEdges != null &&
                                    _magneticAssetId == asset.id,
                                child: Text(strings.magneticLasso),
                              ),
                            ],
                          ),
                        const Spacer(),
                        IconButton(
                          tooltip: strings.zoomOut,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          onPressed: !_drawMode && _imageScale > 1
                              ? () => _zoomImage(0.8)
                              : null,
                          icon: const Icon(Icons.zoom_out, size: 21),
                        ),
                        Text(
                          '${(_imageScale * 100).round()}%',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        IconButton(
                          tooltip: strings.zoomIn,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          onPressed: !_drawMode && _imageScale < 5
                              ? () => _zoomImage(1.25)
                              : null,
                          icon: const Icon(Icons.zoom_in, size: 21),
                        ),
                        IconButton(
                          tooltip: strings.fitViewer,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          onPressed: _imageScale == 1 ? null : _resetImageZoom,
                          icon: const Icon(Icons.fit_screen, size: 21),
                        ),
                      ],
                    ),
                  )
                else
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (MediaQuery.sizeOf(context).width < 600)
                        IconButton(
                          tooltip: strings.drawRegion,
                          isSelected: _drawMode,
                          onPressed: () => setState(() {
                            _drawMode = !_drawMode;
                            if (!_drawMode) {
                              _magneticRequest++;
                              _magneticLoading = false;
                            }
                            _dragStart = null;
                            _dragCurrent = null;
                          }),
                          icon: const Icon(Icons.crop_free),
                        )
                      else
                        FilterChip(
                          selected: _drawMode,
                          avatar: const Icon(Icons.crop_free, size: 16),
                          label: Text(strings.drawRegion),
                          onSelected: (value) => setState(() {
                            _drawMode = value;
                            if (!value) {
                              _magneticRequest++;
                              _magneticLoading = false;
                            }
                            _dragStart = null;
                            _dragCurrent = null;
                          }),
                        ),
                      if (_drawMode && MediaQuery.sizeOf(context).width >= 600)
                        Chip(label: Text(strings.dragOnImage)),
                      if (_drawMode)
                        FilterChip(
                          selected: _freeDraw,
                          label: Text(strings.freeform),
                          onSelected: (value) => setState(() {
                            _freeDraw = value;
                            if (!value) {
                              _magneticRequest++;
                              _magneticEdges = null;
                              _magneticAssetId = null;
                              _magneticLoading = false;
                            }
                            _drawPoints.clear();
                          }),
                        ),
                      if (_drawMode)
                        FilterChip(
                          selected:
                              _magneticEdges != null &&
                              _magneticAssetId == asset.id,
                          label: Text(
                            _magneticLoading
                                ? strings.magneticLassoPreparing
                                : strings.magneticLasso,
                          ),
                          onSelected: _magneticLoading
                              ? null
                              : (value) => _setMagneticMode(asset, value),
                        ),
                      if (_drawMode && _magneticEdges != null)
                        Text(strings.magneticLassoHint),
                      if (showRegionToggle)
                        IconButton(
                          tooltip: _showRegions
                              ? strings.viewPage
                              : strings.balloonsAndSegments,
                          isSelected: _showRegions,
                          onPressed: () =>
                              setState(() => _showRegions = !_showRegions),
                          icon: Icon(
                            _showRegions
                                ? Icons.image_outlined
                                : Icons.forum_outlined,
                          ),
                        ),
                      IconButton(
                        tooltip: strings.zoomOut,
                        onPressed: !_drawMode && _imageScale > 1
                            ? () => _zoomImage(0.8)
                            : null,
                        icon: const Icon(Icons.zoom_out),
                      ),
                      Text('${(_imageScale * 100).round()}%'),
                      IconButton(
                        tooltip: strings.zoomIn,
                        onPressed: !_drawMode && _imageScale < 5
                            ? () => _zoomImage(1.25)
                            : null,
                        icon: const Icon(Icons.zoom_in),
                      ),
                      IconButton(
                        tooltip: strings.fitViewer,
                        onPressed: _imageScale == 1 ? null : _resetImageZoom,
                        icon: const Icon(Icons.fit_screen),
                      ),
                    ],
                  ),
                if (_layoutMode.value == VisualLayoutMode.document &&
                    _showTranslation)
                  FutureBuilder<_PreparedDocumentPage>(
                    future: _documentPage(asset),
                    builder: (context, snapshot) => Row(
                      children: [
                        Expanded(
                          child: Text(
                            snapshot.hasError
                                ? strings.regionsLoadError('${snapshot.error}')
                                : snapshot.hasData
                                ? strings.visualDocumentStatus(
                                    snapshot.data!.blocks.length,
                                    snapshot.data!.overflows,
                                    snapshot.data!.unplaced.length,
                                  )
                                : strings.preparingOperation,
                            key: const ValueKey('document-layout-status'),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        IconButton(
                          tooltip: strings.visualLayoutMode,
                          icon: const Icon(Icons.info_outline),
                          onPressed: () => showDialog<void>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text(strings.visualLayoutDocument),
                              content: SingleChildScrollView(
                                child: Text(strings.visualDocumentHint),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text(strings.close),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: ColoredBox(
                        color: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
                        child: LayoutBuilder(
                          builder: (context, viewport) {
                            _imageViewport = Size(
                              viewport.maxWidth,
                              viewport.maxHeight,
                            );
                            // Initially fit the *whole page* inside the
                            // available panel instead of clipping a giant
                            // page to a thin strip on phones.
                            final scale = math.min(
                              math.max(1, viewport.maxWidth) /
                                  math.max(1, asset.width),
                              math.max(1, viewport.maxHeight) /
                                  math.max(1, asset.height),
                            );
                            final width = asset.width * scale;
                            final height = asset.height * scale;
                            if (width <= 0 || height <= 0) {
                              return Center(
                                child: Text(strings.invalidImageSize),
                              );
                            }
                            return InteractiveViewer(
                              transformationController: _imageTransform,
                              alignment: Alignment.topLeft,
                              panEnabled: !_drawMode,
                              scaleEnabled: !_drawMode,
                              minScale: 1,
                              maxScale: 5,
                              clipBehavior: Clip.hardEdge,
                              onInteractionUpdate: (_) {
                                final scale = _imageTransform.value
                                    .getMaxScaleOnAxis()
                                    .clamp(1.0, 5.0);
                                if ((_imageScale - scale).abs() > 0.01) {
                                  setState(() => _imageScale = scale);
                                }
                              },
                              child: Center(
                                child: SizedBox(
                                  width: width,
                                  height: height,
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    dragStartBehavior: DragStartBehavior.down,
                                    onPanStart: _drawMode && !_magneticLoading
                                        ? (details) => setState(() {
                                            _dragStart = details.localPosition;
                                            _dragCurrent =
                                                details.localPosition;
                                            _drawPoints.clear();
                                            _lastPointer =
                                                details.localPosition;
                                            if (_magneticEdges != null) {
                                              _appendMagneticPoints(
                                                details.localPosition,
                                                Size(width, height),
                                              );
                                            } else {
                                              _drawPoints.add(
                                                details.localPosition,
                                              );
                                            }
                                          })
                                        : null,
                                    onPanUpdate: _drawMode && !_magneticLoading
                                        ? (details) => setState(() {
                                            _dragCurrent =
                                                details.localPosition;
                                            if (_freeDraw &&
                                                _drawPoints.length < 10000) {
                                              if (_magneticEdges != null) {
                                                _appendMagneticPoints(
                                                  details.localPosition,
                                                  Size(width, height),
                                                );
                                              } else {
                                                _drawPoints.add(
                                                  details.localPosition,
                                                );
                                              }
                                            }
                                          })
                                        : null,
                                    onPanEnd: _drawMode && !_magneticLoading
                                        ? (details) {
                                            final end = _dragCurrent;
                                            if (end != null) {
                                              _createRegion(
                                                end,
                                                Size(width, height),
                                              );
                                            }
                                            setState(() {
                                              _dragStart = null;
                                              _dragCurrent = null;
                                              _drawPoints.clear();
                                              _lastPointer = null;
                                            });
                                          }
                                        : null,
                                    onPanCancel: _drawMode && !_magneticLoading
                                        ? () => setState(() {
                                            _dragStart = null;
                                            _dragCurrent = null;
                                            _drawPoints.clear();
                                            _lastPointer = null;
                                          })
                                        : null,
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Image(
                                          image: pathSnapshot.data!,
                                          fit: BoxFit.fill,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Center(
                                                    child: Text(
                                                      strings.openImageError(
                                                        '$error',
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                  ),
                                        ),
                                        if (_showTranslation &&
                                            _layoutMode.value ==
                                                VisualLayoutMode.document)
                                          IgnorePointer(
                                            child:
                                                FutureBuilder<
                                                  _PreparedDocumentPage
                                                >(
                                                  future: _documentPage(asset),
                                                  builder:
                                                      (
                                                        context,
                                                        snapshot,
                                                      ) => snapshot.hasData
                                                      ? CustomPaint(
                                                          key: const ValueKey(
                                                            'document-layout-overlay',
                                                          ),
                                                          painter:
                                                              _DocumentPagePainter(
                                                                snapshot.data!,
                                                                asset,
                                                              ),
                                                        )
                                                      : const SizedBox.shrink(),
                                                ),
                                          ),
                                        if (_regions != null)
                                          FutureBuilder<List<VisualRegion>>(
                                            future: _regions,
                                            builder: (context, regionSnapshot) {
                                              if (regionSnapshot.hasError) {
                                                return Center(
                                                  child: Text(
                                                    strings.regionsLoadError(
                                                      '${regionSnapshot.error}',
                                                    ),
                                                  ),
                                                );
                                              }
                                              if (!regionSnapshot.hasData) {
                                                return const SizedBox.shrink();
                                              }
                                              return Stack(
                                                children: [
                                                  for (final region
                                                      in regionSnapshot.data!)
                                                    if (!isLegacyOcrGuide(
                                                      region,
                                                    ))
                                                      Positioned(
                                                        left:
                                                            region.left * width,
                                                        top:
                                                            region.top * height,
                                                        width:
                                                            region.width *
                                                            width,
                                                        height:
                                                            region.height *
                                                            height,
                                                        child: IgnorePointer(
                                                          child:
                                                              _regionPolygon(
                                                                    region,
                                                                  ) !=
                                                                  null
                                                              ? CustomPaint(
                                                                  painter:
                                                                      _showTranslation &&
                                                                          !_drawMode
                                                                      ? null
                                                                      : _RegionPainter(
                                                                          _regionPolygon(
                                                                            region,
                                                                          )!,
                                                                          _regionId ==
                                                                                  region.id
                                                                              ? Colors.orange
                                                                              : Colors.lightBlue,
                                                                        ),
                                                                  child:
                                                                      _showTranslation &&
                                                                          _layoutMode.value ==
                                                                              VisualLayoutMode.comic
                                                                      ? _regionTranslation(
                                                                          region,
                                                                          asset,
                                                                        )
                                                                      : null,
                                                                )
                                                              : DecoratedBox(
                                                                  decoration: BoxDecoration(
                                                                    color:
                                                                        _showTranslation &&
                                                                            !_drawMode
                                                                        ? Colors
                                                                              .transparent
                                                                        : _regionId ==
                                                                              region.id
                                                                        ? Colors.orange.withValues(
                                                                            alpha:
                                                                                0.20,
                                                                          )
                                                                        : Colors.blue.withValues(
                                                                            alpha:
                                                                                0.14,
                                                                          ),
                                                                    border: Border.all(
                                                                      color:
                                                                          _showTranslation &&
                                                                              !_drawMode
                                                                          ? Colors.transparent
                                                                          : _regionId ==
                                                                                region.id
                                                                          ? Colors.orange
                                                                          : Colors.lightBlue,
                                                                      width: 2,
                                                                    ),
                                                                  ),
                                                                  child:
                                                                      _showTranslation &&
                                                                          _layoutMode.value ==
                                                                              VisualLayoutMode.comic
                                                                      ? _regionTranslation(
                                                                          region,
                                                                          asset,
                                                                        )
                                                                      : null,
                                                                ),
                                                        ),
                                                      ),
                                                  if (_freeDraw &&
                                                      _drawPoints.length >= 2)
                                                    Positioned.fill(
                                                      child: IgnorePointer(
                                                        child: CustomPaint(
                                                          painter: _RegionPainter([
                                                            for (final p
                                                                in _drawPoints)
                                                              Offset(
                                                                p.dx / width,
                                                                p.dy / height,
                                                              ),
                                                          ], Colors.orange),
                                                        ),
                                                      ),
                                                    )
                                                  else if (!_freeDraw &&
                                                      _dragStart != null &&
                                                      _dragCurrent != null)
                                                    Positioned.fromRect(
                                                      rect: Rect.fromPoints(
                                                        _dragStart!,
                                                        _dragCurrent!,
                                                      ),
                                                      child: DecoratedBox(
                                                        decoration:
                                                            BoxDecoration(
                                                              color: Colors
                                                                  .orange
                                                                  .withValues(
                                                                    alpha: 0.25,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .orange,
                                                                width: 2,
                                                              ),
                                                            ),
                                                      ),
                                                    ),
                                                ],
                                              );
                                            },
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _regionTranslation(VisualRegion region, MediaAsset asset) =>
      FutureBuilder<List<Segment>>(
        future: _segmentsForRegion(region.id),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return ColoredBox(
              color: Theme.of(context).colorScheme.errorContainer,
              child: const Center(child: Icon(Icons.error_outline)),
            );
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const SizedBox.shrink();
          }
          final linked = snapshot.data!;
          final text = linked
              .map((segment) => segment.draftText)
              .where((value) => value.isNotEmpty)
              .join('\n');
          if (text.isEmpty) return const SizedBox.shrink();
          final sourceText = linked
              .map((segment) => segment.sourceText)
              .join('\n');
          final palette = _sampledBackgrounds.putIfAbsent(
            '${asset.id}:${region.id}',
            () => _sampleRegionPalette(asset, region),
          );
          return FutureBuilder<({Color background, Color foreground})>(
            future: palette,
            builder: (context, colorSnapshot) {
              if (colorSnapshot.hasError) {
                return const SizedBox.shrink();
              }
              final colors = colorSnapshot.data;
              if (colors == null) return const SizedBox.shrink();
              final size = Size(
                region.width * asset.width,
                region.height * asset.height,
              );
              final painter = _TranslationPainter(
                text: text,
                sourceText: sourceText,
                background: colors.background,
                sourceInk: colors.foreground,
                textDirection: Directionality.of(context),
                polygon: _regionPolygon(region),
                document: _isAutomaticPdfRegion(region),
              );
              if (!painter.fits(size)) return const SizedBox.shrink();
              return FittedBox(
                fit: BoxFit.fill,
                child: SizedBox(
                  width: size.width,
                  height: size.height,
                  child: CustomPaint(painter: painter),
                ),
              );
            },
          );
        },
      );

  Future<({Color background, Color foreground})> _sampleRegionPalette(
    MediaAsset asset,
    VisualRegion region,
  ) async {
    final strings = AppLocalizations.of(context)!;
    final bytes = await ref
        .read(visualAssetRepositoryProvider)
        .readAssetBytes(asset);
    final decoded = image.decodeImage(bytes);
    if (decoded == null) {
      throw FormatException(strings.visualAnalyzeError(asset.originalName));
    }
    final background = _sampleColor(decoded, region);
    return (
      background: background,
      foreground: estimateSourceInk(
        decoded,
        left: region.left,
        top: region.top,
        width: region.width,
        height: region.height,
        background: background,
      ),
    );
  }

  Widget _regionPanel(MediaAsset? asset) {
    final strings = AppLocalizations.of(context)!;
    if (asset == null) return const SizedBox.shrink();
    return FutureBuilder<List<VisualRegion>>(
      future: _regions,
      builder: (context, snapshot) {
        if (snapshot.hasError) return Center(child: Text('${snapshot.error}'));
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final regions = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                strings.regionsCount(regions.length),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            Expanded(
              child: regions.isEmpty
                  ? Center(
                      child: Text(
                        strings.emptyRegionHint,
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      itemCount: regions.length,
                      itemBuilder: (context, index) {
                        final region = regions[index];
                        return Card(
                          color: _regionId == region.id
                              ? Theme.of(context).colorScheme.secondaryContainer
                              : null,
                          child: Column(
                            children: [
                              ListTile(
                                dense: true,
                                title: Text(strings.numberedRegion(index + 1)),
                                subtitle: Text(
                                  '${(region.width * 100).round()}% × '
                                  '${(region.height * 100).round()}%',
                                ),
                                onTap: () =>
                                    setState(() => _regionId = region.id),
                                trailing: IconButton(
                                  tooltip: strings.deleteRegion,
                                  onPressed: () => _deleteRegion(region),
                                  icon: const Icon(Icons.close),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () => _linkSegments(region),
                                icon: const Icon(Icons.link),
                                label: Text(strings.linkSegments),
                              ),
                              if (region.polygon != null)
                                TextButton.icon(
                                  onPressed: () => _editPolygon(region, asset),
                                  icon: const Icon(Icons.edit_outlined),
                                  label: Text(strings.editContour),
                                ),
                              FutureBuilder<List<Segment>>(
                                future: _segmentsForRegion(region.id),
                                builder: (context, linkedSnapshot) {
                                  if (!linkedSnapshot.hasData ||
                                      linkedSnapshot.data!.isEmpty) {
                                    return const SizedBox.shrink();
                                  }
                                  final linked = linkedSnapshot.data!;
                                  return Column(
                                    children: [
                                      for (
                                        var linkIndex = 0;
                                        linkIndex < linked.length;
                                        linkIndex++
                                      )
                                        ListTile(
                                          dense: true,
                                          leading: Text('${linkIndex + 1}'),
                                          title: Text(
                                            linked[linkIndex].sourceText,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          selected:
                                              linked[linkIndex].id ==
                                              widget.focusedSegmentId,
                                          onTap: () {
                                            setState(
                                              () => _regionId = region.id,
                                            );
                                            widget.onSegmentFocused?.call(
                                              linked[linkIndex].id,
                                            );
                                          },
                                          trailing: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                tooltip: strings.moveUp,
                                                onPressed: linkIndex == 0
                                                    ? null
                                                    : () => _moveLinkedSegment(
                                                        region,
                                                        linked,
                                                        linkIndex,
                                                        -1,
                                                      ),
                                                icon: const Icon(
                                                  Icons.arrow_upward,
                                                  size: 16,
                                                ),
                                              ),
                                              IconButton(
                                                tooltip: strings.moveDown,
                                                onPressed:
                                                    linkIndex ==
                                                        linked.length - 1
                                                    ? null
                                                    : () => _moveLinkedSegment(
                                                        region,
                                                        linked,
                                                        linkIndex,
                                                        1,
                                                      ),
                                                icon: const Icon(
                                                  Icons.arrow_downward,
                                                  size: 16,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
