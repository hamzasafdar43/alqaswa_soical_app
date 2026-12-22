import 'package:flutter/material.dart';

import '../theme.dart';

enum LogoShape { roundedSquare, square, circle, none }

/// The Al-Qaswa Social mark: a speech bubble (sharing) holding a crescent
/// and a guiding star. Drawn on a 1024 × 1024 grid so it stays sharp at
/// every size; the same painter renders the launcher icon PNGs.
class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 34,
    this.shape = LogoShape.roundedSquare,
    this.inverted = false,
    this.markScale = 1,
  });

  final double size;
  final LogoShape shape;

  /// Cream tile with a brown bubble, for dark backgrounds.
  final bool inverted;

  /// Shrinks the bubble inside the tile (used for adaptive icon foregrounds).
  final double markScale;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Al-Qaswa Social',
      image: true,
      child: CustomPaint(
        size: Size.square(size),
        painter: AppLogoPainter(
            shape: shape, inverted: inverted, markScale: markScale),
      ),
    );
  }
}

class AppLogoPainter extends CustomPainter {
  AppLogoPainter({
    this.shape = LogoShape.roundedSquare,
    this.inverted = false,
    this.markScale = 1,
  });

  final LogoShape shape;
  final bool inverted;
  final double markScale;

  @override
  void paint(Canvas canvas, Size size) {
    final tile = inverted ? AppColors.paper : AppColors.brandDeep;
    final bubble = inverted ? AppColors.brandDeep : AppColors.paper;
    final star = inverted ? AppColors.paper : AppColors.teal;

    canvas.save();
    canvas.scale(size.width / 1024, size.height / 1024);

    final bg = Paint()..color = tile;
    switch (shape) {
      case LogoShape.roundedSquare:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
              const Rect.fromLTWH(0, 0, 1024, 1024), const Radius.circular(230)),
          bg,
        );
      case LogoShape.square:
        canvas.drawRect(const Rect.fromLTWH(0, 0, 1024, 1024), bg);
      case LogoShape.circle:
        canvas.drawCircle(const Offset(512, 512), 512, bg);
      case LogoShape.none:
        break;
    }

    // Scale the mark around the centre of the tile.
    canvas.translate(512, 512);
    canvas.scale(markScale);
    canvas.translate(-512, -512);

    final cream = Paint()..color = bubble;
    final brown = Paint()..color = tile;

    // Speech bubble with its tail.
    canvas.drawCircle(const Offset(512, 490), 300, cream);
    canvas.drawPath(
      Path()
        ..moveTo(330, 720)
        ..lineTo(250, 840)
        ..lineTo(470, 775)
        ..close(),
      cream,
    );

    // Crescent: a disc with an offset disc cut out of it.
    canvas.drawCircle(const Offset(500, 490), 175, brown);
    canvas.drawCircle(const Offset(570, 440), 150, cream);

    // Four-point star.
    canvas.drawPath(
      Path()
        ..moveTo(640, 358)
        ..quadraticBezierTo(640, 400, 682, 400)
        ..quadraticBezierTo(640, 400, 640, 442)
        ..quadraticBezierTo(640, 400, 598, 400)
        ..quadraticBezierTo(640, 400, 640, 358)
        ..close(),
      Paint()..color = star,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant AppLogoPainter old) =>
      old.shape != shape || old.inverted != inverted || old.markScale != markScale;
}
