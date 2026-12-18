import 'package:fitness_app/core/utills/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DialogUtils {
  static Future<DateTime?> datePicker({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
  }) async {
    return await showDatePicker(
      context: context,
      firstDate: firstDate ?? DateTime.now(),
      lastDate: DateTime(3000),
    );
  }

  static toast({required String msg}) async {
    await Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: AppColor.textPrimaryColor,
      textColor: Colors.white,
      fontSize: 16.sp,
    );
  }
}
