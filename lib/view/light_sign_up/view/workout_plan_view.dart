import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkoutPlanView extends StatelessWidget {
  const WorkoutPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        surfaceTintColor: AppColor.whiteColor,
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              spacing: 16.sp,
              children: [
                Expanded(
                  child: ButtonWidget(
                    onTap: () {},
                    text: 'Go to Homepage',
                    textColor: AppColor.primaryColor,
                    bgColor: AppColor.negativeButtonColor,
                  ),
                ),
                Expanded(child: ButtonWidget(text: 'Get Started!')),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.h),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              cText(
                text: "Your Workout Plan is\nReady!",
                color: AppColor.textPrimaryColor,
                fontWeight: FontWeight.w600,
                fontSize: 24.sp,
                textAlign: TextAlign.center,
              ),
              AppSpacing.h10,
              cText(
                text:
                    'Your personalized workout plan has been generated based on your goals & fitness level.',
                color: AppColor.lightTextPrimaryColor,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
                fontSize: 12.sp,
              ),
              AppSpacing.h20,
              imageWithTextWidget(
                image: "assets/images/splash.jpg",
                title: 'Full Body Stretching',
                firstText: '20 mins',
                secondText: 'Intermediate',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
