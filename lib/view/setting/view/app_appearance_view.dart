import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AppAppearanceView extends StatelessWidget {
  const AppAppearanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        surfaceTintColor: AppColor.whiteColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back, color: AppColor.blackColor),
        ),
        centerTitle: true,
        title: cText(
          text: "App Appearance",
          color: AppColor.textPrimaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
      ),
      body: Padding(padding: EdgeInsets.all(16.h), child: Column(children: [
        
      ])),
    );
  }
}
