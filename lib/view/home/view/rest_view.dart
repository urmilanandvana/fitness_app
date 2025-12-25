import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/view/home/widget/label_with_info_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RestView extends StatelessWidget {
  const RestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        surfaceTintColor: AppColor.primaryColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.close, color: AppColor.whiteColor),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(16.h),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              cText(
                text: 'Next 2/15',
                color: AppColor.whiteColor,
                fontWeight: FontWeight.w300,
              ),
              AppSpacing.h10,
              labelWithInfoIcon(
                text: "Plank 40s",
                icon: Icons.info_outline,
                iconColor: AppColor.whiteColor.withOpacity(0.5),
                fontWeight: FontWeight.w400,
                textColor: AppColor.whiteColor,
              ),
              AppSpacing.h30,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.whiteColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),

                  child: Image.asset("assets/images/push_up.png"),
                ),
              ),
              AppSpacing.h30,
              cText(
                text: 'Rest',
                color: AppColor.whiteColor,
                fontWeight: FontWeight.w300,
              ),
              AppSpacing.h10,
              cText(
                text: "00:12",
                color: AppColor.whiteColor,
                fontSize: 30.sp,
                fontWeight: FontWeight.w600,
              ),
              AppSpacing.h30,
              Row(
                spacing: 16.sp,
                children: [
                  Expanded(
                    child: ButtonWidget(
                      text: '10s',
                      fontWeight: FontWeight.w500,

                      border: Border.all(color: AppColor.whiteColor),
                      leadingWidget: Padding(
                        padding: EdgeInsets.only(right: 5.sp),
                        child: Icon(
                          Icons.add,
                          size: 10.h,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ButtonWidget(
                      text: 'Skip',
                      bgColor: AppColor.whiteColor,
                      textColor: AppColor.primaryColor,
                      fontWeight: FontWeight.w500,
                      tralingWidget: Padding(
                        padding: EdgeInsets.only(left: 5.sp),
                        child: Icon(
                          Icons.skip_next_outlined,
                          size: 15.h,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              AppSpacing.h30,
            ],
          ),
        ),
      ),
    );
  }
}
