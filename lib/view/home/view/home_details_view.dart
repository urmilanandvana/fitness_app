import 'dart:developer';

import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/utills/permission.dart';
import 'package:fitness_app/core/utills/progress_indicator.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/image.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomeDetailsView extends StatelessWidget {
  const HomeDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,

      bottomNavigationBar: IntrinsicHeight(
        child: ButtonWidget(
          text: 'START',

          onTap: () {
            Get.find<HomeController>().showWorkoutPageIndex = 0;
            Get.find<HomeController>().currentWorkoutIndex = 0;
            Get.find<HomeController>().secounds = 59;
            Get.find<HomeController>().restTime = 12;
            Get.toNamed(AppRoutes.kGetReadyView);
          },
          margin: EdgeInsets.only(bottom: 16.h, left: 16.h, right: 16.h),
        ),
      ),
      body: GetBuilder<HomeController>(
        builder: (c) {
          return !c.internet
              ? noInternetWidget(
                  onTap: () async {
                    ProgressLoader.show();

                    c.internet = await isInternet();
                    c.update();
                    ProgressLoader.hide();
                  },
                )
              : c.isLoadingRoutineDetails
              ? Center(
                  child: CustomCircularLoader(color: AppColor.primaryColor),
                )
              : (!c.isLoadingRoutineDetails && c.routineDetailsModel != null)
              ? SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          netWorkImage(
                            imageUrl: c.routineDetailsModel?.image ?? "",
                            height: 0.2.sh,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            memCacheWidth: 800,
                          ),
                          Container(
                            height: 0.2.sh,
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(horizontal: 16.h),
                            alignment: Alignment.centerLeft,
                            color: AppColor.blackColor.withOpacity(0.3),
                            child: GestureDetector(
                              onTap: () {
                                Get.back();
                              },
                              child: Icon(
                                Icons.arrow_back,
                                size: 22.h,
                                color: AppColor.whiteColor,
                              ),
                            ),
                          ),
                        ],
                      ),

                      Padding(
                        padding: EdgeInsets.all(16.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            cText(
                              text: c.routineDetailsModel?.title ?? '',
                              color: AppColor.textPrimaryColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 22.sp,
                            ),
                            AppSpacing.h10,
                            cText(
                              text: c.routineDetailsModel?.description ?? '',
                              color: AppColor.text2Color,
                              fontSize: 14.sp,
                            ),
                            AppSpacing.h20,
                            Row(
                              spacing: 10.w,
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Flexible(
                                  child: statCard(
                                    icon: Icons.directions_run_outlined,
                                    value:
                                        c.routineDetailsModel?.workouts?.length
                                            .toString() ??
                                        '0',
                                    label: "Workouts",
                                  ),
                                ),
                                Flexible(
                                  child: statCard(
                                    icon: Icons.watch_later_outlined,
                                    value: (c.routineDetailsModel?.time ?? '0')
                                        .toString(),
                                    label: "minutes",
                                  ),
                                ),
                                Flexible(
                                  child: statCard(
                                    icon: Icons.local_fire_department_outlined,
                                    value: (c.routineDetailsModel?.kcal ?? '0')
                                        .toString(),
                                    label: "kcal",
                                  ),
                                ),
                              ],
                            ),
                            AppSpacing.h20,
                            Row(
                              spacing: 16.sp,
                              children: [
                                for (
                                  int i = 0;
                                  i < Global.buttonText.length;
                                  i++
                                )
                                  Expanded(
                                    child: ButtonWidget(
                                      onTap: () {
                                        c.buttonIndex = i;
                                        c.update();
                                      },
                                      text: Global.buttonText[i],
                                      radius: 10.r,
                                      fontWeight: FontWeight.w600,
                                      textColor: c.buttonIndex == i
                                          ? null
                                          : AppColor.textPrimaryColor,
                                      bgColor: c.buttonIndex == i
                                          ? null
                                          : AppColor.totalPdfBoxColor
                                                .withOpacity(0.1),
                                    ),
                                  ),
                              ],
                            ),

                            AppSpacing.h20,

                            if ((c.routineDetailsModel?.workouts ?? [])
                                .isNotEmpty)
                              ...List.generate(
                                (c.routineDetailsModel?.workouts ?? []).length,
                                (i) {
                                  final data =
                                      (c.routineDetailsModel?.workouts ??
                                      [])[i];
                                  log("----------workout --->${data.toJson()}");
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 15.h),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.drag_indicator,
                                          color: AppColor.lightTextPrimaryColor,
                                        ),
                                        AppSpacing.w20,

                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12.r,
                                          ),
                                          child: netWorkImage(
                                            imageUrl: data.animationUrl ?? '',
                                            width: 0.2.sw,
                                            memCacheWidth: 200,
                                          ),
                                        ),
                                        AppSpacing.w20,
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              cText(
                                                text: data.name ?? '',
                                                color:
                                                    AppColor.textPrimaryColor,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16.sp,
                                              ),
                                              AppSpacing.h5,
                                              cText(
                                                text: data.repsTime ?? '',
                                                color: AppColor
                                                    .lightTextPrimaryColor,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 12.sp,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              : noDataWidget(msg: Global.emtyMsg);
        },
      ),
    );
  }
}
