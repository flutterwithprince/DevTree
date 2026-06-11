import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TreeConnectionPainter extends CustomPainter {
  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..shader = const LinearGradient(
        colors: [
          AppColors.primary,
          AppColors.accent,
        ],
      ).createShader(
        Rect.fromLTWH(
          0,
          0,
          size.width,
          size.height,
        ),
      );

    final path = Path();

    path.moveTo(
      size.width / 2,
      0,
    );

    path.lineTo(
      size.width / 2,
      size.height,
    );

    canvas.drawPath(
      path,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
