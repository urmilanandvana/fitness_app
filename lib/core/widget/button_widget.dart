import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonWidget extends StatelessWidget {
  final void Function()? onTap;
  final String text;
  final Color? textColor;
  final Color? bgColor;
  final double? radius;

  final FontWeight? fontWeight;

  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  final Widget? leadingWidget;
  final Widget? tralingWidget;

  final BoxBorder? border;
  final double? fontSize;
  final double? height;

  const ButtonWidget({
    super.key,
    this.onTap,
    required this.text,
    this.bgColor,
    this.textColor,
    this.padding,
    this.radius,
    this.fontWeight,
    this.margin,
    this.leadingWidget,
    this.tralingWidget,
    this.border,
    this.fontSize,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin,
        height: height,
        padding:
            padding ?? EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor ?? AppColor.primaryColor,
          borderRadius: BorderRadius.circular(radius ?? 50.r),

          border: border,
        ),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingWidget != null) leadingWidget!,
            Flexible(
              child: cText(
                text: text,
                fontWeight: fontWeight,
                color: textColor ?? AppColor.whiteColor,
                textAlign: TextAlign.center,
                fontSize: fontSize ?? 12.sp,
              ),
            ),
            if (tralingWidget != null) tralingWidget!,
          ],
        ),
      ),
    );
  }
}
