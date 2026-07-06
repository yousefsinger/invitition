import 'dart:math';
import 'package:flutter/material.dart';

class GoldenLeavesEffect extends StatefulWidget {
  const GoldenLeavesEffect({super.key});

  @override
  State<GoldenLeavesEffect> createState() =>
      _GoldenLeavesEffectState();
}

class _GoldenLeavesEffectState
    extends State<GoldenLeavesEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: controller,
        builder: (_, __) {
          return CustomPaint(
            painter: _LeavesPainter(
              controller.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _LeavesPainter extends CustomPainter {
  final double progress;

  _LeavesPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(
        0xFFD4AF37,
      ).withOpacity(.22);

    for (int i = 0; i < 25; i++) {
      final random = Random(i);

      final x =
          random.nextDouble() * size.width;

      final startY =
          random.nextDouble() * size.height;

      final y =
          (startY + progress * size.height) %
              size.height;

      final leafSize =
          3 + random.nextDouble() * 6;

      canvas.save();

      canvas.translate(x, y);

      canvas.rotate(
        progress * pi * 2 + i,
      );

      final path = Path();

      path.moveTo(0, -leafSize);

      path.quadraticBezierTo(
        leafSize,
        0,
        0,
        leafSize,
      );

      path.quadraticBezierTo(
        -leafSize,
        0,
        0,
        -leafSize,
      );

      canvas.drawPath(path, paint);

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(
      covariant CustomPainter oldDelegate,
      ) {
    return true;
  }
}