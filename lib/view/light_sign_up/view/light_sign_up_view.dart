import 'dart:developer';

import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/dialog.dart' show DialogUtils;
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/custom_clip.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/view/light_sign_up/controller/light_sign_up_controller.dart';
import 'package:fitness_app/view/light_sign_up/widget/focus_area_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LightSignUpView extends StatelessWidget {
  const LightSignUpView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LightSignUpController>(
      builder: (c) {
        return Scaffold(
          backgroundColor: AppColor.whiteColor,
          appBar: AppBar(
            backgroundColor: AppColor.whiteColor,
            surfaceTintColor: AppColor.whiteColor,
            leading: Container(),
            leadingWidth: 0,
            centerTitle: true,
            title:
                Get.arguments?['title'] != null
                    ? cText(
                      text: Get.arguments?['title'],
                      color: AppColor.textPrimaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    )
                    : Row(
                      spacing: 40.w,
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (c.currentPage == 0) {
                              Navigator.pop(context);
                              return;
                            }
                            c.pageController.previousPage(
                              duration: Duration(milliseconds: 400),
                              curve: Curves.linear,
                            );
                          },
                          child: Icon(
                            Icons.arrow_back,
                            color: AppColor.textPrimaryColor,
                          ),
                        ),
                        Flexible(
                          child: LinearProgressIndicator(
                            value: 0.1,
                            minHeight: 8.h,
                            borderRadius: BorderRadius.circular(10.r),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColor.primaryColor,
                            ),
                            stopIndicatorColor: AppColor.negativeButtonColor,
                            backgroundColor: AppColor.negativeButtonColor,
                          ),
                        ),
                        cText(
                          text:
                              "${c.currentPage + 1}/${Global.lightSignUpList.length.toString()}",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              divider(),
              Padding(
                padding: EdgeInsets.all(16.h),
                child: Row(
                  spacing: 16.sp,
                  children: [
                    if (c.title == null)
                      Expanded(
                        child: ButtonWidget(
                          onTap: () async {
                            if (c.currentPage ==
                                (Global.lightSignUpList.length - 1)) {
                              if (c.selectedPushUpsDo == null) {
                                DialogUtils.toast(
                                  msg: "Please select how many push-ups you do",
                                );
                                return;
                              }
                              await c.insertUserData(context: context);
                            } else {
                              if (c.currentPage == 8 &&
                                  c.selectedPushUpsDo == null) {
                                DialogUtils.toast(
                                  msg: "Please select how many push-ups you do",
                                );
                                return;
                              }
                              c.pageController.nextPage(
                                duration: Duration(milliseconds: 400),
                                curve: Curves.linear,
                              );
                              c.update();
                            }
                          },
                          text: 'Skip',
                          textColor: AppColor.primaryColor,
                          bgColor: AppColor.negativeButtonColor,
                        ),
                      ),
                    Expanded(
                      child: ButtonWidget(
                        text: c.title != null ? 'Save' : 'Continue',
                        onTap: () async {
                          if (c.title != null) {
                            c.updateUser(context: context);
                          } else {
                            if (c.currentPage ==
                                (Global.lightSignUpList.length - 1)) {
                              if (c.selectedPushUpsDo == null) {
                                DialogUtils.toast(
                                  msg: "Please select how many push-ups you do",
                                );
                                return;
                              }
                              await c.insertUserData(context: context);
                            } else {
                              if (c.currentPage == 8 &&
                                  c.selectedPushUpsDo == null) {
                                DialogUtils.toast(
                                  msg: "Please select how many push-ups you do",
                                );
                                return;
                              }
                              c.pageController.nextPage(
                                duration: Duration(milliseconds: 400),
                                curve: Curves.linear,
                              );
                            }
                            c.update();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          body: PageView(
            controller: c.pageController,
            physics: c.title != null ? NeverScrollableScrollPhysics() : null,
            onPageChanged: (value) {
              c.currentPage = value;
              c.update();
            },
            children: [
              ...List.generate(Global.lightSignUpList.length, (i) {
                var data = Global.lightSignUpList[i];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.h),
                        child: cText(
                          text: data['title'],
                          color: AppColor.textPrimaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 24.sp,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      AppSpacing.h10,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.h),
                        child: cText(
                          text: data['sub_title'],
                          color: AppColor.lightTextPrimaryColor,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.center,
                          fontSize: 12.sp,
                        ),
                      ),
                      if (data['area'] != null) ...[
                        AppSpacing.h20,
                        Expanded(
                          child: Stack(
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: ListView.builder(
                                      padding: EdgeInsets.all(16.h),
                                      itemCount: data['area'].length,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        var item = data['area'][index];
                                        return GestureDetector(
                                          onTap: () {
                                            log("-----------");
                                            c.focusArea = item;
                                            c.update();
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(12.h),
                                            margin: EdgeInsets.only(
                                              bottom: 15.h,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                width: 2,
                                                color:
                                                    (c.focusArea == item)
                                                        ? AppColor.primaryColor
                                                        : AppColor.greyColor
                                                            .withOpacity(0.1),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                            ),
                                            child: cText(
                                              text: item,
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Image.asset(
                                      "assets/images/gym_boy.jpg",
                                      height: 1.sh,
                                      width: 1.sw,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: CustomPaint(
                                    painter: ConnectionLinesPainter(
                                      areas: data['area'],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      if (data['start'] != null)
                        Expanded(
                          child: SizedBox(
                            width: 0.3.sw,
                            child: CupertinoPicker(
                              squeeze: 1.2,
                              diameterRatio: 4,
                              looping: true,
                              selectionOverlay: Container(
                                decoration: BoxDecoration(
                                  border: Border.symmetric(
                                    horizontal: BorderSide(
                                      color: AppColor.primaryColor,
                                    ),
                                  ),
                                ),
                              ),
                              itemExtent: 70,

                              changeReportingBehavior:
                                  ChangeReportingBehavior.onScrollUpdate,
                              scrollController:
                                  i == 2
                                      ? c.ageFixedScrollController
                                      : i == 3
                                      ? c.heightFixedScrollController
                                      : i == 4
                                      ? c.weightFixedScrollController
                                      : i == 9
                                      ? c.workoutPlanFixedScrollController
                                      : null,

                              onSelectedItemChanged: (value) {
                                if (i == 2) {
                                  c.selectedAge = data['start'] + value;
                                } else if (i == 3) {
                                  c.selectedHeight = data['start'] + value;
                                } else if (i == 4) {
                                  c.selectedweight = data['start'] + value;
                                } else if (i == 9) {
                                  c.selectedWorkoutPlan = data['start'] + value;
                                }
                                c.update();
                              },
                              children: List.generate(
                                (data['end'] - data['start']) + 1,
                                (index) {
                                  int value = data['start'] + index;

                                  bool isSelected =
                                      ((i == 2 && value == c.selectedAge) ||
                                          (i == 3 &&
                                              value == c.selectedHeight) ||
                                          (i == 4 &&
                                              value == c.selectedweight) ||
                                          (i == 9 &&
                                              value == c.selectedWorkoutPlan));
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 8.sp,
                                    children: [
                                      cText(
                                        text: value.toString(),
                                        fontSize: isSelected ? 35.sp : 25.sp,
                                        color:
                                            isSelected
                                                ? AppColor.primaryColor
                                                : AppColor.textPrimaryColor,
                                        fontWeight:
                                            isSelected
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                      ),

                                      if (isSelected)
                                        cText(
                                          text: data['end_point'],
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      if (data['data'] != null) ...[
                        if (data['multi_choice'] ?? false) ...[
                          Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.all(16.h),
                              itemCount: data['data'].length,
                              itemBuilder: (context, index) {
                                var item = data['data'][index];
                                return GestureDetector(
                                  onTap: () {
                                    if (c.currentPage == 7) {
                                      item['selected'] = !item['selected'];
                                      if (item['selected']) {
                                        c.selectedMotivation.remove(
                                          item['title'],
                                        );
                                      } else {
                                        c.selectedMotivation.add(item['title']);
                                      }
                                    } else if (c.currentPage == 6) {
                                      c.selectedWorkoutGoal = item['title'];
                                    } else if (c.currentPage == 5) {
                                      c.selectedActivityLevel = item['title'];
                                    } else if (c.currentPage == 8) {
                                      c.selectedPushUpsDo = item['title'];
                                      c.selectedPushUpsMin = item['min'];
                                      c.selectedPushUpsMax = item['max'];
                                    } else if (c.currentPage == 9) {
                                      c.selectedWorkoutPlan = int.parse(
                                        item['title'],
                                      );
                                    }
                                    if (c.currentPage != 7) {
                                      for (var element in data['data']) {
                                        element['selected'] = false;
                                      }
                                      item['selected'] = true;
                                    }
                                    c.update();
                                  },
                                  child: Container(
                                    width: 1.sw,
                                    padding: EdgeInsets.all(12.h),
                                    margin: EdgeInsets.only(bottom: 15.h),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 2,
                                        color:
                                            item['selected']
                                                ? AppColor.primaryColor
                                                : AppColor.totalPdfBoxColor
                                                    .withOpacity(0.1),
                                      ),
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    child: Row(
                                      spacing: 10.h,
                                      children: [
                                        Icon(Icons.person_2, size: 25.h),
                                        Expanded(
                                          child: Column(
                                            spacing: 5.h,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              cText(
                                                text: item['title'],
                                                fontSize: 15.sp,
                                                fontWeight: FontWeight.w600,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              if (item['sub_title'] != null)
                                                cText(
                                                  text: item['sub_title'],
                                                  fontSize: 10.sp,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  color:
                                                      AppColor
                                                          .lightTextPrimaryColor,
                                                ),
                                            ],
                                          ),
                                        ),
                                        if (item['selected'])
                                          Icon(
                                            Icons.check,
                                            color: AppColor.primaryColor,
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ] else ...[
                          Expanded(
                            flex: 8,
                            child: PageView.builder(
                              controller: PageController(
                                initialPage: c.selectedIndex,
                              ),
                              onPageChanged: (i) {
                                c.selectedIndex = i;
                                c.gender = data['data'][i]['name'];
                                c.update();
                              },
                              itemCount: data['data'].length,
                              itemBuilder: (context, index) {
                                bool isCenter = index == c.selectedIndex;
                                var items = data['data'][index];
                                return AnimatedScale(
                                  scale: isCenter ? 1 : 0.8,
                                  duration: const Duration(milliseconds: 300),
                                  child: AnimatedOpacity(
                                    duration: const Duration(milliseconds: 300),
                                    opacity: isCenter ? 1 : 0.5,
                                    child: Column(
                                      children: [
                                        Expanded(
                                          child: Image.asset(
                                            items["image"],
                                            height: isCenter ? 1.sh : 1.sh,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Text(
                                          items["name"],
                                          style: TextStyle(
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          AppSpacing.h20,
                        ],
                      ],
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}
