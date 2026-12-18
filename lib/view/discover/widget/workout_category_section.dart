import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/home/widget/popular_workout_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget workoutCategorySection({required String title, bool? hideViewAll}) {
  return Column(
    children: [
      viewAllText(title: title, hideViewAll: hideViewAll),

      AppSpacing.h20,

      ListView.builder(
        itemCount: 3,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return popularWorkoutWidget(
            margin: EdgeInsets.only(bottom: 16.h),
            image: "assets/images/home_1.jpg",
            title: "Shoulder Sculptor",
            time: "30 minutes",
            roll: "Intermediate",
            onTap: () {
              Get.toNamed(AppRoutes.kHomeDetailsView);
            },
          );
        },
      ),

      AppSpacing.h5,
    ],
  );
}
