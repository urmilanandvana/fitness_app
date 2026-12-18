import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/utills/permission.dart';
import 'package:fitness_app/core/utills/progress_indicator.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProgramRoutinesView extends StatelessWidget {
  const ProgramRoutinesView({super.key});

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
          text: Get.find<HomeController>().programRoutinesModel?.title ?? '',
          fontWeight: FontWeight.w600,

          textAlign: TextAlign.center,
          fontSize: 16.sp,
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
              : c.isLoadingProgramRoutines
              ? Center(
                  child: CustomCircularLoader(color: AppColor.primaryColor),
                )
              : (!c.isLoadingProgramRoutines && c.programRoutinesModel != null)
              ? SingleChildScrollView(
                  padding: EdgeInsets.all(16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // cText(
                      //   text: c.programRoutinesModel?.title ?? '',
                      //   color: AppColor.textPrimaryColor,
                      //   fontWeight: FontWeight.w600,
                      //   fontSize: 18.sp,
                      // ),
                      AppSpacing.h10,
                      cText(
                        text: c.programRoutinesModel?.programDescription ?? "",
                        color: AppColor.lableColor,
                        fontSize: 12.sp,
                      ),
                      AppSpacing.h20,

                      (!c.isLoadingProgramRoutines &&
                              (c.programRoutinesModel?.routines ?? [])
                                  .isNotEmpty)
                          ? ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount:
                                  (c.programRoutinesModel?.routines ?? [])
                                      .length,

                              itemBuilder: (context, index) {
                                final data =
                                    (c.programRoutinesModel?.routines ??
                                    [])[index];

                                return imageWithTextWidget(
                                  onTap: () {
                                    c.getRoutineDetails(
                                      id: (data.routineId ?? '').toString(),
                                    );
                                    Get.toNamed(AppRoutes.kHomeDetailsView);
                                  },
                                  padding: EdgeInsets.only(bottom: 20.h),
                                  image: '',
                                  title: data.routineName ?? '',
                                  firstText: '${data.durationMin} mins',
                                  secondText:
                                      c.programRoutinesModel?.levelName ?? '',
                                );
                              },
                            )
                          : Center(child: cText(text: Global.emtyMsg)),
                    ],
                  ),
                )
              : noDataWidget(msg: Global.emtyMsg);
        },
      ),
    );
  }
}
