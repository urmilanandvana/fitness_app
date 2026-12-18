import 'dart:developer';

import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/show_dialogs.dart';
import 'package:fitness_app/database/fitness_db.dart';
import 'package:fitness_app/database/hive_service.dart';
import 'package:fitness_app/model/user_model.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LightSignUpController extends GetxController {
  int selectedIndex = 0;
  int currentPage = 0;
  String gender = "Man";

  String? selectedActivityLevel;
  String? selectedWorkoutGoal;
  String? selectedPushUpsDo;
  List selectedMotivation = [];
  String? focusArea;
  int selectedAge = 18;
  int selectedWorkoutPlan = 4;
  int selectedHeight = 100;
  int selectedweight = 30;
  int? selectedPushUpsMin = 1;
  int? selectedPushUpsMax = 10;
  String? title;
  PageController pageController = PageController();
  FixedExtentScrollController ageFixedScrollController =
      FixedExtentScrollController();
  FixedExtentScrollController heightFixedScrollController =
      FixedExtentScrollController();
  FixedExtentScrollController workoutPlanFixedScrollController =
      FixedExtentScrollController();
  FixedExtentScrollController weightFixedScrollController =
      FixedExtentScrollController();

  @override
  void onInit() {
    try {
      currentPage = Get.arguments?['page_index'];
      title = Get.arguments?['title'];

      if (title != null) {
        log("------currentPage--->${currentPage}");
        if (currentPage == 0) {
          gender = Get.arguments?['value'];
          selectedIndex = gender == 'Man' ? 0 : 1;
        } else if (currentPage == 1) {
          focusArea = Get.arguments?['value'];
        } else if (currentPage == 2) {
          selectedAge = Get.arguments?['value'];
          ageFixedScrollController = FixedExtentScrollController(
            initialItem:
                ((Get.arguments?['value'] ?? 0) -
                        Global.lightSignUpList[2]['start'])
                    as int,
          );

          update();
        } else if (currentPage == 3) {
          selectedHeight = Get.arguments?['value'];
          heightFixedScrollController = FixedExtentScrollController(
            initialItem:
                (Get.arguments?['value'] - Global.lightSignUpList[3]['start'])
                    as int,
          );
          update();
        } else if (currentPage == 4) {
          selectedweight = Get.arguments?['value'];
          weightFixedScrollController = FixedExtentScrollController(
            initialItem:
                (Get.arguments?['value'] - Global.lightSignUpList[4]['start'])
                    as int,
          );
          update();
        } else if (currentPage == 5) {
          selectedActivityLevel = Get.arguments?['value'];
        } else if (currentPage == 6) {
          selectedWorkoutGoal = Get.arguments?['value'];
        } else if (currentPage == 7) {
          selectedMotivation = Get.arguments?['value'];
        } else if (currentPage == 8) {
          selectedPushUpsDo = Get.arguments?['value'];
        } else if (currentPage == 9) {
          selectedWorkoutPlan = Get.arguments?['value'];
          workoutPlanFixedScrollController = FixedExtentScrollController(
            initialItem:
                (Get.arguments?['value'] - Global.lightSignUpList[9]['start'])
                    as int,
          );
          update();
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          pageController.jumpToPage(currentPage);
        });

        update();
      } else {
        ageFixedScrollController = FixedExtentScrollController(
          initialItem:
              (selectedAge - Global.lightSignUpList[2]['start']) as int,
        );
        heightFixedScrollController = FixedExtentScrollController(
          initialItem:
              (selectedHeight - Global.lightSignUpList[3]['start']) as int,
        );
        weightFixedScrollController = FixedExtentScrollController(
          initialItem:
              (selectedweight - Global.lightSignUpList[4]['start']) as int,
        );
        workoutPlanFixedScrollController = FixedExtentScrollController(
          initialItem:
              (selectedWorkoutPlan - Global.lightSignUpList[9]['start']) as int,
        );
      }
    } catch (e) {
      log("------e--->${e}");
    }
    super.onInit();
  }

  insertUserData({required BuildContext context}) async {
    try {
      processingDialog(context: context, msg: "Please wait...");
      Future.delayed(Duration(milliseconds: 500), () async {
        final user = UserModel(
          country: "India",
          gender: gender,
          age: selectedAge,
          height: selectedHeight,
          weight: selectedweight,
          activityLevel: selectedActivityLevel,
          workoutGoal: selectedWorkoutGoal,
          pushUpsType: selectedPushUpsDo,
          motivation: selectedMotivation.join(','),
          weeklyWorkoutPlan: selectedWorkoutPlan,
          createdAt: DateTime.now().toIso8601String(),
          updatedAt: DateTime.now().toIso8601String(),
          pushUpsMax: selectedPushUpsMax,
          pushUpsMin: selectedPushUpsMin,
          focusArea: focusArea,
        );
        int result = await FitnessDb().insert(
          FitnessDb.usersTable,
          user.toMap(),
        );
        Get.back();
        if (result > 0) {
          await HiveService().setValue(HiveService.userId, result);
          await HiveService().setValue(HiveService.userData, user.toMap());
          Get.offAllNamed(AppRoutes.kProgressView);
        }
      });
    } catch (e) {
      log("-----------e----->$e");
      Get.back();
    }
  }

  updateUser({required BuildContext context}) {
    try {
      processingDialog(context: context, msg: "Please wait...");
      Future.delayed(Duration(milliseconds: 500), () async {
        String query = '';
        if (currentPage == 0) {
          query = "gender = '$gender'";
        } else if (currentPage == 1) {
          query = "focus_area = '$focusArea'";
        } else if (currentPage == 2) {
          query = "age = $selectedAge"; // int → no quotes
        } else if (currentPage == 3) {
          query = "height = $selectedHeight";
        } else if (currentPage == 4) {
          query = "weight = $selectedweight";
        } else if (currentPage == 5) {
          query = "activity_level = '$selectedActivityLevel'";
        } else if (currentPage == 6) {
          query = "workout_goal = '$selectedWorkoutGoal'";
        } else if (currentPage == 7) {
          query = "motivation = '${selectedMotivation.join(',')}'";
        } else if (currentPage == 8) {
          query =
              "push_ups_type = '$selectedPushUpsDo', "
              "push_ups_min = $selectedPushUpsMin, "
              "push_ups_max = $selectedPushUpsMax";
        } else if (currentPage == 9) {
          query = "weekly_workout_plan = $selectedWorkoutPlan";
        }
        int result = await FitnessDb().update(
          sql:
              'UPDATE ${FitnessDb.usersTable} SET $query WHERE id = ${HiveService().getValue(HiveService.userId)}',
        );
        Global.printDebug(
          "-----------sql----->${'UPDATE ${FitnessDb.usersTable} SET $query WHERE id = ${HiveService().getValue(HiveService.userId)}'}",
        );
        Global.printDebug("-----------result----->$result");
        Get.back();
        if (result > 0) {
          Get.back(result: 'true');
        } else {}
      });
    } catch (e) {
      Get.back();
      Global.printDebug("-----------e----->$e");
    }
  }
}

class LightSignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LightSignUpController());
  }
}
