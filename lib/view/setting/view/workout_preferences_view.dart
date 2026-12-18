import 'dart:developer';

import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/setting/controller/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

class WorkoutPreferencesView extends StatelessWidget {
  const WorkoutPreferencesView({super.key});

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
          text: "Workout Preferences",
          color: AppColor.textPrimaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
      ),
      body: GetBuilder<SettingController>(
        builder: (c) {
          List workoutPrefList = [
            {
              'id': 0,
              "title": 'Gender',
              "value": c.userData?.gender ?? '',
              'page_index': 0,
            },
            {
              'id': 1,
              "title": 'Workout Focus Area',
              "value": c.userData?.focusArea ?? '',
              'page_index': 1,
            },
            {
              'id': 2,
              "title": 'Age',
              "value": c.userData?.age ?? 0,
              'unit': ' years',
              'page_index': 2,
            },
            {
              'id': 3,
              "title": 'Height',
              "value": c.userData?.height ?? 0,
              'unit': ' cm',

              'page_index': 3,
            },
            {
              'id': 4,
              "title": 'Weight',
              "value": c.userData?.weight ?? 0,
              'unit': ' kg',

              'page_index': 4,
            },
            {
              'id': 5,
              "title": 'Weekly Workout Plan',
              "value": c.userData?.weeklyWorkoutPlan ?? 0,
              'unit': ' days',

              'page_index': 9,
            },
            {'id': 6, "title": 'Training Rest', "value": '20 sec'},
            {'id': 7, "title": 'Countdown Time', "value": '10 sec'},
            {'id': 8, "title": 'Sound Options', "value": ''},
            {'id': 9, "title": 'Weight Unit', "value": 'kg'},
            {'id': 10, "title": 'height Unit', "value": 'cm'},
            {
              'id': 11,
              "title": 'Remind me to Workout',
              "value": true,
              'switch': true,
            },
            {
              'id': 12,
              "title": 'Keep the Screen On',
              "value": true,
              'switch': true,
            },
            {'id': 13, "title": 'Clear Cache', "value": ''},
          ];
          return SingleChildScrollView(
            padding: EdgeInsets.all(16.h),
            child: Column(
              children: List.generate(workoutPrefList.length, (index) {
                final data = workoutPrefList[index];
                return GestureDetector(
                  onTap: () async {
                    if (data['page_index'] != null) {
                      log("-------------value ---->${data['value']}");
                      final result = await Get.toNamed(
                        AppRoutes.kLightSignUpView,
                        arguments: {
                          'page_index': data['page_index'],
                          'title': data['title'],
                          'value': data['value'],
                        },
                      );

                      if (result != null) {
                        c.getUserData();
                      }
                    }
                  },
                  child: Container(
                    color: AppColor.whiteColor,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Row(
                      spacing: 12.w,
                      children: [
                        Expanded(
                          child: cText(
                            text: data['title'],
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            color: data['color'],
                          ),
                        ),
                        if (data['switch'] ?? false)
                          FlutterSwitch(
                            width: 60,
                            height: 30,
                            activeColor: AppColor.primaryColor,
                            inactiveColor: AppColor.lableColor,
                            value: data['value'],
                            onToggle: (val) {
                              data['value'] = !data['value'];
                              c.update();
                            },
                          )
                        else
                          cText(
                            text:
                                '${data['value']}${data['unit'] != null ? '${data['unit']}' : ''}',
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColor.lightTextPrimaryColor,
                          ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColor.blackColor,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
