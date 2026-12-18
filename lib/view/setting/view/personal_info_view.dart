import 'dart:developer';
import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/app_spacing.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/button_widget.dart';
import 'package:fitness_app/core/widget/image.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/core/widget/text_filed.dart';
import 'package:fitness_app/view/setting/controller/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PersonalInfoView extends StatelessWidget {
  const PersonalInfoView({super.key});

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
          text: "Personal Info",
          color: AppColor.textPrimaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
      ),

      bottomNavigationBar: IntrinsicHeight(
        child: Padding(
          padding: EdgeInsets.only(bottom: 25.h, left: 16.h, right: 16.h),
          child: ButtonWidget(
            text: 'Save',
            onTap: () {
              Get.find<SettingController>().updateUser(context: context);
            },
          ),
        ),
      ),
      body: GetBuilder<SettingController>(
        builder: (c) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Stack(
                    children: [
                      Container(
                        height: Get.width * 0.2,
                        width: Get.width * 0.2,
                        margin: EdgeInsets.only(bottom: 3.h, right: 3.h),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.primaryColor.withOpacity(0.1),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child:
                              c.imageFile != null ||
                                      c.userData?.profileImage != null
                                  ? Image.file(
                                    c.imageFile ??
                                        File(c.userData?.profileImage ?? ''),
                                    fit: BoxFit.cover,
                                  )
                                  : Container(),
                        ),
                      ),

                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () async {
                            c.imageFile = await Global.imagePicker();
                            c.update();
                          },
                          child: Container(
                            padding: EdgeInsets.all(5.h),
                            decoration: BoxDecoration(
                              color: AppColor.primaryColor,
                              borderRadius: BorderRadius.circular(5.r),
                            ),

                            child: Icon(
                              Icons.edit,
                              color: AppColor.whiteColor,
                              size: 12.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AppSpacing.h30,
                cText(
                  text: "Full Name",
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
                AppSpacing.h5,
                textFiled(
                  controller: c.nameTXTController,
                  hintText: "Enter Full Name",
                ),
                AppSpacing.h16,
                cText(
                  text: "Email",
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
                AppSpacing.h5,
                textFiled(
                  controller: c.emailTXTController,
                  hintText: "Enter Email",

                  keyboardType: TextInputType.emailAddress,
                ),
                AppSpacing.h16,
                cText(
                  text: "Country",
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
                AppSpacing.h5,
                textFiled(
                  controller: c.countryTXTController,
                  hintText: "Select Country",
                  readOnly: true,
                  suffixIcon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColor.blackColor,
                  ),
                  onTap: () async {
                    showCountryPicker(
                      context: context,
                      showPhoneCode:
                          false, // optional. Shows phone code before the country name.
                      onSelect: (Country country) {
                        c.countryTXTController.text = country.name;
                        c.update();
                      },
                      countryListTheme: CountryListThemeData(
                        inputDecoration: InputDecoration(
                          isDense: true,
                          hintText: "Search Country",
                          suffixStyle: TextStyle(
                            fontSize: 14.sp,
                            color: AppColor.textPrimaryColor,
                          ),
                          hintStyle: TextStyle(
                            color: AppColor.greyColor,
                            fontSize: 14.sp,
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(
                              color: AppColor.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                // AppSpacing.h16,
                // cText(
                //   text: "Phone Number",
                //   fontWeight: FontWeight.w600,
                //   fontSize: 16.sp,
                // ),
                // AppSpacing.h5,
                // textPhoneFiled(
                //   controller: c.phoneNumberTXTController,
                //   hintText: "Enter Phone Number",
                // ),
                AppSpacing.h16,
                cText(
                  text: "Gender",
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
                AppSpacing.h5,

                Row(
                  spacing: 10.w,
                  children: [
                    for (int i = 0; i < Global.genderList.length; i++)
                      Row(
                        children: [
                          Radio(
                            value: Global.genderList[i],
                            groupValue: c.selctedGender,
                            activeColor: AppColor.primaryColor,
                            onChanged: (value) {
                              c.selctedGender = value ?? '';
                              c.update();
                            },
                          ),
                          cText(
                            text: Global.genderList[i],
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
