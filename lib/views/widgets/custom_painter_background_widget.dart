import 'package:flutter/material.dart';
import 'package:rick_and_morty/utils/custom_colors.dart';

class CustomPainterBackgroundWidget extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final solidPaint = Paint()
      ..color = CustomColors.darkMossGreenColor
      ..style = PaintingStyle.fill
      ..strokeWidth = 3;

    final softPaint = Paint()
      ..color = CustomColors.darkTealGreenColor
      ..style = PaintingStyle.fill
      ..strokeWidth = 3
      ..colorFilter = ColorFilter.mode(
        Colors.white.withValues(alpha: .1),
        BlendMode.colorDodge,
      );

    softPaint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 15.0);

    final double circleRadius = 200;

    canvas.drawPaint(solidPaint);

    canvas.drawCircle(
      Offset((size.width / 2) - (-circleRadius), 10),
      circleRadius,
      softPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
