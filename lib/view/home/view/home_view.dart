import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/progress_indicator.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart'
    show CustomCircularLoader;
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/core/widget/text_filed.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      body: GetBuilder<HomeController>(
        builder: (c) {
          return !c.internet
              ? noInternetWidget(
                  onTap: () async {
                    ProgressLoader.show();

                    c.getWorkOut();
                    c.getFocusArea();

                    ProgressLoader.hide();
                  },
                )
              : (!c.isLoadingWorkoutPlan &&
                    (c.workoutModel?.programs ?? []).isEmpty &&
                    !c.isLoadingFocusArea &&
                    (c.workoutModel?.programs ?? []).isEmpty)
              ? noDataWidget()
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textFiled(
                        onTap: () {
                          Get.toNamed(AppRoutes.kSearchWorkoutView);
                        },
                        contentPadding: EdgeInsets.all(2),
                        readOnly: true,
                        controller: TextEditingController(),
                        prefixIcon: Icon(
                          Icons.search,
                          size: 20.h,
                          color: AppColor.textPrimaryColor,
                        ),
                        hintText: 'Search workout plan',
                      ),
                      AppSpacing.h16,
                      if (!c.isLoadingWorkoutPlan &&
                          c.workoutModel != null &&
                          (c.workoutModel?.programs ?? []).isNotEmpty) ...[
                        cText(
                          text: "Workout Plan For You",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        AppSpacing.h20,
                        ...List.generate(
                          ((c.workoutModel?.programs ?? []).length > 2
                              ? 2
                              : (c.workoutModel?.programs ?? []).length),
                          (index) {
                            final data =
                                (c.workoutModel?.programs ?? [])[index];
                            return imageWithTextWidget(
                              onTap: () {
                                c.getProgramRoutines(
                                  id: (data.levelId ?? '').toString(),
                                );
                                Get.toNamed(AppRoutes.kProgramRoutinesView);
                              },
                              padding: EdgeInsets.only(bottom: 20.h),
                              image: data.image ?? '',
                              title: data.title ?? '',
                              firstText: '${data.time} mins',
                              secondText: data.level ?? '',
                            );
                          },
                        ),
                      ] else if (c.isLoadingWorkoutPlan)
                        SizedBox(
                          height: 0.2.sh,
                          child: Center(
                            child: CustomCircularLoader(
                              color: AppColor.primaryColor,
                            ),
                          ),
                        ),
                      if (!c.isLoadingFocusArea &&
                          c.focusAreasModel != null &&
                          (c.focusAreasModel?.focusAreas ?? []).isNotEmpty) ...[
                        cText(
                          text: "Body Focus Area",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        AppSpacing.h20,
                        MasonryGridView.builder(
                          itemCount:
                              (c.focusAreasModel?.focusAreas ?? []).length,
                          padding: EdgeInsets.all(0),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                              ),
                          crossAxisSpacing: 15.sp,
                          mainAxisSpacing: 15.sp,
                          itemBuilder: (context, index) {
                            final data =
                                (c.focusAreasModel?.focusAreas ?? [])[index];
                            return imageWithTextWidget(
                              image: data.image ?? '',
                              title: data.title ?? '',
                              fontSizeTitle: 16.sp,
                              mainAxisAlignment: MainAxisAlignment.end,
                              onTap: () {
                                c.getFocusAreaPrograms(
                                  bodyFousArea: data.title ?? '',
                                );
                                Get.toNamed(
                                  AppRoutes.kBodyFocusAreaView,
                                  arguments: {'title': data.title ?? ''},
                                );
                              },
                            );
                          },
                        ),
                      ] else if (c.isLoadingFocusArea)
                        SizedBox(
                          height: 0.3.sh,
                          child: Center(
                            child: CustomCircularLoader(
                              color: AppColor.primaryColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
        },
      ),
    );
  }
}
