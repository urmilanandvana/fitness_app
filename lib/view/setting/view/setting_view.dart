import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/database/hive_service.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/setting/controller/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SettingView extends StatelessWidget {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      body: GetBuilder<SettingController>(
        builder: (c) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(16.h),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoutes.kSubscriptionView);
                  },
                  child: Container(
                    padding: EdgeInsets.all(16.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: AppColor.primaryColor,
                    ),
                    child: Row(
                      spacing: 10.w,
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.h),
                          decoration: BoxDecoration(
                            color: AppColor.whiteColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.star,
                            color: AppColor.orangeShadeColor,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            spacing: 5.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              cText(
                                text: 'Upgrade Plan to Unlock More!',
                                color: AppColor.whiteColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              cText(
                                text:
                                    'Enjoy all the benefits and explore more possibilities',
                                color: AppColor.whiteColor,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w300,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColor.whiteColor,
                        ),
                      ],
                    ),
                  ),
                ),
                AppSpacing.h16,
                ...List.generate(Global.settingTabsList.length, (index) {
                  final data = Global.settingTabsList[index];
                  return GestureDetector(
                    onTap: () {
                      if (data['color'] != null) {
                        HiveService().clearAll();

                        Get.toNamed(AppRoutes.kLightSignUpView);
                      } else {
                        Get.toNamed(data['routes']);
                      }
                    },
                    child: Container(
                      color: AppColor.whiteColor,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      child: Row(
                        spacing: 12.w,
                        children: [
                          Icon(
                            data['icon'],
                            color: data['color'] ?? AppColor.blackColor,
                          ),
                          Expanded(
                            child: cText(
                              text: data['name'],
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: data['color'],
                            ),
                          ),
                          if (data['color'] == null)
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: AppColor.blackColor,
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
