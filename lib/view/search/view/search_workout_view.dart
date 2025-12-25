import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/core/widget/text_filed.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/discover/controller/discover_controller.dart';
import 'package:fitness_app/view/discover/widget/workout_category_section.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:fitness_app/view/home/widget/popular_workout_widget.dart';
import 'package:fitness_app/view/search/controller/search_workout_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchWorkoutView extends StatelessWidget {
  const SearchWorkoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        appBar: AppBar(
          backgroundColor: AppColor.whiteColor,
          surfaceTintColor: AppColor.whiteColor,
          leading: Container(),
          toolbarHeight: 1,
        ),
        body: GetBuilder<SearchWorkoutController>(
          builder: (c) {
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(16.h),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: AppColor.blackColor,
                        ),
                      ),
                      Expanded(
                        child: textFiled(
                          controller: c.searchTXTController,
                          onChanged: (p0) {
                            c.update();
                          },
                          suffixIcon:
                              c.searchTXTController.text.isEmpty
                                  ? null
                                  : GestureDetector(
                                    onTap: () {
                                      c.searchTXTController.text = '';
                                      c.update();
                                    },
                                    child: Icon(
                                      Icons.close,
                                      color: AppColor.blackColor,
                                    ),
                                  ),
                          prefixIcon: Icon(
                            Icons.search,
                            size: 20.h,
                            color: AppColor.textPrimaryColor,
                          ),
                          hintText: 'Search workout plan',
                        ),
                      ),
                    ],
                  ),
                ),
                AppSpacing.h10,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.h),
                  child: Row(
                    children: [
                      IntrinsicWidth(
                        child: ButtonWidget(
                          onTap: () {
                            if (c.selectedType != "All") {
                              c.selectedType = 'All';

                              c.getWorkOut();
                              c.update();
                            }
                          },
                          margin: EdgeInsets.only(right: 10.w),
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          text: "All",
                          border:
                              c.selectedType == 'All'
                                  ? null
                                  : Border.all(color: AppColor.greyColor),
                          bgColor:
                              c.selectedType == "All"
                                  ? AppColor.primaryColor
                                  : AppColor.whiteColor,
                          textColor:
                              c.selectedType == "All"
                                  ? AppColor.whiteColor
                                  : AppColor.blackColor,
                          height: 40.h,
                        ),
                      ),
                      ...List.generate(
                        Get.find<DiscoverController>().workoutType.length,
                        (index) {
                          final data =
                              Get.find<DiscoverController>().workoutType[index];
                          return IntrinsicWidth(
                            child: ButtonWidget(
                              onTap: () {
                                if (c.selectedType != data) {
                                  c.selectedType = data;
                                  c.getWorkOut();
                                  c.update();
                                }
                              },

                              margin: EdgeInsets.only(right: 10.w),
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              text: data,
                              border:
                                  c.selectedType == data
                                      ? null
                                      : Border.all(color: AppColor.greyColor),
                              bgColor:
                                  c.selectedType == data
                                      ? AppColor.primaryColor
                                      : AppColor.whiteColor,
                              textColor:
                                  c.selectedType == data
                                      ? AppColor.whiteColor
                                      : AppColor.blackColor,
                              height: 40.h,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                AppSpacing.h20,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.h),
                  child: viewAllText(
                    title: 'Most Popular Searches',
                    hideViewAll: true,
                  ),
                ),
                AppSpacing.h20,

                Expanded(
                  child:
                      c.isLoadingWorkoutPlan
                          ? Center(
                            child: CustomCircularLoader(
                              color: AppColor.primaryColor,
                            ),
                          )
                          : (!c.isLoadingWorkoutPlan &&
                              c.workoutModel != null &&
                              (c.workoutModel?.programs ?? []).isNotEmpty)
                          ? ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 16.h),
                            itemCount: (c.workoutModel?.programs ?? []).length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final data =
                                  (c.workoutModel?.programs ?? [])[index];
                              return (data.title ?? '').toLowerCase().contains(
                                    c.searchTXTController.text
                                        .trim()
                                        .toLowerCase(),
                                  )
                                  ? popularWorkoutWidget(
                                    margin: EdgeInsets.only(bottom: 16.h),
                                    image: data.image ?? '',
                                    title: data.title ?? '',
                                    time: "${data.time ?? ''} minutes",
                                    roll: data.level ?? '',
                                    onTap: () {
                                      Get.find<HomeController>()
                                          .getProgramRoutines(
                                            id: data.levelId ?? '',
                                          );
                                      Get.toNamed(
                                        AppRoutes.kProgramRoutinesView,
                                      );
                                      // Get.toNamed(AppRoutes.kHomeDetailsView);
                                    },
                                  )
                                  : Container();
                            },
                          )
                          : Container(),
                ),
                AppSpacing.h5,
              ],
            );
          },
        ),
      ),
    );
  }
}
