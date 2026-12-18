import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/core/widget/show_dialogs.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SubscriptionView extends StatelessWidget {
  const SubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        surfaceTintColor: AppColor.whiteColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back, color: AppColor.blackColor),
        ),
        centerTitle: true,
        title: cText(
          text: 'Upgrade Plan',
          color: AppColor.textPrimaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.h),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(Global.subscriptionList.length, (index) {
              final data = Global.subscriptionList[index];
              return Column(
                children: [
                  if (data['label'] != null)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 5.h,
                          horizontal: 7.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.primaryColor,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10.r),
                            bottomLeft: Radius.circular(10.r),
                          ),
                        ),

                        child: cText(
                          text: data['label'],
                          color: AppColor.whiteColor,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  cText(text: data['heading'], fontWeight: FontWeight.w600),
                  AppSpacing.h10,
                  cText(
                    text: data['title'],
                    fontWeight: FontWeight.w700,
                    fontSize: 30.sp,
                  ),
                  AppSpacing.h30,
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
                  AppSpacing.h20,

                  if (data['title'] == 'Free')
                    ButtonWidget(
                      text: 'Your current plan',
                      bgColor: AppColor.transparentColor,
                      textColor: AppColor.lightTextPrimaryColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),

                  if (data['free_show_button'] ?? false)
                    Row(
                      spacing: 10.w,
                      children: [
                        Expanded(
                          child: ButtonWidget(
                            text: 'Start Free Trial',
                            textColor: AppColor.primaryColor,
                            bgColor: AppColor.primaryColor.withOpacity(0.05),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Expanded(
                          child: ButtonWidget(
                            text: 'Select Plan',
                            onTap: () {
                              processingDialog(
                                context: context,
                                msg: "Processing Payment...",
                              );

                              Future.delayed(Duration(seconds: 1), () {
                                Get.back();
                                Get.toNamed(
                                  AppRoutes.kCongratulationsView,
                                  arguments: {'pro': data},
                                );
                              });
                            },
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  if (!(data['free_show_button'] ?? false) &&
                      data['title'] != 'Free')
                    ButtonWidget(
                      text: 'Select Plan',

                      onTap: () {
                        processingDialog(
                          context: context,
                          msg: "Processing Payment...",
                        );

                        Future.delayed(Duration(seconds: 1), () {
                          Get.back();
                          Get.toNamed(
                            AppRoutes.kCongratulationsView,
                            arguments: {'pro': data},
                          );
                        });
                      },
                      fontWeight: FontWeight.w600,
                    ),

                  AppSpacing.h30,
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
