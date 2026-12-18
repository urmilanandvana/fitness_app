import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:fitness_app/view/home/widget/popular_workout_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BodyFocusAreaView extends StatelessWidget {
  const BodyFocusAreaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        surfaceTintColor: AppColor.whiteColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColor.textPrimaryColor),
        ),
        centerTitle: true,
        title: cText(
          text: Get.arguments?['title'] ?? '',
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
      ),
      body: GetBuilder<HomeController>(
        builder: (c) {
          return c.isLoadingFocusAreaPrograms
              ? Center(
                  child: CustomCircularLoader(color: AppColor.primaryColor),
                )
              : (!c.isLoadingFocusAreaPrograms &&
                    c.focusAreaPrograms != null &&
                    (c.focusAreaPrograms?.programs ?? []).isNotEmpty)
              ? ListView.builder(
                  padding: EdgeInsets.all(16.h),
                  itemCount: (c.focusAreaPrograms?.programs ?? []).length,
                  itemBuilder: (context, index) {
                    final data = (c.focusAreaPrograms?.programs ?? [])[index];

                    return popularWorkoutWidget(
                      margin: EdgeInsets.only(bottom: 16.h),
                      image: data.image ?? '',
                      title: data.title ?? '',
                      time: "${data.time ?? ''} minutes",
                      roll: data.level ?? '',
                      onTap: () {
                        // Get.toNamed(AppRoutes.kHomeDetailsView);
                        c.getProgramRoutines(
                          id: (data.levelId ?? '').toString(),
                        );
                        Get.toNamed(AppRoutes.kProgramRoutinesView);
                      },
                    );
                  },
                )
              : noDataWidget(
                  msg: c.isErrorFocusAreaPrograms
                      ? Global.errorMsg
                      : Global.emtyMsg,
                );
        },
      ),
    );
  }
}
