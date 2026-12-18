import 'package:fitness_app/view/home/view/program_routines_view.dart';
import 'package:fitness_app/view/discover/view/workout_detail_view.dart';
import 'package:fitness_app/view/report/view/report_view.dart';
import 'package:fitness_app/view/search/controller/search_workout_controller.dart';
import 'package:fitness_app/view/search/view/search_workout_view.dart';
import 'package:fitness_app/view/home/controller/home_controller.dart';
import 'package:fitness_app/view/home/view/body_focus_area_view.dart';
import 'package:fitness_app/view/home/view/get_ready_view.dart';
import 'package:fitness_app/view/home/view/home_details_view.dart';
import 'package:fitness_app/view/home/view/rest_view.dart';
import 'package:fitness_app/view/home/view/workout_completed_view.dart';
import 'package:fitness_app/view/main/controller/bottom_nav_controller.dart';
import 'package:fitness_app/view/main/view/bottom_nav_view.dart';
import 'package:fitness_app/view/home/view/home_view.dart';
import 'package:fitness_app/view/light_sign_up/controller/light_sign_up_controller.dart';
import 'package:fitness_app/view/light_sign_up/view/light_sign_up_view.dart';
import 'package:fitness_app/view/light_sign_up/view/progress_view.dart';
import 'package:fitness_app/view/light_sign_up/view/workout_plan_view.dart';
import 'package:fitness_app/view/onboarding/controller/onboarding_controller.dart';
import 'package:fitness_app/view/onboarding/view/onboarding_view.dart';
import 'package:fitness_app/view/setting/controller/setting_controller.dart';
import 'package:fitness_app/view/setting/view/personal_info_view.dart';
import 'package:fitness_app/view/setting/view/setting_view.dart';
import 'package:fitness_app/view/splash/view/splash_view.dart';
import 'package:fitness_app/view/subscription/controller/subscription_controller.dart';
import 'package:fitness_app/view/subscription/view/congratulations_view.dart';
import 'package:fitness_app/view/subscription/view/subscription_view.dart';
import 'package:fitness_app/view/setting/view/workout_preferences_view.dart';
import 'package:get/get_navigation/get_navigation.dart';

class AppRoutes {
  static const kSplashView = '/SplashView';
  static const kOnboardingView = '/OnboardingView';
  static const kLightSignUpView = '/LightSignUpView';
  static const kProgressView = '/ProgressView';
  static const kWorkoutPlanView = '/WorkoutPlanView';
  static const kHomeView = '/HomeView';
  static const kBottomNavView = '/BottomNavView';
  static const kHomeDetailsView = '/HomeDetailsView';
  static const kBodyFocusAreaView = '/BodyFocusAreaView';
  static const kGetReadyView = '/GetReadyView';
  static const kRestView = '/RestView';
  static const kWorkoutCompletedView = '/WorkoutCompletedView';
  static const kSearchWorkoutView = '/SearchWorkoutView';
  static const kReportView = '/ReportView';
  static const kSettingView = '/SettingView';
  static const kSubscriptionView = '/SubscriptionView';
  static const kCongratulationsView = '/CongratulationsView';
  static const kWorkoutPreferencesView = '/WorkoutPreferencesView';
  static const kPersonalInfoView = '/PersonalInfoView';
  static const kProgramRoutinesView = '/ProgramRoutinesView';
  static const kWorkoutDetailView = '/WorkoutDetailView';

  static List<GetPage> pages = [
    GetPage(name: kSplashView, page: () => SplashView()),
    GetPage(name: kReportView, page: () => ReportView()),
    GetPage(name: kProgramRoutinesView, page: () => ProgramRoutinesView()),
    GetPage(name: kProgressView, page: () => ProgressView()),
    GetPage(name: kWorkoutPlanView, page: () => WorkoutPlanView()),
    GetPage(name: kHomeDetailsView, page: () => HomeDetailsView()),
    GetPage(name: kWorkoutDetailView, page: () => WorkoutDetailView()),
    GetPage(name: kBodyFocusAreaView, page: () => BodyFocusAreaView()),
    GetPage(name: kRestView, page: () => RestView()),
    GetPage(
      name: kSearchWorkoutView,
      page: () => SearchWorkoutView(),
      binding: SearchWorkoutBindings(),
    ),
    GetPage(name: kWorkoutCompletedView, page: () => WorkoutCompletedView()),
    GetPage(
      name: kGetReadyView,
      page: () => GetReadyView(),
      binding: HomeBindings(),
    ),
    GetPage(
      name: kBottomNavView,
      page: () => BottomNavView(),
      binding: BottomNavBindings(),
    ),
    GetPage(name: kHomeView, page: () => HomeView(), binding: HomeBindings()),
    GetPage(
      name: kOnboardingView,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: kLightSignUpView,
      page: () => LightSignUpView(),
      binding: LightSignUpBinding(),
    ),
    GetPage(
      name: kSettingView,
      page: () => SettingView(),
      binding: SettingBindings(),
    ),
    GetPage(
      name: kSubscriptionView,
      page: () => SubscriptionView(),
      binding: SubscriptionBindings(),
    ),
    GetPage(name: kCongratulationsView, page: () => CongratulationsView()),
    GetPage(
      name: kWorkoutPreferencesView,
      page: () => WorkoutPreferencesView(),

      binding: SettingBindings(),
    ),
    GetPage(
      name: kPersonalInfoView,
      page: () => PersonalInfoView(),

      binding: SettingBindings(),
    ),
  ];
}
