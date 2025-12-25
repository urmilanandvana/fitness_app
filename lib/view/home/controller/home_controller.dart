import 'dart:developer';

import 'package:fitness_app/database/hive_service.dart';
import 'package:fitness_app/model/focus_area_model.dart';
import 'package:fitness_app/model/program_routines_model.dart';
import 'package:fitness_app/model/routine_details_model.dart';
import 'package:fitness_app/model/workout_model.dart';
import 'package:fitness_app/service/api_endpoint.dart';
import 'package:fitness_app/service/api_service.dart';

import 'package:get/get.dart';

class HomeController extends GetxController {
  final ApiService apiService = ApiService();
  WorkoutModel? workoutModel;
  bool isLoadingWorkoutPlan = false;
  bool isErrorWorkoutPlan = false;
  FocusAreasModel? focusAreasModel;
  bool isLoadingFocusArea = false;
  bool isErrorFocusArea = false;
  WorkoutModel? focusAreaPrograms;
  bool isLoadingFocusAreaPrograms = false;
  bool isErrorFocusAreaPrograms = false;
  ProgramRoutinesModel? programRoutinesModel;
  bool isLoadingProgramRoutines = false;
  bool isErrorProgramRoutines = false;
  int selectedIndex = 0;
  bool showDone = false;

  int buttonIndex = 0;

  RoutineDetailsModel? routineDetailsModel;
  bool isLoadingRoutineDetails = false;
  bool isErrorRoutineDetails = false;

  getWorkOut() async {
    try {
      isErrorWorkoutPlan = false;
      isLoadingWorkoutPlan = true;
      update();

      final response = await apiService.get(
        '${ApiEndpoint.programsLevel}${HiveService().getValue(HiveService.userData)['push_ups_type']}',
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

  getFocusArea() async {
    try {
      isErrorFocusArea = false;
      isLoadingFocusArea = true;
      update();

      final response = await apiService.get(
        ApiEndpoint.focusAreas,
        parser: (data) => FocusAreasModel.fromJson(data),
      );

      if (response.success && response.data != null) {
        focusAreasModel = response.data;
        update();
      }

      isLoadingFocusArea = false;
      update();
    } catch (e) {
      isErrorFocusArea = true;
      isLoadingFocusArea = false;
      update();
    }
  }

  getFocusAreaPrograms({required String bodyFousArea}) async {
    try {
      isErrorFocusAreaPrograms = false;
      isLoadingFocusAreaPrograms = true;
      update();

      final response = await apiService.get(
        ApiEndpoint.focusAreasProgram + bodyFousArea,
        parser: (data) => WorkoutModel.fromJson(data),
      );

      if (response.success && response.data != null) {
        focusAreaPrograms = response.data;
        update();
      }

      isLoadingFocusAreaPrograms = false;
      update();
    } catch (e) {
      isErrorFocusAreaPrograms = true;
      isLoadingFocusAreaPrograms = false;
      update();
    }
  }

  getProgramRoutines({required String id}) async {
    try {
      isErrorProgramRoutines = false;
      isLoadingProgramRoutines = true;
      update();

      final response = await apiService.get(
        ApiEndpoint.programRoutines + id,
        parser: (data) => ProgramRoutinesModel.fromJson(data),
      );

      if (response.success && response.data != null) {
        programRoutinesModel = response.data;
        update();
      }

      isLoadingProgramRoutines = false;
      update();
    } catch (e) {
      isErrorProgramRoutines = true;
      isLoadingProgramRoutines = false;
      update();
    }
  }

  getRoutineDetails({required String id}) async {
    try {
      isErrorRoutineDetails = false;
      isLoadingRoutineDetails = true;
      update();

      final response = await apiService.get(
        ApiEndpoint.routineDetails + id,
        parser: (data) => RoutineDetailsModel.fromJson(data),
      );

      if (response.success && response.data != null) {
        routineDetailsModel = response.data;
        update();
      }

      isLoadingRoutineDetails = false;
      update();
    } catch (e) {
      isErrorRoutineDetails = true;
      isLoadingRoutineDetails = false;
      update();
    }
  }

  @override
  void onInit() {
    getWorkOut();
    getFocusArea();
    super.onInit();
  }
}

class HomeBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
  }
}
