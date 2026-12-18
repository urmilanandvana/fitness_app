import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ProgressView extends StatefulWidget {
  const ProgressView({super.key});

  @override
  State<ProgressView> createState() => _ProgressViewState();
}

class _ProgressViewState extends State<ProgressView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4), // total time
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    )..addListener(() {
      setState(() {});
    });

    _controller.forward();

    /// Redirect after animation completes
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Get.offAllNamed(AppRoutes.kBottomNavView);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        surfaceTintColor: AppColor.whiteColor,
      ),

      body: Padding(
        padding: EdgeInsets.all(16.h),
        child: Column(
          children: [
            cText(
              text: "Creating Personalized Workout Plan For You",
              color: AppColor.textPrimaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
              textAlign: TextAlign.center,
            ),
            AppSpacing.h10,
            cText(
              text: 'Please Wait...',
              color: AppColor.lightTextPrimaryColor,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
              fontSize: 12.sp,
            ),
            Expanded(
              child: CircularPercentIndicator(
                radius: Get.width / 3,
                lineWidth: 20,
                percent: _animation.value,
                center: cText(
                  text: "${(_animation.value * 100).toInt()}%",
                  color: AppColor.textPrimaryColor,
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w700,
                ),
                progressColor: AppColor.primaryColor,
                rotateLinearGradient: true,
                backgroundColor: AppColor.negativeButtonColor,
                circularStrokeCap: CircularStrokeCap.round,
              ),
            ),
            cText(
              text:
                  'This will just take a moment. Get ready to transform your fitness journey!',
              color: AppColor.lightTextPrimaryColor,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
              fontSize: 12.sp,
            ),
            AppSpacing.h50,
          ],
        ),
      ),
    );
  }
}
