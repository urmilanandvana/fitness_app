import 'dart:io';
import 'package:fitness_app/core/utills/global.dart';
import 'package:fitness_app/core/widget/show_dialogs.dart';
import 'package:fitness_app/database/fitness_db.dart';
import 'package:fitness_app/database/hive_service.dart';
import 'package:fitness_app/model/user_model.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  File? imageFile;
  TextEditingController nameTXTController = TextEditingController();
  TextEditingController emailTXTController = TextEditingController();
  TextEditingController countryTXTController = TextEditingController();

  String selctedGender = 'Female';

  UserModel? userData;

  getUserData() async {
    try {
      final data = await FitnessDb().getAll(
        table: FitnessDb.usersTable,

        where: 'id = ?',
        whereArgs: [HiveService().getValue(HiveService.userId)],
      );
      userData = UserModel.fromMap(data[0]);
      nameTXTController.text = userData?.name ?? '';
      emailTXTController.text = userData?.email ?? '';
      countryTXTController.text = userData?.country ?? '';

      selctedGender = userData?.gender ?? 'Male';
      Global.printDebug("-----------userData----->${userData?.toMap()}");

      update();
    } catch (e) {
      Global.printDebug("----------- get user e----->${e}");
    }
  }

  updateUser({required BuildContext context}) {
    try {
      processingDialog(context: context, msg: "Please wait...");
      Future.delayed(Duration(milliseconds: 500), () async {
        final user = UserModel(
          id: HiveService().getValue(HiveService.userId),
          country: countryTXTController.text,
          gender: selctedGender,
          name: nameTXTController.text,
          email: emailTXTController.text,
          profileImage: imageFile?.path ?? userData?.profileImage,
        );
        int result = await FitnessDb().update(
          table: FitnessDb.usersTable,
          values: user.toMap(),
          where: 'id = ?',
          whereArgs: [HiveService().getValue(HiveService.userId)],
        );
        Get.back();
        Get.back();
        if (result > 0) {
          Global.printDebug("-----------result----->$result");
          await HiveService().setValue(HiveService.userId, result);
          await HiveService().setValue(HiveService.userData, user.toMap());
          getUserData();
        }
      });
    } catch (e) {
      Global.printDebug("-----------e----->$e");
      Get.back();
    }
  }

  @override
  void onInit() {
    getUserData();
    super.onInit();
  }
}

class SettingBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SettingController());
  }
}
