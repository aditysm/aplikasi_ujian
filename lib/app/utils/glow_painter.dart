import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:flutter/material.dart';

class GlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final isDark = AllMaterial.themeMode.value == ThemeMode.dark;

    void drawOvalGlow(Offset center, double width, double height, Color color,
        double opacity) {
      final rect =
          Rect.fromCenter(center: center, width: width, height: height);
      final paint = Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 0.5,
          colors: [
            color.withOpacity(opacity),
            Colors.transparent,
          ],
          stops: const [0.0, 1.0],
        ).createShader(rect);
      canvas.drawOval(rect, paint);
    }

    drawOvalGlow(
      Offset(size.width * 0.18, size.height * 0.35),
      size.width * 0.25,
      size.height * 0.5,
      isDark ? Colors.indigo : Color(0xFF4F8BFF),
      0.10,
    );

    drawOvalGlow(
      Offset(size.width * 0.82, size.height * 0.65),
      size.width * 0.30,
      size.height * 0.6,
      isDark ? Colors.blueAccent : Color(0xFF3673FF),
      0.12,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
