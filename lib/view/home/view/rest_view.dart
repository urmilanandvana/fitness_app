import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/permission.dart';
import 'package:fitness_app/core/utills/progress_indicator.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:fitness_app/view/home/widget/label_with_info_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RestView extends StatelessWidget {
  const RestView({super.key});
  @override
  Widget build(BuildContext context) {
    final data = Get.arguments;

    final c = Get.find<HomeController>();
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        surfaceTintColor: AppColor.primaryColor,

        centerTitle: true,
        title: data['status'] != 'pause'
            ? null
            : cText(
                text: 'PAUSE',
                fontWeight: FontWeight.w600,

                color: AppColor.whiteColor,

                textAlign: TextAlign.center,
                fontSize: 16.sp,
              ),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.close, color: AppColor.whiteColor),
        ),
      ),
      body: GetBuilder<HomeController>(
        builder: (c) {
          return !c.internet
              ? noInternetWidget(
                  onTap: () async {
                    ProgressLoader.show();

                    c.internet = await isInternet();

                    ProgressLoader.hide();
                  },
                )
              : Padding(
                  padding: EdgeInsets.all(16.h),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        cText(
                          text:
                              'Next ${c.currentWorkoutIndex + 1}/${(c.routineDetailsModel?.workouts?.length ?? 1)}',
                          color: AppColor.whiteColor,
                          fontWeight: FontWeight.w300,
                        ),
                        AppSpacing.h10,
                        if (data['status'] != 'pause') ...[
                          labelWithInfoIcon(
                            text: "${data['name'] ?? ''}",
                            icon: Icons.info_outline,
                            iconColor: AppColor.whiteColor.withOpacity(0.5),
                            fontWeight: FontWeight.w400,
                            textColor: AppColor.whiteColor,
                          ),
                          AppSpacing.h30,
                        ],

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

                        if (data['status'] == 'pause') ...[
                          labelWithInfoIcon(
                            text: "${data['name'] ?? ''}",
                            icon: Icons.info_outline,
                            iconColor: AppColor.whiteColor.withOpacity(0.5),
                            fontWeight: FontWeight.w400,
                            textColor: AppColor.whiteColor,
                          ),
                          AppSpacing.h16,
                        ],

                        if (data['status'] != 'pause') ...[
                          cText(
                            text:
                                data['status'].toString().capitalizeFirst ?? '',
                            color: AppColor.whiteColor,
                            fontWeight: FontWeight.w300,
                          ),
                          AppSpacing.h10,
                        ],
                        cText(
                          text: data['status'] == 'pause'
                              ? data['time']
                              : '00:${c.restTime.toString().length == 1 ? '0' : ''}${c.restTime}',

                          color: AppColor.whiteColor,
                          fontSize: 40.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        AppSpacing.h30,

                        if (data['status'] == 'pause') ...[
                          ButtonWidget(
                            onTap: () {
                              c.restTime = 12;
                              c.showDone = false;

                              c.setTimer();
                              Get.back();
                            },
                            text: 'RESUME',
                            fontWeight: FontWeight.w500,

                            textColor: AppColor.primaryColor,

                            bgColor: AppColor.whiteColor,

                            border: Border.all(color: AppColor.whiteColor),
                          ),

                          AppSpacing.h16,
                          ButtonWidget(
                            onTap: () {
                              c.secounds = 59;
                              c.showDone = false;

                              Get.back();
                            },
                            text: 'Restart',
                            fontWeight: FontWeight.w500,

                            border: Border.all(color: AppColor.whiteColor),
                          ),

                          AppSpacing.h16,
                          ButtonWidget(
                            onTap: () {
                              c.currentWorkoutIndex++;
                              c.secounds = 59;
                              c.showDone = false;

                              Get.back();
                              Get.back();
                            },
                            text: 'Quit',
                            fontWeight: FontWeight.w500,

                            border: Border.all(color: AppColor.whiteColor),
                          ),
                        ] else
                          Row(
                            spacing: 16.sp,
                            children: [
                              Expanded(
                                child: ButtonWidget(
                                  onTap: () {
                                    c.restTime = c.restTime + 10;
                                  },
                                  text: '10s',
                                  fontWeight: FontWeight.w500,

                                  border: Border.all(
                                    color: AppColor.whiteColor,
                                  ),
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
                                  onTap: () {
                                    c.currentWorkoutIndex++;
                                    c.update();
                                    c.secounds = 59;
                                    c.restTime = 12;
                                    c.showDone = false;
                                    Get.back();
                                  },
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
                );
        },
      ),
    );
  }
}
