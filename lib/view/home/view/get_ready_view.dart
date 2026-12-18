import 'dart:developer';

import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/image.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:fitness_app/view/home/widget/label_with_info_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class GetReadyView extends StatelessWidget {
  const GetReadyView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (c) {
        return Scaffold(
          backgroundColor: AppColor.whiteColor,
          appBar: AppBar(
            backgroundColor: AppColor.whiteColor,
            surfaceTintColor: AppColor.whiteColor,
            leading: Container(),
            leadingWidth: 0,
            title: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(
                    Icons.arrow_back,
                    color: AppColor.textPrimaryColor,
                  ),
                ),
                AppSpacing.w10,
                Expanded(
                  child: LinearProgressIndicator(
                    value:
                        (c.currentWorkoutIndex + 1) /
                        (c.routineDetailsModel?.workouts?.length ?? 0),
                    minHeight: 5.h,
                    borderRadius: BorderRadius.circular(10.r),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColor.primaryColor,
                    ),
                    stopIndicatorColor: AppColor.negativeButtonColor,
                    backgroundColor: AppColor.negativeButtonColor,
                  ),
                ),
                AppSpacing.w10,
                GestureDetector(
                  onTap: () async {
                    await showModalBottomSheet(
                      context: context,
                      backgroundColor: AppColor.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      builder: (context) {
                        return Container(
                          padding: EdgeInsets.all(15.h),
                          decoration: BoxDecoration(
                            color: AppColor.whiteColor,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              cText(
                                text: "Sound Settings",
                                color: AppColor.textPrimaryColor,
                                fontWeight: FontWeight.w600,
                                textAlign: TextAlign.center,
                                fontSize: 16.sp,
                              ),
                              AppSpacing.h20,
                              ...List.generate(Global.soundSettingList.length, (
                                index,
                              ) {
                                var data = Global.soundSettingList[index];
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 10.h),
                                  child: Row(
                                    children: [
                                      Icon(
                                        data['icon'],
                                        color: AppColor.greyColor,
                                      ),
                                      AppSpacing.w10,
                                      Expanded(
                                        child: cText(
                                          text: data['title'],
                                          color: AppColor.textPrimaryColor,
                                        ),
                                      ),
                                      Switch(
                                        value: data['switch'],
                                        thumbIcon: WidgetStatePropertyAll(
                                          Icon(
                                            Icons.circle,
                                            color: AppColor.whiteColor,
                                          ),
                                        ),
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        trackColor: WidgetStatePropertyAll(
                                          AppColor.lableColor,
                                        ),

                                        trackOutlineColor:
                                            WidgetStatePropertyAll(
                                              AppColor.lableColor,
                                            ),
                                        activeColor: AppColor.primaryColor,

                                        thumbColor: WidgetStatePropertyAll(
                                          AppColor.whiteColor,
                                        ),
                                        onChanged: (value) {
                                          data['switch'] = !data['switch'];
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              }),
                              AppSpacing.h20,
                              Row(
                                spacing: 16.sp,
                                children: [
                                  Expanded(
                                    child: ButtonWidget(
                                      text: 'Cancel',
                                      textColor: AppColor.primaryColor,
                                      bgColor: AppColor.negativeButtonColor,
                                      onTap: () {
                                        Get.back();
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: ButtonWidget(
                                      text: 'Ok',
                                      onTap: () {
                                        // c.showDone = !c.showDone;
                                        c.update();
                                        Get.back();
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              AppSpacing.h10,
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Icon(
                    Icons.volume_up_outlined,
                    color: AppColor.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.h),
            child: Column(
              children: [
                Row(
                  spacing: 16.sp,
                  children: [
                    Expanded(
                      child: ButtonWidget(
                        text: 'Animation',
                        radius: 10.r,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Expanded(
                      child: ButtonWidget(
                        text: 'Video',
                        radius: 10.r,
                        textColor: AppColor.textPrimaryColor,
                        bgColor: AppColor.totalPdfBoxColor.withOpacity(0.1),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                AppSpacing.h10,
                Expanded(
                  child: netWorkImage(
                    imageUrl:
                        c
                            .routineDetailsModel
                            ?.workouts?[c.currentWorkoutIndex]
                            .animationUrl ??
                        '',
                    memCacheWidth: 800,
                  ),
                ),
                AppSpacing.h10,
                if (c.showWorkoutPageIndex == 0) ...[
                  cText(
                    text: "Get Ready!",
                    color: AppColor.primaryColor,
                    fontSize: 27.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  AppSpacing.h16,
                  labelWithInfoIcon(
                    text:
                        c
                            .routineDetailsModel
                            ?.workouts?[c.currentWorkoutIndex]
                            .name ??
                        '',
                    icon: Icons.info_outline,
                  ),
                ],
                AppSpacing.h16,
                if (c.showWorkoutPageIndex == 1) ...[
                  labelWithInfoIcon(
                    text:
                        c
                            .routineDetailsModel
                            ?.workouts?[c.currentWorkoutIndex]
                            .name ??
                        '',
                    icon: Icons.info_outline,
                  ),

                  AppSpacing.h16,

                  cText(
                    text:
                        '00:${c.secounds.toString().length == 1 ? '0' : ''}${c.secounds}',
                    color: AppColor.textPrimaryColor,
                    fontSize: 40.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  AppSpacing.h16,
                  ButtonWidget(
                    text: c.showDone ? 'DONE' : 'PAUSE',

                    onTap: () {
                      if (c.showDone) {
                        if ((c.currentWorkoutIndex <
                            ((c.routineDetailsModel?.workouts?.length ?? 0) -
                                1))) {
                          c.restTime = 12;

                          c.restTimeSet();

                          Get.toNamed(
                            AppRoutes.kRestView,
                            arguments: {
                              'status': 'rest',
                              'name':
                                  c
                                      .routineDetailsModel
                                      ?.workouts?[c.currentWorkoutIndex]
                                      .name ??
                                  '',
                              'time':
                                  '00:${c.secounds.toString().length == 1 ? '0' : ''}${c.secounds}',
                            },
                          );
                        } else {
                          Get.toNamed(
                            AppRoutes.kWorkoutCompletedView,
                            arguments: {
                              'workout':
                                  '${c.routineDetailsModel?.workouts?.length ?? 0}',

                              'minutes': c.routineDetailsModel?.time ?? '0',
                              'kcal': c.routineDetailsModel?.kcal ?? '0',
                            },
                          );
                        }
                      } else {
                        c.pauseTimer();
                        Get.toNamed(
                          AppRoutes.kRestView,
                          arguments: {
                            'status': 'pause',
                            'name':
                                c
                                    .routineDetailsModel
                                    ?.workouts?[c.currentWorkoutIndex]
                                    .name ??
                                '',
                            'time':
                                '00:${c.secounds.toString().length == 1 ? '0' : ''}${c.secounds}',
                          },
                        );
                      }
                    },
                    leadingWidget: c.showDone
                        ? null
                        : Padding(
                            padding: EdgeInsets.only(left: 10.w),
                            child: Icon(
                              Icons.pause,
                              color: AppColor.whiteColor,
                            ),
                          ),
                    tralingWidget: !c.showDone
                        ? null
                        : Padding(
                            padding: EdgeInsets.only(left: 10.w),
                            child: Icon(
                              Icons.check,
                              color: AppColor.whiteColor,
                            ),
                          ),
                  ),
                  AppSpacing.h16,
                  Row(
                    spacing: 16.sp,
                    children: [
                      Expanded(
                        child: Opacity(
                          opacity: c.currentWorkoutIndex == 0 ? 0.4 : 1,
                          child: ButtonWidget(
                            text: "Previous",

                            onTap: () {
                              if (c.currentWorkoutIndex != 0) {
                                c.currentWorkoutIndex--;
                                c.secounds = 59;
                                c.showDone = false;

                                c.pauseTimer();
                                c.setTimer();

                                c.update();
                              }
                            },
                            bgColor: AppColor.primaryColor.withOpacity(0.1),
                            textColor: AppColor.primaryColor,
                            leadingWidget: Padding(
                              padding: EdgeInsets.only(right: 10.sp),
                              child: Icon(
                                Icons.skip_previous_rounded,
                                color: AppColor.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Opacity(
                          opacity:
                              (c.currentWorkoutIndex <
                                  ((c.routineDetailsModel?.workouts?.length ??
                                          0) -
                                      1))
                              ? 1
                              : 0.5,
                          child: ButtonWidget(
                            text: "Skip",

                            onTap: () {
                              if (c.currentWorkoutIndex <
                                  ((c.routineDetailsModel?.workouts?.length ??
                                          0) -
                                      1)) {
                                c.currentWorkoutIndex++;
                                c.secounds = 59;
                                c.showDone = false;
                                c.pauseTimer();

                                c.setTimer();
                                c.update();
                              }
                            },
                            bgColor: AppColor.primaryColor.withOpacity(0.1),
                            textColor: AppColor.primaryColor,
                            tralingWidget: Padding(
                              padding: EdgeInsets.only(left: 10.sp),
                              child: Icon(
                                Icons.skip_next_rounded,
                                color: AppColor.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.h30,
                ] else ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Visibility(
                        visible: false,
                        child: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColor.textPrimaryColor,
                        ),
                      ),
                      Flexible(
                        child: CircularPercentIndicator(
                          radius: 1.sw / 5,
                          lineWidth: 15,
                          percent:
                              c.currentWorkoutIndex +
                              1 /
                                  (c.routineDetailsModel?.workouts?.length ??
                                      1),
                          center: cText(
                            text: '${c.currentWorkoutIndex + 1}',
                            color: AppColor.textPrimaryColor,
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w700,
                          ),
                          progressColor: AppColor.primaryColor,
                          rotateLinearGradient: true,
                          backgroundColor: AppColor.negativeButtonColor,
                          circularStrokeCap: CircularStrokeCap.round,
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          c.showWorkoutPageIndex = 1;

                          c.setTimer();
                          c.update();
                        },

                        icon: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColor.textPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.h30,
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
