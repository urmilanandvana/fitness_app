// import 'package:fitness_app/core/utills/app_color.dart';
// import 'package:fitness_app/core/utills/app_spacing.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// // This widget replaces the 'area' section in your PageView
// class FocusAreaSelector extends StatelessWidget {
//   final List<String> areas;
//   final String? selectedArea;
//   final Function(String) onAreaSelected;

//   const FocusAreaSelector({
//     Key? key,
//     required this.areas,
//     required this.selectedArea,
//     required this.onAreaSelected,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Row(
//           children: [
//             // Left side - Body part buttons
//             Expanded(
//               flex: 2,
//               child: Padding(
//                 padding: EdgeInsets.only(left: 20.w),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children:
//                       areas.asMap().entries.map((entry) {
//                         final area = entry.value;
//                         final isSelected = selectedArea == area;
//                         return Padding(
//                           padding: EdgeInsets.only(bottom: 20.h),
//                           child: GestureDetector(
//                             onTap: () => onAreaSelected(area),
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 200),
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: 24.w,
//                                 vertical: 14.h,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: isSelected ? Colors.black : Colors.white,
//                                 borderRadius: BorderRadius.circular(12.r),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.08),
//                                     blurRadius: 8,
//                                     offset: const Offset(0, 2),
//                                   ),
//                                 ],
//                               ),
//                               child: Text(
//                                 area,
//                                 style: TextStyle(
//                                   fontSize: 16.sp,
//                                   fontWeight: FontWeight.w600,
//                                   color:
//                                       isSelected ? Colors.white : Colors.black,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                 ),
//               ),
//             ),
//             Expanded(
//               flex: 3,
//               child: Image.asset(
//                 "assets/images/boy.png",
//                 height: 1.sh,
//                 width: 1.sw,
//                 fit: BoxFit.contain,
//               ),
//             ),
//             AppSpacing.w20,
//           ],
//         ),
//         Positioned.fill(
//           child: CustomPaint(painter: ConnectionLinesPainter(areas: areas)),
//         ),
//       ],
//     );
//   }
// }

// class ConnectionLinesPainter extends CustomPainter {
//   final List<String> areas;

//   ConnectionLinesPainter({required this.areas});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint =
//         Paint()
//           ..color = AppColor.bodyPointLineColor
//           ..strokeWidth = 1.5
//           ..style = PaintingStyle.stroke;

//     final dotPaint =
//         Paint()
//           ..color = AppColor.bodyPointLineColor
//           ..style = PaintingStyle.fill;

//     // Button measurements
//     final buttonHeight = 48.0;
//     final buttonSpacing = 20.0;

//     // Calculate total height and starting position
//     final totalButtonsHeight =
//         (areas.length * buttonHeight) + ((areas.length - 1) * buttonSpacing);
//     final startY = (size.height - totalButtonsHeight) / 2;

//     final List<Map<String, double>> connections = [
//       {
//         'startYOffset': buttonHeight / 3, // Full Body -> Head/Upper body
//         'endX': size.width * 0.1,
//         'endY': size.height * 0.28,
//       },
//       {
//         'startYOffset': buttonHeight / 6, // Shoulders
//         'endX': size.width * 0.6,
//         'endY': size.height * 0.27,
//       },
//       {
//         'startYOffset': buttonHeight / 4, // Chest
//         'endX': size.width * 0.65,
//         'endY': size.height * 0.28,
//       },
//       {
//         'startYOffset': buttonHeight / 2, // Arms
//         'endX': size.width * 0.58,
//         'endY': size.height * 0.50,
//       },
//       {
//         'startYOffset': buttonHeight / 2, // Back
//         'endX': size.width * 0.58,
//         'endY': size.height * 0.58,
//       },
//       {
//         'startYOffset': buttonHeight / 2, // Stomach
//         'endX': size.width * 0.58,
//         'endY': size.height * 0.66,
//       },
//       {
//         'startYOffset': buttonHeight / 2, // Legs
//         'endX': size.width * 0.58,
//         'endY': size.height * 0.78,
//       },
//     ];

//     // Draw connections for each body part
//     for (int i = 0; i < connections.length && i < areas.length; i++) {
//       final connection = connections[i];

//       // Calculate button's vertical center position
//       final buttonCenterY =
//           startY +
//           (i * (buttonHeight + buttonSpacing)) +
//           connection['startYOffset']!;

//       // Start point: right edge of button area
//       final startX = size.width * 0.38;
//       final startOffset = Offset(startX, buttonCenterY);

//       // End point: body part location
//       final endOffset = Offset(connection['endX']!, connection['endY']!);

//       // Draw line
//       canvas.drawLine(startOffset, endOffset, paint);

//       // Draw dot at end point
//       canvas.drawCircle(endOffset, 4, dotPaint);
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
