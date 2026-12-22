// Renders the app logo to PNG files used for the launcher icons.
// Run:  flutter test tool/render_logo_test.dart
// Then: dart run flutter_launcher_icons
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:social_app/widgets/app_logo.dart';

Future<void> _render(String path, AppLogoPainter painter) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  painter.paint(canvas, const Size(1024, 1024));
  final image = await recorder.endRecording().toImage(1024, 1024);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File(path);
  await file.parent.create(recursive: true);
  await file.writeAsBytes(bytes!.buffer.asUint8List());
}

void main() {
  test('render launcher icon PNGs', () async {
    // Full-bleed square: iOS adds its own rounded mask.
    await _render('assets/icon/app_icon.png',
        AppLogoPainter(shape: LogoShape.square));
    // Android adaptive icon foreground: mark only, inside the safe zone.
    await _render('assets/icon/app_icon_foreground.png',
        AppLogoPainter(shape: LogoShape.none, markScale: 0.72));
    // Rounded logo for use in docs and the store listing.
    await _render('assets/icon/app_logo_rounded.png', AppLogoPainter());
  });
}
