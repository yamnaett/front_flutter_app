import 'package:flutter/material.dart';

class GradientMeshBackground extends StatelessWidget {
  const GradientMeshBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF667EEA),
            Color(0xFF764BA2),
            Color(0xFFF093FB),
            Color(0xFFF5576C),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: CustomPaint(
        painter: _MeshPainter(),
        size: Size.infinite,
      ),
    );
  }
}

class _MeshPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const RadialGradient(
        colors: [
          Color(0x66FFFFFF),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: size.center(Offset.zero),
        radius: size.shortestSide * 0.6,
      ));
    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

