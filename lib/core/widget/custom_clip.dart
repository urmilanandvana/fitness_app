import 'package:flutter/material.dart';

/// Creates an inward (concave) curve at the top
class TopInsideCurveClipper extends CustomClipper<Path> {
  final double curveHeight;
  TopInsideCurveClipper({this.curveHeight = 80});

  @override
  Path getClip(Size size) {
    final Path path = Path();

    // Start from top-left
    path.moveTo(0, curveHeight);

    // Inward concave arc
    path.arcToPoint(
      Offset(size.width, curveHeight),
      radius: Radius.circular(size.width * 1.2),
      clockwise: false, // false = inward curve
    );

    // Complete the rectangle
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
