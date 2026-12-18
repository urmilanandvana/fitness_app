import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/text.dart';
import 'package:fitness_app/view/home/view/home_view.dart';
import 'package:fitness_app/view/main/controller/bottom_nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomNavView extends StatelessWidget {
  const BottomNavView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavController>(
      builder: (c) {
        return Scaffold(
          backgroundColor: AppColor.whiteColor,
          appBar: AppBar(
            backgroundColor: AppColor.whiteColor,
            surfaceTintColor: AppColor.whiteColor,
            leading: Padding(
              padding: EdgeInsets.only(left: 16.h),
              child: Center(
                child: Icon(
                  Icons.run_circle_outlined,
                  size: 25.h,
                  color: AppColor.primaryColor,
                ),
              ),
            ),

            leadingWidth: 0,
            centerTitle: true,
            title: cText(
              text: c.screenList[c.selectedIndex]['app_title'],
              color: AppColor.textPrimaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
            ),
          ),
          body: c.screenList[c.selectedIndex]['screen'],
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: AppColor.whiteColor,
            currentIndex: c.selectedIndex,
            type: BottomNavigationBarType.fixed,
            showUnselectedLabels: true,
            showSelectedLabels: true,
            selectedItemColor: AppColor.primaryColor,
            unselectedItemColor: AppColor.lableColor,
            unselectedLabelStyle: TextStyle(color: AppColor.greyColor),
            selectedLabelStyle: TextStyle(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.w600,
            ),
            onTap: (value) {
              c.selectedIndex = value;
              c.update();
            },
            items: List.generate(Global.bootomNavBar.length, (index) {
              var data = Global.bootomNavBar[index];
              return BottomNavigationBarItem(
                icon: Icon(
                  data['icon'],
                  color:
                      c.selectedIndex == index
                          ? AppColor.primaryColor
                          : AppColor.lableColor,
                ),
                label: data['name'],
              );
            }),
          ),
        );
      },
    );
  }
}
