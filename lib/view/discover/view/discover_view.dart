import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/progress_indicator.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/core/widget/text_filed.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/discover/controller/discover_controller.dart';
import 'package:fitness_app/view/discover/widget/workout_category_section.dart';
import 'package:fitness_app/view/discover/widget/workout_section.dart';
import 'package:fitness_app/view/home/widget/popular_workout_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DiscoverView extends StatelessWidget {
  const DiscoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      body: GetBuilder<DiscoverController>(
        builder: (c) {
          return !c.internet
              ? noInternetWidget(
                  onTap: () async {
                    ProgressLoader.show();
                    await c.getWorkOut();
                    ProgressLoader.hide();
                  },
                )
              : (!c.isLoadingWorkoutPlan &&
                    (c.workoutBeginnerModel.programs ?? []).isEmpty &&
                    (c.workoutInterMediateModel.programs ?? []).isEmpty &&
                    (c.workoutAdvancedModel.programs ?? []).isEmpty)
              ? noDataWidget()
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16.h),
                  child: Column(
                    children: [
                      textFiled(
                        onTap: () {
                          Get.toNamed(AppRoutes.kSearchWorkoutView);
                        },
                        readOnly: true,
                        controller: TextEditingController(),
                        contentPadding: EdgeInsets.all(2),
                        prefixIcon: Icon(
                          Icons.search,
                          size: 20.h,
                          color: AppColor.textPrimaryColor,
                        ),
                        hintText: 'Search workout plan',
                      ),
                      AppSpacing.h16,
                      // workoutCategorySection(title: "Popular Wokrouts"),
                      if (c.isLoadingWorkoutPlan)
                        SizedBox(
                          height: 0.3.sh,
                          child: Center(
                            child: CustomCircularLoader(
                              color: AppColor.primaryColor,
                            ),
                          ),
                        )
                      else ...[
                        if ((c.workoutBeginnerModel.programs ?? []).isNotEmpty)
                          workoutSection(
                            title: "Bignner",
                            program: (c.workoutBeginnerModel.programs ?? []),

                            onTapViewAll: () {
                              Get.toNamed(
                                AppRoutes.kWorkoutDetailView,
                                arguments: {
                                  'title': 'Bignner',
                                  'data': c.workoutBeginnerModel,
                                },
                              );
                            },
                          ),
                        if ((c.workoutInterMediateModel.programs ?? [])
                            .isNotEmpty)
                          workoutSection(
                            title: "Intermediate",
                            program:
                                (c.workoutInterMediateModel.programs ?? []),
                            onTapViewAll: () {
                              Get.toNamed(
                                AppRoutes.kWorkoutDetailView,
                                arguments: {
                                  'title': 'Intermediate',
                                  'data': c.workoutInterMediateModel,
                                },
                              );
                            },
                          ),
                        if ((c.workoutAdvancedModel.programs ?? []).isNotEmpty)
                          workoutSection(
                            title: "Advanced",
                            program: (c.workoutAdvancedModel.programs ?? []),
                            onTapViewAll: () {
                              Get.toNamed(
                                AppRoutes.kWorkoutDetailView,
                                arguments: {
                                  'title': 'Advanced',
                                  'data': c.workoutAdvancedModel,
                                },
                              );
                            },
                          ),
                      ],
                      // workoutCategorySection(title: "Challenges"),
                    ],
                  ),
                );
        },
      ),
    );
  }
}
