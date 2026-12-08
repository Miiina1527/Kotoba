import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum LogoProblem { unsupportedFormat, missingOrLarge, invalidPreference }

class LogoFormatException extends FormatException {
  const LogoFormatException(this.problem, super.message);
  final LogoProblem problem;
}

class AppLogoStore {
  AppLogoStore._();

  static final ValueNotifier<String?> path = ValueNotifier(null);
  static final ValueNotifier<Uint8List?> webImage = ValueNotifier(null);
  static const _webLogoKey = 'kotoba.logo';
  static Future<void>? _initialization;

  static Future<void> initialize() =>
      _initialization ??= kIsWeb ? _loadWebLogo() : _loadSavedLogo();

  static Future<void> setFromBytes(String name, Uint8List bytes) async {
    final extension = name.split('.').last.toLowerCase();
    if (!const {'png', 'jpg', 'jpeg', 'webp'}.contains(extension)) {
      throw const LogoFormatException(
        LogoProblem.unsupportedFormat,
        'El logo debe ser PNG, JPG o WebP.',
      );
    }
    if (bytes.isEmpty || bytes.length > 20 * 1024 * 1024) {
      throw const LogoFormatException(
        LogoProblem.missingOrLarge,
        'La imagen no existe o supera 20 MB.',
      );
    }
    final preferences = await SharedPreferences.getInstance();
    if (!await preferences.setString(_webLogoKey, base64Encode(bytes))) {
      throw StateError('No se pudo guardar el logo.');
    }
    webImage.value = bytes;
  }

  static Future<void> _loadWebLogo() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_webLogoKey);
    if (saved != null) webImage.value = base64Decode(saved);
  }

  static Future<void> setFromFile(String sourcePath) async {
    final source = File(sourcePath);
    final extension = sourcePath.split('.').last.toLowerCase();
    if (!const {'png', 'jpg', 'jpeg', 'webp'}.contains(extension)) {
      throw const LogoFormatException(
        LogoProblem.unsupportedFormat,
        'El logo debe ser PNG, JPG o WebP.',
      );
    }
    if (!await source.exists() || await source.length() > 20 * 1024 * 1024) {
      throw const LogoFormatException(
        LogoProblem.missingOrLarge,
        'La imagen no existe o supera 20 MB.',
      );
    }

    final directory = await _brandingDirectory();
    await directory.create(recursive: true);
    final name =
        'kotoba-logo-${DateTime.now().microsecondsSinceEpoch}.$extension';
    final destination = File('${directory.path}${Platform.pathSeparator}$name');
    await source.copy(destination.path);
    final marker = File('${directory.path}${Platform.pathSeparator}logo.txt');
    await marker.writeAsString(name, flush: true);
    path.value = destination.path;
  }

  static Future<void> clear() async {
    if (kIsWeb) {
      final preferences = await SharedPreferences.getInstance();
      if (!await preferences.remove(_webLogoKey)) {
        throw StateError('No se pudo eliminar el logo.');
      }
      webImage.value = null;
      return;
    }
    final directory = await _brandingDirectory();
    final marker = File('${directory.path}${Platform.pathSeparator}logo.txt');
    if (await marker.exists()) {
      final name = (await marker.readAsString()).trim();
      if (_isManagedName(name)) {
        final imageFile = File(
          '${directory.path}${Platform.pathSeparator}$name',
        );
        if (await imageFile.exists()) await imageFile.delete();
      }
      await marker.delete();
    }
    path.value = null;
  }

  static Future<void> _loadSavedLogo() async {
    final directory = await _brandingDirectory();
    final marker = File('${directory.path}${Platform.pathSeparator}logo.txt');
    if (!await marker.exists()) return;
    final name = (await marker.readAsString()).trim();
    if (!_isManagedName(name)) {
      throw const LogoFormatException(
        LogoProblem.invalidPreference,
        'La preferencia del logo no es valida.',
      );
    }
    final imageFile = File('${directory.path}${Platform.pathSeparator}$name');
    if (await imageFile.exists()) path.value = imageFile.path;
  }

  static bool _isManagedName(String name) =>
      RegExp(r'^kotoba-logo-\d+\.(png|jpe?g|webp)$').hasMatch(name);

  static Future<Directory> _brandingDirectory() async {
    final support = await getApplicationSupportDirectory();
    return Directory('${support.path}${Platform.pathSeparator}kotoba_branding');
  }
}

class KotobaLogo extends StatelessWidget {
  const KotobaLogo({super.key, this.size = 32});

  final double size;

  @override
  Widget build(BuildContext context) => kIsWeb
      ? ValueListenableBuilder<Uint8List?>(
          valueListenable: AppLogoStore.webImage,
          builder: (context, bytes, _) => bytes == null
              ? _fallback()
              : Image.memory(
                  bytes,
                  width: size,
                  height: size,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => _fallback(),
                ),
        )
      : ValueListenableBuilder<String?>(
          valueListenable: AppLogoStore.path,
          builder: (context, customPath, _) {
            if (customPath != null) {
              return Image.file(
                File(customPath),
                width: size,
                height: size,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => _fallback(),
              );
            }
            return _fallback();
          },
        );

  Widget _fallback() => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _KotobaLogoPainter()),
  );
}

class _KotobaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.44;
    final ink = Paint()
      ..color = const Color(0xffad302b)
      ..strokeWidth = size.width * 0.065
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, ink);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-0.08);
    final text = TextPainter(
      text: TextSpan(
        text: '言\n葉',
        style: TextStyle(
          color: ink.color,
          fontSize: size.width * 0.36,
          fontWeight: FontWeight.w900,
          height: 0.95,
          fontFamilyFallback: const ['Yu Mincho', 'Noto Serif CJK JP', 'serif'],
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();
    text.paint(canvas, Offset(-text.width / 2, -text.height / 2));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _KotobaLogoPainter oldDelegate) => false;
}
