import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/widget/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportView extends StatelessWidget {
  const ReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.h),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Flexible(
                  child: statCard(
                    icon: Icons.directions_run_outlined,
                    value: "15",
                    label: "Workouts",
                    color: AppColor.redShadeColor,
                  ),
                ),
                Flexible(
                  child: statCard(
                    icon: Icons.watch_later_outlined,
                    value: "20",
                    label: "minutes",
                    color: AppColor.greenShadeColor,
                  ),
                ),
                Flexible(
                  child: statCard(
                    icon: Icons.local_fire_department_outlined,
                    value: "250",
                    label: "kcal",

                    color: AppColor.orangeShadeColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
