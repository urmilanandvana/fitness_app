import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

labelWithInfoIcon({
  required String text,
  required IconData icon,
  Color? textColor,
  Color? iconColor,

  double? iconSize,

  double? fontSize,

  FontWeight? fontWeight,
}) {
  return Row(
    spacing: 10.w,
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      cText(
        text: text,
        color: textColor ?? AppColor.textPrimaryColor,
        fontSize: fontSize ?? 16.sp,
        fontWeight: fontWeight ?? FontWeight.w500,
      ),
      Icon(icon, color: iconColor ?? AppColor.greyColor, size: iconSize),
    ],
  );
}
