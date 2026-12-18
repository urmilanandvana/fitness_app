import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class WorkoutCompletedView extends StatelessWidget {
  const WorkoutCompletedView({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Get.arguments;
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      body: Column(
        children: [
          Expanded(child: Image.asset("assets/images/trophy.png")),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.h),
            child: Column(
              children: [
                cText(
                  text: "Congratulations!",
                  color: AppColor.textPrimaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),

                AppSpacing.h10,
                cText(
                  text: "You've completed the workout!",
                  color: AppColor.textPrimaryColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 12.sp,
                ),
                AppSpacing.h30,
                IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Flexible(
                        child: statCard(
                          icon: Icons.directions_run_outlined,
                          value: data['workout'],
                          label: "Workouts",
                        ),
                      ),
                      verticalDivider(),
                      Flexible(
                        child: statCard(
                          icon: Icons.watch_later_outlined,
                          value: data['minutes'],
                          label: "minutes",
                        ),
                      ),
                      verticalDivider(),

                      Flexible(
                        child: statCard(
                          icon: Icons.local_fire_department_outlined,
                          value: data['kcal'],
                          label: "kcal",
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.h30,

          divider(),
          AppSpacing.h16,

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.h),
            child: Row(
              spacing: 16.sp,
              children: [
                Expanded(
                  child: ButtonWidget(
                    onTap: () {
                      Get.offAllNamed(AppRoutes.kBottomNavView);
                    },
                    text: 'Go to Homepage',
                    bgColor: AppColor.primaryColor.withOpacity(0.1),
                    textColor: AppColor.primaryColor,
                  ),
                ),
                Expanded(
                  child: ButtonWidget(
                    text: 'View Report',
                    onTap: () {
                      showModalBottomSheet(
                        constraints: BoxConstraints(
                          maxWidth: double.infinity,
                          minWidth: double.infinity,
                        ),
                        backgroundColor: AppColor.whiteColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        context: context,
                        builder: (context) {
                          return Padding(
                            padding: EdgeInsets.all(16.h),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  height: 60.h,
                                  width: 60.h,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColor.primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.star,
                                    color: AppColor.whiteColor,
                                  ),
                                ),

                                AppSpacing.h20,
                                cText(
                                  text: "Unlock Premium Benefits!",
                                  fontSize: 18.sp,
                                  textAlign: TextAlign.center,
                                  fontWeight: FontWeight.w600,
                                ),
                                AppSpacing.h5,

                                cText(
                                  text:
                                      "Upgrade to ZenFit Premium to unlocks even more amazing benefits to supercharge ypur fitness journey.",
                                  fontSize: 14.sp,

                                  textAlign: TextAlign.center,
                                  color: AppColor.greyColor,
                                ),
                                AppSpacing.h20,
                                Row(
                                  spacing: 16.sp,
                                  children: [
                                    Expanded(
                                      child: ButtonWidget(
                                        text: 'Not Now',
                                        fontWeight: FontWeight.w500,
                                        bgColor: AppColor.primaryColor
                                            .withOpacity(0.1),
                                        textColor: AppColor.primaryColor,
                                      ),
                                    ),
                                    Expanded(
                                      child: ButtonWidget(
                                        text: 'Upgrade',

                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                AppSpacing.h20,
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.h30,
        ],
      ),
    );
  }
}
