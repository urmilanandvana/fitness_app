import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget cText({
  required String text,
  TextAlign? textAlign,
  Color? color,
  double? fontSize,
  FontWeight? fontWeight,
  TextOverflow? overflow,
  int? maxLines,
  double? height,
}) {
  return Text(
    text,
    textAlign: textAlign,
    overflow: overflow,
    maxLines: maxLines,
    textScaleFactor: 1.0,
    style: TextStyle(
      fontFamily: 'inter',
      height: height,
      color: color ?? AppColor.textPrimaryColor,
      fontSize: fontSize ?? 14.sp,
      fontWeight: fontWeight,
    ),
  );
}

Widget viewAllText({
  required String title,
  void Function()? onTap,
  bool? hideViewAll,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    spacing: AppSpacing.rowSpace,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Flexible(
        child: cText(text: title, fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
      if (!(hideViewAll ?? false))
        GestureDetector(
          onTap: onTap,
          child: Row(
            spacing: 5.w,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              cText(
                text: "View All",
                fontSize: 12.sp,
                color: AppColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColor.primaryColor,
                size: 15.sp,
              ),
            ],
          ),
        ),
    ],
  );
}
