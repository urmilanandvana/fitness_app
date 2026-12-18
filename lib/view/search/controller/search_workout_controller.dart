import 'package:fitness_app/database/hive_service.dart';
import 'package:fitness_app/model/workout_model.dart';
import 'package:fitness_app/service/api_endpoint.dart';
import 'package:fitness_app/service/api_service.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class SearchWorkoutController extends GetxController {
  final ApiService apiService = ApiService();
  TextEditingController searchTXTController = TextEditingController();
  String selectedType = 'All';
  WorkoutModel? workoutModel;
  bool isLoadingWorkoutPlan = false;
  bool isErrorWorkoutPlan = false;

  getWorkOut() async {
    try {
      isErrorWorkoutPlan = false;
      isLoadingWorkoutPlan = true;
      update();
      final response = await apiService.get(
        '${ApiEndpoint.programsLevel}${selectedType == "All" ? '' : selectedType.toLowerCase()}&search=',
        parser: (data) => WorkoutModel.fromJson(data),
      );
      if (response.success && response.data != null) {
        workoutModel = response.data;
        update();
      }
      isLoadingWorkoutPlan = false;
      update();
    } catch (e) {
      isLoadingWorkoutPlan = false;
      isErrorWorkoutPlan = true;
      update();
    }
  }

  @override
  void onInit() {
    getWorkOut();
    super.onInit();
  }
}

class SearchWorkoutBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchWorkoutController());
  }
}
