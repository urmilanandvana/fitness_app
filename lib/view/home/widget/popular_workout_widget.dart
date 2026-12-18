import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/image.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget popularWorkoutWidget({
  required String image,
  required String title,
  required String time,
  required String roll,
  void Function()? onTap,

  EdgeInsetsGeometry? margin,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      margin: margin,
      color: AppColor.whiteColor,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: netWorkImage(
              imageUrl: image,
              height: 0.12.sh,
              width: 0.12.sh,
              fit: BoxFit.cover,
              memCacheWidth: 200,
            ),
          ),
          AppSpacing.w15,

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                cText(
                  text: title,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
                AppSpacing.h10,

                Row(
                  spacing: 10,
                  children: [
                    cText(
                      text: time,
                      color: AppColor.greyColor,

                      fontSize: 10.sp,
                    ),
                    Icon(Icons.circle, size: 5, color: AppColor.greyColor),
                    cText(
                      text: roll,
                      color: AppColor.greyColor,

                      fontSize: 10.sp,
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppSpacing.w10,

          Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColor.textPrimaryColor,
          ),
        ],
      ),
    ),
  );
}
