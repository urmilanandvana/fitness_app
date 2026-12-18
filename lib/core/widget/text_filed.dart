import 'package:fitness_app/core/utills/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

Widget textFiled({
  required TextEditingController controller,
  TextStyle? style,
  TextStyle? hintStyle,
  String? hintText,
  TextAlign textAlign = TextAlign.start,
  bool readOnly = false,
  void Function()? onTap,
  void Function(String)? onChanged,
  int? maxLines,
  BoxConstraints? constraints,
  String? suffixText,
  TextInputType? keyboardType,
  EdgeInsetsGeometry? contentPadding,
  Widget? suffixIcon,
  Widget? prefixIcon,
}) {
  return TextFormField(
    controller: controller,
    cursorColor: AppColor.blackColor,
    textAlign: textAlign,
    onChanged: onChanged,
    readOnly: readOnly,
    onTap: onTap,
    cursorWidth: 1,
    keyboardType: keyboardType,
    maxLines: maxLines,
    style:
        style ??
        TextStyle(
          color: AppColor.textPrimaryColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
    scrollPadding: EdgeInsets.zero,
    decoration: InputDecoration(
      constraints: constraints,
      contentPadding: contentPadding,
      hintText: hintText,
      isDense: true,
      suffixText: suffixText,
      suffixStyle: TextStyle(fontSize: 14.sp, color: AppColor.textPrimaryColor),
      suffixIcon: suffixIcon,
      prefixIcon: prefixIcon,
      hintStyle:
          hintStyle ?? TextStyle(color: AppColor.greyColor, fontSize: 14.sp),
      border: OutlineInputBorder(borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: BorderSide(color: AppColor.primaryColor),
      ),
    ),
  );
}

Widget textPhoneFiled({
  required TextEditingController controller,
  TextStyle? style,
  TextStyle? hintStyle,
  String? hintText,
  TextAlign textAlign = TextAlign.start,
  bool readOnly = false,
  void Function()? onTap,
  void Function(PhoneNumber)? onChanged,
  BoxConstraints? constraints,
  String? suffixText,
  Widget? suffixIcon,
  Widget? prefixIcon,
}) {
  return IntlPhoneField(
    controller: controller,
    cursorColor: AppColor.blackColor,
    textAlign: textAlign,
    onChanged: onChanged,
    readOnly: readOnly,
    onTap: onTap,
    cursorWidth: 1,
    keyboardType: TextInputType.phone,
    style:
        style ??
        TextStyle(
          color: AppColor.textPrimaryColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
    decoration: InputDecoration(
      constraints: constraints,
      contentPadding: EdgeInsets.all(2),
      hintText: hintText,
      isDense: true,
      suffixText: suffixText,
      suffixStyle: TextStyle(fontSize: 14.sp, color: AppColor.textPrimaryColor),
      suffixIcon: suffixIcon,
      prefixIcon: prefixIcon,
      hintStyle:
          hintStyle ?? TextStyle(color: AppColor.greyColor, fontSize: 14.sp),
      border: OutlineInputBorder(borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: BorderSide(color: AppColor.primaryColor),
      ),
    ),
  );
}
