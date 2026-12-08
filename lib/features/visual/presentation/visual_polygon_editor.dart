import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'visual_import_localization.dart';

class VisualPolygonEditor extends StatefulWidget {
  const VisualPolygonEditor({
    super.key,
    this.imagePath,
    this.imageBytes,
    required this.imageWidth,
    required this.imageHeight,
    required this.points,
    required this.onSave,
  }) : assert(imagePath != null || imageBytes != null);

  final String? imagePath;
  final Uint8List? imageBytes;
  final int imageWidth;
  final int imageHeight;
  final List<Offset> points;
  final Future<void> Function(List<Offset>) onSave;

  @override
  State<VisualPolygonEditor> createState() => _VisualPolygonEditorState();
}

class _VisualPolygonEditorState extends State<VisualPolygonEditor> {
  late final List<Offset> _points = List.of(widget.points);
  final _transform = TransformationController();
  int? _selected;
  Offset? _dragOriginal;
  bool _navigate = false;
  bool _saving = false;
  String? _error;

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(List.of(_points));
      if (mounted) {
        setState(() => _saving = false);
        await WidgetsBinding.instance.endOfFrame;
        if (mounted) Navigator.pop(context, true);
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = localizeVisualError(
            AppLocalizations.of(context)!,
            error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  void _select(Offset position, Size size) {
    final threshold = 24 / _transform.value.getMaxScaleOnAxis();
    var closest = threshold;
    int? index;
    for (var i = 0; i < _points.length; i++) {
      final point = Offset(
        _points[i].dx * size.width,
        _points[i].dy * size.height,
      );
      final distance = (point - position).distance;
      if (distance <= closest) {
        closest = distance;
        index = i;
      }
    }
    setState(() => _selected = index);
  }

  void _move(Offset position, Size size) {
    final selected = _selected;
    if (selected == null) return;
    setState(() {
      _points[selected] = Offset(
        (position.dx / size.width).clamp(0, 1),
        (position.dy / size.height).clamp(0, 1),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return PopScope(
      canPop: !_saving,
      child: Dialog(
        child: AbsorbPointer(
          absorbing: _saving,
          child: SizedBox(
            width: 900,
            height: math.min(720, MediaQuery.sizeOf(context).height * 0.9),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    strings.editContour,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(strings.polygonEditHint),
                  Wrap(
                    spacing: 4,
                    children: [
                      FilterChip(
                        label: Text(strings.navigate),
                        selected: _navigate,
                        onSelected: (value) =>
                            setState(() => _navigate = value),
                      ),
                      TextButton(
                        onPressed: _selected == null || _points.length >= 10000
                            ? null
                            : () => setState(() {
                                final index = _selected!;
                                final next =
                                    _points[(index + 1) % _points.length];
                                _points.insert(
                                  index + 1,
                                  (_points[index] + next) / 2,
                                );
                                _selected = index + 1;
                              }),
                        child: Text(strings.addPoint),
                      ),
                      TextButton(
                        onPressed: _selected == null || _points.length <= 3
                            ? null
                            : () => setState(() {
                                _points.removeAt(_selected!);
                                _selected = null;
                              }),
                        child: Text(strings.removePoint),
                      ),
                    ],
                  ),
                  Text(
                    _selected == null
                        ? strings.noPointSelected(_points.length)
                        : strings.selectedPoint(_selected! + 1, _points.length),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final scale = math.min(
                          constraints.maxWidth / widget.imageWidth,
                          constraints.maxHeight / widget.imageHeight,
                        );
                        final size = Size(
                          widget.imageWidth * scale,
                          widget.imageHeight * scale,
                        );
                        return InteractiveViewer(
                          transformationController: _transform,
                          constrained: false,
                          minScale: 1,
                          maxScale: 8,
                          panEnabled: _navigate,
                          scaleEnabled: _navigate,
                          onInteractionUpdate: (_) => setState(() {}),
                          child: SizedBox(
                            width: size.width,
                            height: size.height,
                            child: GestureDetector(
                              key: const ValueKey('polygon-editor-image'),
                              behavior: HitTestBehavior.opaque,
                              dragStartBehavior: DragStartBehavior.down,
                              onTapDown: _navigate
                                  ? null
                                  : (details) =>
                                        _select(details.localPosition, size),
                              onPanStart: _navigate
                                  ? null
                                  : (details) {
                                      _select(details.localPosition, size);
                                      _dragOriginal = _selected == null
                                          ? null
                                          : _points[_selected!];
                                    },
                              onPanUpdate: _navigate
                                  ? null
                                  : (details) =>
                                        _move(details.localPosition, size),
                              onPanEnd: _navigate
                                  ? null
                                  : (_) => _dragOriginal = null,
                              onPanCancel: _navigate
                                  ? null
                                  : () {
                                      if (_selected != null &&
                                          _dragOriginal != null) {
                                        setState(
                                          () => _points[_selected!] =
                                              _dragOriginal!,
                                        );
                                      }
                                      _dragOriginal = null;
                                    },
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image(
                                    image: widget.imageBytes != null
                                        ? MemoryImage(widget.imageBytes!)
                                        : FileImage(File(widget.imagePath!)),
                                    fit: BoxFit.fill,
                                    errorBuilder:
                                        (context, error, stackTrace) => Center(
                                          child: Text(
                                            strings.openImageError('$error'),
                                          ),
                                        ),
                                  ),
                                  IgnorePointer(
                                    child: CustomPaint(
                                      painter: _PolygonEditorPainter(
                                        List.of(_points),
                                        _selected,
                                        _transform.value.getMaxScaleOnAxis(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (_error != null)
                    Text(
                      strings.saveContourError(_error!),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  Wrap(
                    alignment: WrapAlignment.end,
                    children: [
                      TextButton(
                        onPressed: _saving
                            ? null
                            : () => Navigator.pop(context),
                        child: Text(strings.cancel),
                      ),
                      FilledButton(
                        onPressed: _saving ? null : _save,
                        child: Text(strings.saveContour),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PolygonEditorPainter extends CustomPainter {
  const _PolygonEditorPainter(this.points, this.selected, this.scale);
  final List<Offset> points;
  final int? selected;
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    Offset at(int index) =>
        Offset(points[index].dx * size.width, points[index].dy * size.height);
    final path = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i < points.length; i++) {
      path.lineTo(at(i).dx, at(i).dy);
    }
    path.close();
    canvas.drawPath(
      path,
      Paint()..color = Colors.orange.withValues(alpha: 0.15),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.deepOrange
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2 / scale,
    );
    if (points.length <= 250) {
      for (var i = 0; i < points.length; i++) {
        canvas.drawCircle(at(i), 3 / scale, Paint()..color = Colors.blue);
      }
    }
    if (selected != null) {
      canvas.drawCircle(at(selected!), 7 / scale, Paint()..color = Colors.red);
    }
  }

  @override
  bool shouldRepaint(covariant _PolygonEditorPainter oldDelegate) => true;
}
