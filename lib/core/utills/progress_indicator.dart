import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/widget/circular_progress_widget.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProgressLoader {
  static bool isActive = false;

  static void show({BuildContext? context, String? msg}) {
    // if (isActive) return;
    isActive = true;

    Get.dialog(
      AlertDialog(
        backgroundColor: AppColor.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 25.h, vertical: 25.h),
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomCircularLoader(color: AppColor.primaryColor),
            if (msg != null) ...[
              SizedBox(height: 20.h),
              cText(
                text: msg,
                color: AppColor.whiteColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ],
          ],
        ),
      ),
      // barrierDismissible: false,
    );
  }

  static void hide() {
    if (!isActive) return;
    isActive = false;

    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}
