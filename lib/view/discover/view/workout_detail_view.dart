import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/utills/permission.dart';
import 'package:fitness_app/core/utills/progress_indicator.dart';

import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/model/workout_model.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/discover/controller/discover_controller.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class WorkoutDetailView extends StatelessWidget {
  const WorkoutDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    WorkoutModel? workoutModel = Get.arguments?['data'];
    String title = Get.arguments?['title'] ?? '';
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
        title: cText(text: title, fontWeight: FontWeight.w600, fontSize: 16.sp),
      ),

      body: GetBuilder<DiscoverController>(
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
              : (workoutModel != null &&
                    (workoutModel.programs ?? []).isNotEmpty)
              ? ListView.builder(
                  itemCount: workoutModel.programs?.length,

                  padding: EdgeInsets.all(16.h),
                  shrinkWrap: true,

                  itemBuilder: (context, index) {
                    final data = workoutModel.programs?[index];
                    return imageWithTextWidget(
                      onTap: () {
                        Get.find<HomeController>().getProgramRoutines(
                          id: (data?.levelId ?? '').toString(),
                        );
                        Get.toNamed(AppRoutes.kProgramRoutinesView);
                      },
                      padding: EdgeInsets.only(bottom: 16.h),
                      image: data?.image ?? '',
                      title: data?.title ?? '',
                      firstText: '${data?.time ?? ''} mins',
                      secondText: (data?.level ?? '').toString(),
                    );
                  },
                )
              : noDataWidget(msg: Global.emtyMsg);
        },
      ),
    );
  }
}
