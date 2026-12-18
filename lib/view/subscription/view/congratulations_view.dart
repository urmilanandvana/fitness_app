import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CongratulationsView extends StatelessWidget {
  const CongratulationsView({super.key});
  @override
  Widget build(BuildContext context) {
    final data = Get.arguments['pro'];
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        surfaceTintColor: AppColor.whiteColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.close, color: AppColor.blackColor),
        ),
      ),
      bottomNavigationBar: IntrinsicHeight(
        child: Padding(
          padding: EdgeInsets.only(bottom: 25.h, left: 16.h, right: 16.h),
          child: ButtonWidget(text: 'Ok'),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.h),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 60.h,
                width: 60.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.star, color: AppColor.whiteColor),
              ),

              AppSpacing.h16,

              cText(
                text: "Congratulations!",
                fontSize: 25.sp,
                fontWeight: FontWeight.w600,
              ),
              AppSpacing.h5,

              cText(
                text: "Uoy're now a ZenFit Premium member!",
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: AppColor.lightTextPrimaryColor,
              ),

              AppSpacing.h50,
              cText(
                text: "Benefits Unlocked:",
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
              AppSpacing.h16,

              ...List.generate(data['point'].length, (j) {
                final point = data['point'][j];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 7.h),
                  child: Row(
                    spacing: 10.w,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.check, color: AppColor.greenShadeColor),
                      Expanded(
                        child: cText(
                          text: point['name'],
                          fontSize: 12.sp,
                          color: AppColor.blackColor,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
