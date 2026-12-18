import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/database/hive_service.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      if (HiveService().getValue(HiveService.userId) != null) {
        Get.offAllNamed(AppRoutes.kBottomNavView);
      } else {
        Get.offAllNamed(AppRoutes.kLightSignUpView);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            "assets/images/splash.jpg",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Container(
            color: AppColor.primaryColor.withOpacity(0.6),
            height: double.infinity,
            width: double.infinity,
          ),

          Positioned(bottom: 0.1.sh, child: CustomCircularLoader()),
        ],
      ),
    );
  }
}
