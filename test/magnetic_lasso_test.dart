import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:kotoba/features/visual/domain/magnetic_lasso.dart';

void main() {
  test('ajusta al borde cercano y no mueve puntos sin contraste', () async {
    final directory = await Directory.systemTemp.createTemp('kotoba-magnetic-');
    try {
      final page = image.Image(width: 200, height: 200);
      image.fill(page, color: image.ColorRgb8(255, 255, 255));
      image.fillRect(
        page,
        x1: 50,
        y1: 40,
        x2: 150,
        y2: 160,
        color: image.ColorRgb8(0, 0, 0),
      );
      final path = '${directory.path}${Platform.pathSeparator}page.png';
      await File(path).writeAsBytes(image.encodePng(page));
      final edges = await loadMagneticEdgeMap(path, 200, 200);
      const size = Size(200, 200);
      final snapped = edges.snap(const Offset(44, 100), size);
      expect(snapped.dx, inInclusiveRange(48, 51));
      expect(snapped.dy, closeTo(100, 1));
      expect(edges.snap(const Offset(20, 100), size), const Offset(20, 100));
      final smallerRadius = edges.snap(const Offset(44, 100), size, radius: 3);
      expect(smallerRadius, const Offset(44, 100));
      await expectLater(loadMagneticEdgeMap(path, 300, 200), throwsStateError);
      await expectLater(
        loadMagneticEdgeMap(path, 5000, 5000),
        throwsStateError,
      );
      await expectLater(
        loadMagneticEdgeMap(
          '${directory.path}${Platform.pathSeparator}missing.png',
          200,
          200,
        ),
        throwsA(isA<FileSystemException>()),
      );
    } finally {
      await directory.delete(recursive: true);
    }
  });
}
