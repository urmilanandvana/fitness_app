import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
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
              memCacheWidth: 600,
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
  return Container(
    width: 1.sw,

    padding: EdgeInsets.all(10.h),
    decoration: BoxDecoration(
      border: Border.all(color: AppColor.dividerColor),
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: Column(
      spacing: 7.h,
      children: [
        Icon(icon, color: color ?? AppColor.textPrimaryColor),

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
    ),
  );
}

Widget divider() {
  return Divider(color: AppColor.dividerColor, height: 0);
}

Widget verticalDivider() {
  return VerticalDivider(color: AppColor.dividerColor);
}

Widget noInternetWidget({void Function()? onTap}) {
  return Center(
    child: Column(
      crossAxisAlignment: .center,
      mainAxisAlignment: .center,
      children: [
        Image.asset(
          "assets/images/no-internet.png",
          width: .7.sw,
          height: .5.sh,
        ),
        AppSpacing.h20,

        cText(
          text: "No Internet Connection",
          fontSize: 18.sp,
          fontWeight: .w700,
        ),
        AppSpacing.h5,
        cText(
          text: "Connect to the internet to sync your fitness data",
          fontSize: 12.sp,
          textAlign: .center,
          color: AppColor.text2Color,
        ),
        AppSpacing.h20,

        IntrinsicWidth(
          child: ButtonWidget(
            text: "Try, again",
            height: 30.h,
            padding: EdgeInsets.symmetric(horizontal: 25.w),

            onTap: onTap,
          ),
        ),
      ],
    ),
  );
}

Widget noDataWidget({String? msg}) {
  return Center(
    child: Column(
      crossAxisAlignment: .center,
      mainAxisAlignment: .center,
      children: [
        cText(text: msg ?? Global.emtyMsg, fontSize: 18.sp, fontWeight: .w700),
      ],
    ),
  );
}
