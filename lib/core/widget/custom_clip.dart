import 'package:fitness_app/core/utills/app_color.dart';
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

class ConnectionLinesPainter extends CustomPainter {
  final List<String> areas;

  ConnectionLinesPainter({required this.areas});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = AppColor.bodyPointLineColor
          ..strokeWidth = 1.5
          ..style = PaintingStyle.stroke;

    final dotPaint =
        Paint()
          ..color = AppColor.bodyPointLineColor
          ..style = PaintingStyle.fill;

    // Button measurements
    final buttonHeight = 48.0;
    final buttonSpacing = 20.0;

    // Calculate total height and starting position
    final totalButtonsHeight =
        (areas.length * buttonHeight) + ((areas.length - 1) * buttonSpacing);
    final startY = (size.height - totalButtonsHeight) / 2;

    // Connection points mapping to body parts on the image
    // Adjusted based on your screenshot
    final List<Map<String, double>> connections = [
      {
        'startYOffset': buttonHeight / 2, // Full Body -> Head/Upper body
        'endX': size.width * 0.58,
        'endY': size.height * 0.28,
      },
      {
        'startYOffset': buttonHeight / 6, // Shoulders
        'endX': size.width * 0.6,
        'endY': size.height * 0.27,
      },
      {
        'startYOffset': buttonHeight / 4, // Chest
        'endX': size.width * 0.65,
        'endY': size.height * 0.28,
      },
      {
        'startYOffset': buttonHeight / 2, // Arms
        'endX': size.width * 0.6,
        'endY': size.height * 0.35,
      },
      {
        'startYOffset': buttonHeight / 2, // Back
        'endX': size.width * 0.6,
        'endY': size.height * 0.47,
      },
      {
        'startYOffset': buttonHeight / 2, // Stomach
        'endX': size.width * 0.7,
        'endY': size.height * 0.45,
      },
      {
        'startYOffset': buttonHeight / 1, // Legs
        'endX': size.width * 0.6,
        'endY': size.height * 0.6,
      },
    ];

    // Draw connections for each body part
    for (int i = 0; i < connections.length && i < areas.length; i++) {
      // Skip drawing line and dot for "Full Body"
      if (i == 0) continue;

      final connection = connections[i];

      // Calculate button's vertical center position
      final buttonCenterY =
          startY +
          (i * (buttonHeight + buttonSpacing)) +
          connection['startYOffset']!;

      // Start point: right edge of button area
      final startX = size.width * 0.38;
      final startOffset = Offset(startX, buttonCenterY);

      // End point: body part location
      final endOffset = Offset(connection['endX']!, connection['endY']!);

      // Draw line
      canvas.drawLine(startOffset, endOffset, paint);

      // Draw dot at end point
      canvas.drawCircle(endOffset, 4, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
