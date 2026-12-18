import 'package:fitness_app/core/utills/permission.dart';
import 'package:fitness_app/model/workout_model.dart';
import 'package:fitness_app/service/api_endpoint.dart';
import 'package:fitness_app/service/api_service.dart';
import 'package:get/get.dart';

class DiscoverController extends GetxController {
  final ApiService apiService = ApiService();
  WorkoutModel workoutBeginnerModel = WorkoutModel();
  WorkoutModel workoutInterMediateModel = WorkoutModel();
  WorkoutModel workoutAdvancedModel = WorkoutModel();
  bool isLoadingWorkoutPlan = false;
  bool isErrorWorkoutPlan = false;

  List<String> workoutType = [];
  bool internet = true;

  getWorkOut() async {
    try {
      internet = true;
      update();

      if (!(await isInternet())) {
        internet = false;

        update();
        return;
      }
      isErrorWorkoutPlan = false;
      isLoadingWorkoutPlan = true;
      update();

      final response = await apiService.get(
        ApiEndpoint.programsLevel,
        parser: (data) => WorkoutModel.fromJson(data),
      );

      if (response.success && response.data != null) {
        List.generate((response.data?.programs ?? []).length, (index) {
          final data = (response.data?.programs ?? [])[index];
          if (workoutType.every((element) => element != data.level)) {
            workoutType.add(data.level ?? '');
          }
        });
        workoutAdvancedModel.programs = response.data?.programs
            ?.where((element) => element.level?.toLowerCase() == 'advanced')
            .toList();
        workoutBeginnerModel.programs = response.data?.programs
            ?.where((element) => element.level?.toLowerCase() == 'beginner')
            .toList();
        workoutInterMediateModel.programs = response.data?.programs
            ?.where((element) => element.level?.toLowerCase() == 'intermediate')
            .toList();
        update();
      } else {}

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
