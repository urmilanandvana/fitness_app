import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/image.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget imageWithTextWidget({
  required String image,
  required String title,
  String? firstText,
  String? secondText,
  double? height,
  double? fontSizeTitle,
  void Function()? onTap,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  EdgeInsetsGeometry? padding,
}) {
  return Padding(
    padding: padding ?? EdgeInsets.zero,
    child: GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),

            child: netWorkImage(
              imageUrl: image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: height ?? 0.15.sh,
            ),
          ),

          Container(
            width: double.infinity,
            height: height ?? 0.15.sh,
            decoration: BoxDecoration(
              color: AppColor.blackColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.r),
            ),
            padding: EdgeInsets.all(16.h),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: mainAxisAlignment,
              children: [
                cText(
                  text: title,

                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  color: AppColor.whiteColor,
                  fontWeight: FontWeight.w600,
                  fontSize: fontSizeTitle ?? 18.sp,
                ),

                if (firstText != null) ...[
                  AppSpacing.h10,
                  Row(
                    spacing: 10,
                    children: [
                      cText(
                        text: firstText,
                        color: AppColor.whiteColor,

                        fontSize: 12.sp,
                      ),
                      Icon(Icons.circle, size: 5, color: AppColor.whiteColor),
                      cText(
                        text: secondText ?? '',
                        color: AppColor.whiteColor,

                        fontSize: 12.sp,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget statCard({
  required IconData icon,
  required String value,
  required String label,
  Color? color,
}) {
  return Column(
    spacing: 7.h,
    children: [
      Icon(icon, color: color ?? AppColor.lightTextPrimaryColor),

      cText(
        text: value,
        color: AppColor.textPrimaryColor,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
      ),
      cText(
        text: label,
        color: AppColor.lightTextPrimaryColor,
        fontSize: 10.sp,
      ),
    ],
  );
}
