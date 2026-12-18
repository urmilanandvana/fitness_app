import 'package:fitness_app/view/discover/controller/discover_controller.dart';
import 'package:fitness_app/view/discover/view/discover_view.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:fitness_app/view/home/view/home_view.dart';
import 'package:fitness_app/view/report/view/report_view.dart';
import 'package:fitness_app/view/setting/controller/setting_controller.dart';
import 'package:fitness_app/view/setting/view/setting_view.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController {
  int selectedIndex = 0;

  List screenList = [
    {'screen': HomeView(), 'app_title': 'ZenFit'},
    {'screen': DiscoverView(), 'app_title': 'Discover'},
    {'screen': ReportView(), 'app_title': 'Report'},
    {'screen': Container(), 'app_title': 'History'},
    {'screen': SettingView(), 'app_title': 'Settings'},
  ];
}

class BottomNavBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.put(DiscoverController(), permanent: true);
    // Get.lazyPut<DiscoverController>(() => DiscoverController(), fenix: true);
    Get.lazyPut<SettingController>(() => SettingController(), fenix: true);
  }
}
