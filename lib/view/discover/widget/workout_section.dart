import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/model/workout_model.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

workoutSection({
  required String title,
  bool? hideViewAll,
  void Function()? onTapViewAll,

  required List<Program> program,
}) {
  return Column(
    children: [
      viewAllText(title: title, hideViewAll: hideViewAll, onTap: onTapViewAll),

      AppSpacing.h20,
      ListView.builder(
        itemCount: (program.length > 2) ? 2 : program.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final data = program[index];
          return imageWithTextWidget(
            onTap: () {
              Get.find<HomeController>().getProgramRoutines(
                id: (data.levelId ?? '').toString(),
              );
              Get.toNamed(AppRoutes.kProgramRoutinesView);
            },
            padding: EdgeInsets.only(bottom: 16.h),
            image: data.image ?? '',
            title: data.title ?? '',
            firstText: '${data.time ?? ''} mins',
            secondText: data.level ?? '',
          );
        },
      ),
      AppSpacing.h5,
    ],
  );
}
