import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';

class QrMatrixBox extends StatelessWidget {
  const QrMatrixBox({super.key, required this.payload, this.sizeFactor = 0.46});

  final String payload;
  final double sizeFactor;

  @override
  Widget build(BuildContext context) {
    final double size = (sizeFactor.w).clamp(150.0, 250.0);

    return Container(
      width: size,
      height: size,
      color: Colors.white,
      padding: const EdgeInsets.all(8),
      child: CustomPaint(painter: _QrPatternPainter(payload.hashCode)),
    );
  }
}

class _QrPatternPainter extends CustomPainter {
  const _QrPatternPainter(this.seed);

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    const grid = 25;
    final cell = size.width / grid;
    final black = Paint()..color = Colors.black;
    final white = Paint()..color = Colors.white;

    int state = seed.abs();
    for (int r = 0; r < grid; r++) {
      for (int c = 0; c < grid; c++) {
        final finder = (r < 8 && (c < 8 || c >= grid - 8)) || (r >= grid - 8 && c < 8);
        state = (state * 1103515245 + 12345) & 0x7fffffff;
        if (!finder && (state >> 16).isEven) {
          canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell + 0.3, cell + 0.3), black);
        }
      }
    }

    for (final o in const [Offset(0, 0), Offset(grid - 7, 0), Offset(0, grid - 7)]) {
      Rect box(double inset) => Rect.fromLTWH(
            (o.dx + inset) * cell,
            (o.dy + inset) * cell,
            (7 - inset * 2) * cell,
            (7 - inset * 2) * cell,
          );
      canvas.drawRect(box(0), black);
      canvas.drawRect(box(1), white);
      canvas.drawRect(box(2), black);
    }
  }

  @override
  bool shouldRepaint(covariant _QrPatternPainter oldDelegate) => oldDelegate.seed != seed;
}
