import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/custom_clip.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/view/onboarding/controller/onboarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,

      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,

        spacing: 20.h,
        children: [
          GetBuilder<OnboardingController>(
            builder: (c) {
              return SmoothPageIndicator(
                controller: c.pageController,

                count: Global.onboardingList.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: AppColor.primaryColor,
                  dotColor: AppColor.lightDottColor,
                ),
                onDotClicked: (index) {},
              );
            },
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 20.h,
              right: 20.h,
              bottom: 20.h,
              top: 20.h,
            ),
            child: Row(
              spacing: 20.w,
              children: [
                Expanded(
                  child: ButtonWidget(
                    text: 'Skip',
                    bgColor: AppColor.negativeButtonColor,
                    textColor: AppColor.primaryColor,
                  ),
                ),
                Expanded(child: ButtonWidget(text: 'Continue')),
              ],
            ),
          ),
        ],
      ),
      body: GetBuilder<OnboardingController>(
        builder: (c) {
          return PageView.builder(
            controller: c.pageController,
            itemCount: Global.onboardingList.length,
            itemBuilder: (context, i) {
              var data = Global.onboardingList[i];
              return Stack(
                children: [
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    color: AppColor.primaryColor,
                  ),
                  Positioned(
                    bottom: 0,
                    child: ClipPath(
                      clipper: TopInsideCurveClipper(),
                      child: Container(
                        height: 0.4.sh,
                        width: 1.sw,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        color: AppColor.whiteColor,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            SizedBox(height: Get.height * 0.15),
                            cText(
                              text: data['title'],
                              color: AppColor.textPrimaryColor,
                              height: 1.8,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w600,
                              textAlign: TextAlign.center,
                            ),
                            AppSpacing.h10,
                            Flexible(
                              child: cText(
                                text: data['sub_title'],
                                maxLines: 5,
                                color: AppColor.lightTextPrimaryColor,
                                fontSize: 12.sp,
                                height: 1.8,
                                fontWeight: FontWeight.w300,
                                textAlign: TextAlign.center,
                              ),
                            ),
                            AppSpacing.h10,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
