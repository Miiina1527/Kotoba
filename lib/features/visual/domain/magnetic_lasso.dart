import 'dart:io';
import '../data/visual_problem.dart';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as image;

class MagneticEdgeMap {
  const MagneticEdgeMap(this.width, this.height, this.strength);

  final int width;
  final int height;
  final Uint8List strength;

  Offset snap(Offset point, Size canvas, {double radius = 12}) {
    if (canvas.width <= 0 || canvas.height <= 0 || radius <= 0) return point;
    final centerX = point.dx / canvas.width * (width - 1);
    final centerY = point.dy / canvas.height * (height - 1);
    final radiusX = math.min(40.0, radius / canvas.width * (width - 1));
    final radiusY = math.min(40.0, radius / canvas.height * (height - 1));
    final left = (centerX - radiusX).floor().clamp(0, width - 1);
    final right = (centerX + radiusX).ceil().clamp(0, width - 1);
    final top = (centerY - radiusY).floor().clamp(0, height - 1);
    final bottom = (centerY + radiusY).ceil().clamp(0, height - 1);
    var bestScore = 0.0;
    var best = point;
    for (var y = top; y <= bottom; y++) {
      for (var x = left; x <= right; x++) {
        final value = strength[y * width + x];
        if (value < 28) continue;
        final dx = (x - centerX) * canvas.width / (width - 1);
        final dy = (y - centerY) * canvas.height / (height - 1);
        final distance = math.sqrt(dx * dx + dy * dy);
        if (distance > radius) continue;
        final score = value - distance / radius * 90;
        if (score > bestScore) {
          bestScore = score;
          best = Offset(
            x * canvas.width / (width - 1),
            y * canvas.height / (height - 1),
          );
        }
      }
    }
    return best;
  }
}

Future<MagneticEdgeMap> loadMagneticEdgeMap(
  String path,
  int width,
  int height,
) async {
  final file = File(path);
  if (await file.length() > 50 * 1024 * 1024) {
    throw VisualStateError(
      VisualProblemKind.lassoFileLimit,
      'La imagen supera el límite de 50 MB.',
    );
  }
  return loadMagneticEdgeMapFromBytes(await file.readAsBytes(), width, height);
}

Future<MagneticEdgeMap> loadMagneticEdgeMapFromBytes(
  Uint8List bytes,
  int width,
  int height,
) => compute(_createEdgeMap, (bytes: bytes, width: width, height: height));

MagneticEdgeMap _createEdgeMap(
  ({Uint8List bytes, int width, int height}) input,
) {
  if (input.width < 2 ||
      input.height < 2 ||
      input.width * input.height > 12000000) {
    throw VisualStateError(
      VisualProblemKind.lassoPixelLimit,
      'El lazo admite imágenes de hasta 12 millones de píxeles.',
    );
  }
  if (input.bytes.length > 50 * 1024 * 1024) {
    throw VisualStateError(
      VisualProblemKind.lassoFileLimit,
      'La imagen supera el límite de 50 MB.',
    );
  }
  final bytes = input.bytes;
  final decoder = image.findDecoderForData(bytes);
  final info = decoder?.startDecode(bytes);
  if (info == null) {
    throw const VisualFormatException(
      VisualProblemKind.lassoDecode,
      'No se pudo analizar la imagen.',
    );
  }
  if (info.width != input.width || info.height != input.height) {
    throw VisualStateError(
      VisualProblemKind.lassoDimensions,
      'Las dimensiones de la imagen no coinciden con la página.',
    );
  }
  final decoded = decoder!.decodeFrame(0);
  if (decoded == null) {
    throw const VisualFormatException(
      VisualProblemKind.lassoDecode,
      'No se pudo analizar la imagen.',
    );
  }
  final oriented = image.bakeOrientation(decoded);
  if (oriented.width != input.width || oriented.height != input.height) {
    throw VisualStateError(
      VisualProblemKind.lassoDimensions,
      'Las dimensiones de la imagen no coinciden con la página.',
    );
  }
  final factor = math.min(
    1.0,
    1000 / math.max(oriented.width, oriented.height),
  );
  final width = math.max(2, (oriented.width * factor).round());
  final height = math.max(2, (oriented.height * factor).round());
  final scaled = factor < 1
      ? image.copyResize(
          oriented,
          width: width,
          height: height,
          interpolation: image.Interpolation.average,
        )
      : oriented;
  final luminance = Uint8List(width * height);
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      final pixel = scaled.getPixel(x, y);
      luminance[y * width +
          x] = (pixel.r * 0.299 + pixel.g * 0.587 + pixel.b * 0.114)
          .round()
          .clamp(0, 255);
    }
  }
  final strengths = Uint8List(width * height);
  for (var y = 1; y < height - 1; y++) {
    for (var x = 1; x < width - 1; x++) {
      final i = y * width + x;
      final gx =
          -luminance[i - width - 1] +
          luminance[i - width + 1] -
          2 * luminance[i - 1] +
          2 * luminance[i + 1] -
          luminance[i + width - 1] +
          luminance[i + width + 1];
      final gy =
          -luminance[i - width - 1] -
          2 * luminance[i - width] -
          luminance[i - width + 1] +
          luminance[i + width - 1] +
          2 * luminance[i + width] +
          luminance[i + width + 1];
      strengths[i] = (math.sqrt(gx * gx + gy * gy) / 4).round().clamp(0, 255);
    }
  }
  return MagneticEdgeMap(width, height, strengths);
}
