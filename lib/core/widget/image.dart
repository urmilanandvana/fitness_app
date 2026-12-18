import 'package:cached_network_image/cached_network_image.dart';
import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:flutter/material.dart';

import 'package:skeletonizer/skeletonizer.dart';

Widget netWorkImage({
  Key? key,
  required String imageUrl,
  BoxFit? fit,
  double? width,
  double? height,
  void Function()? onTap,
  bool? like,
  double? radius,
  int? memCacheWidth,
  int? memCacheHeight,
}) {
  if (imageUrl.isEmpty) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: AppColor.blackColor,
        borderRadius: BorderRadius.circular(radius ?? 12),
      ),
      child: Image.asset("assets/images/home_2.jpg", fit: fit),
    );
  }

  return CachedNetworkImage(
    key: key,
    imageUrl: imageUrl,
    cacheKey: imageUrl,
    useOldImageOnUrlChange: true,
    height: height,
    width: width,
    fit: fit,
    memCacheWidth: memCacheWidth,
    memCacheHeight: memCacheHeight,
    fadeInDuration: const Duration(milliseconds: 400),
    fadeOutDuration: const Duration(milliseconds: 200),
    placeholderFadeInDuration: const Duration(milliseconds: 300),
    placeholder: (context, url) => Skeletonizer(
      enabled: true,
      containersColor: AppColor.lableColor,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          borderRadius: BorderRadius.circular(radius ?? 12),
        ),
      ),
    ),
    errorListener: (value) {
      Global.printDebug("CachedNetworkImage Error: $value for URL: $imageUrl");
    },
    errorWidget: (context, url, error) => Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: AppColor.blackColor,
        borderRadius: BorderRadius.circular(radius ?? 12),
      ),
      child: Image.asset("assets/images/home_2.jpg", fit: fit),
    ),
  );
}
