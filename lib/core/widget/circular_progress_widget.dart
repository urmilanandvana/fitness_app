import 'dart:math';
import 'package:fitness_app/core/utills/app_color.dart';
import 'package:flutter/material.dart';

class CustomCircularLoader extends StatefulWidget {
  final Color? color;
  const CustomCircularLoader({super.key, this.color});

  @override
  State<CustomCircularLoader> createState() => _CustomCircularLoaderState();
}

class _CustomCircularLoaderState extends State<CustomCircularLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: CustomPaint(
        size: const Size(50, 50),
        painter: _LoaderPainter(color: widget.color),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _LoaderPainter extends CustomPainter {
  Color? color;
  _LoaderPainter({this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 6.0;

    final rect = Offset.zero & size;

    final gradient = SweepGradient(
      startAngle: 0,
      endAngle: pi * 2,
      colors: [
        color ?? AppColor.whiteColor,
        (color ?? AppColor.whiteColor).withOpacity(0.0),
      ],
    );

    final paint =
        Paint()
          ..shader = gradient.createShader(rect)
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = strokeWidth;

    final startAngle = pi * 0.2;
    final sweepAngle = pi * 1.4;

    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      startAngle,
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
