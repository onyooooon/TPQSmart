import 'dart:math' as math;
import 'package:flutter/material.dart';

class StarPainter extends CustomPainter {
  final List<Offset> stars;
  final List<double> sizes;
  final double progress;

  StarPainter({
    required this.stars,
    required this.sizes,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final whitePaint = Paint()..color = Colors.white;
    final yellowPaint = Paint()..color = Colors.yellow;

    for (int i = 0; i < stars.length; i++) {
      final offset = Offset(
        stars[i].dx * size.width,
        stars[i].dy * size.height,
      );

      final opacity =
          0.3 + (math.sin(progress * 2 * math.pi + i) + 1) / 2 * 0.7;

      final p = (i % 4 == 0) ? whitePaint : yellowPaint;
      p.color = p.color.withAlpha((opacity * 255).clamp(0, 255).round());

      canvas.drawCircle(offset, sizes[i], p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
