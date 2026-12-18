import 'dart:developer';
import 'dart:io';

import 'package:fitness_app/core/utills/app_color.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:fitness_app/view/setting/controller/setting_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class Global {
  static const errorMsg = "Somthing Went Wrong";
  static const emtyMsg = "No data found";

  static const List buttonText = ["Animation", "Video"];
  static DateTime dateNow = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );

  static DateTime dateTime = DateTime.now();

  static List soundSettingList = [
    {'icon': Icons.volume_off_sharp, 'title': "Mute Sound", 'switch': false},
    {'icon': Icons.mic_none, 'title': "Enable Voice Guide", 'switch': true},
    {
      'icon': Icons.music_note_rounded,
      'title': "Enable Sound Effect",
      'switch': true,
    },
  ];
  static const List workoutList = [
    {'title': 'Push-up', 'image': '', 'sub_title': 'X10'},
    {'title': 'Plank', 'image': '', 'sub_title': '00 40'},
    {'title': 'Leg Raises 1', 'image': '', 'sub_title': 'X15'},
    {'title': 'Leg Raises 2', 'image': '', 'sub_title': 'X15'},
    {'title': 'Leg Raises 3', 'image': '', 'sub_title': 'X15'},
    {'title': 'Side Plank 1', 'image': '', 'sub_title': '00 30'},
    {'title': 'Side Plank 2', 'image': '', 'sub_title': '00 30'},
    {'title': 'Spine Lumbar Twist str..', 'image': '', 'sub_title': '00 30'},
    {'title': 'Barbell Ab Rollout 1', 'image': '', 'sub_title': 'X12'},
    {'title': 'Barbell Ab Rollout 2', 'image': '', 'sub_title': 'X12'},
  ];
  static const List bootomNavBar = [
    {'icon': Icons.home, 'name': 'Home'},
    {'icon': Icons.discord, 'name': 'Discover'},
    {'icon': Icons.report, 'name': 'Report'},
    {'icon': Icons.history, 'name': 'History'},
    {'icon': Icons.settings, 'name': 'Settings'},
  ];

  static List<Map> lightSignUpList = [
    {
      'title': 'Select Your Gender',
      'sub_title': 'Help us understand you better.',
      'data': [
        {'image': 'assets/images/boy.png', 'name': 'Man'},
        {'image': 'assets/images/girl.jpg', 'name': 'Woman'},
      ],
    },
    {
      'title': 'Choose Your Focus Area',
      'sub_title':
          "Tell us which part of your body you'd like to focus on during your workouts.",
      'area': [
        'Full Body',
        'Shoulders',
        "Chest",
        'Arms',
        'Back',
        "Stomach",
        'Legs',
      ],
    },
    {
      'title': 'Enter Your Age',
      'sub_title': "Your age helps us design suitable workouts.",
      'start': 18,
      'end': 100,

      'end_point': 'years',
    },
    {
      'title': 'Enter Your Height',
      'sub_title': "Please provide your height in centimeters.",
      'start': 100,
      'end': 300,
      'end_point': 'cm',
    },
    {
      'title': 'Enter Your Weight',
      'sub_title': "Please provide your weight in kilograms.",
      'start': 30,
      'end': 120,
      'end_point': 'kg',
    },
    {
      'title': 'Select Your Activity Level',
      'multi_choice': true,
      'sub_title':
          "Tell us about your daily activity level to talor your workouts accordingly.",
      'data': [
        {
          'title': 'Sedentary',
          'sub_title': 'Little to no exercise',
          'selected': false,
        },

        {
          'title': 'Lightly Active',
          'sub_title': 'Exercise or sports 1-3 days a week',
          'selected': false,
        },
        {
          'title': 'Moderately Active',
          'sub_title': 'Exercise or sports 3-5 days a week',
          'selected': false,
        },
        {
          'title': 'Very Active',
          'sub_title': 'Exercise or sports 6-7 days a week',
          'selected': false,
        },
        {
          'title': 'Athlete',
          'sub_title': 'Physical job or training twice a day',
          'selected': false,
        },
      ],
    },
    {
      'title': 'Select Your Workout Goal',
      'multi_choice': true,
      'sub_title':
          "What's your primary fitness goal? We'll create a plan to help you achieve it.",
      'data': [
        {'title': 'Lose Weight', 'selected': false},
        {'title': 'Build Muscle', 'selected': false},
        {'title': 'Stay Fit', 'selected': false},
        {'title': 'Other (Specify)', 'selected': false},
      ],
    },
    {
      'title': 'Choose Your Motivation',
      'multi_choice': true,
      'sub_title':
          "Select your main source of motivation to keep you enthusiastic about your fitness journey.",
      'data': [
        {'title': 'Health & Wellness', 'selected': false},
        {'title': 'Weight Loss', 'selected': false},
        {'title': 'Strength & Endurance', 'selected': false},
        {'title': 'Confidence Boost', 'selected': false},
        {'title': 'Social Support', 'selected': false},
        {'title': 'Other (Specify)', 'selected': false},
      ],
    },
    {
      'title': 'How Many Push-Ups Can You Do?',
      'multi_choice': true,
      'sub_title':
          "Help us measure your fitness level by telling us how many push-ups you can do at one time.",
      'data': [
        {
          'title': 'Beginner',
          'sub_title': '1-10 push-ups',
          'selected': false,
          'min': 1,
          'max': 10,
        },
        {
          'title': 'Intermediate',
          'sub_title': '11-20 push-ups',
          'selected': false,
          'min': 11,
          'max': 20,
        },
        {
          'title': 'Advanced',
          'sub_title': '20-40 push-ups',
          'selected': false,
          'min': 20,
          'max': 40,
        },
        {
          'title': 'Athlete',
          'sub_title': '40+ push-ups',
          'selected': false,
          'min': 40,
          'max': null,
        },
      ],
    },
    {
      'title': 'Select Your Weekly Workout Plan',
      'sub_title':
          "How often do you plan to work out each week? We'll create a schedule for you.",
      'start': 1,
      'end': 100,
      'end_point': 'days',
    },
  ];

  static const List<Map> onboardingList = [
    {
      'image': '',
      'title': 'Your Fitness Journey\nStarts Here',
      'sub_title':
          'Get ready to embark on a transformative fitness journey with ZenFit. Discover a wide range of workouts, tailored to your goals.',
    },
    {
      'image': '',
      'title': 'Tailored Exercise Plan for\nYour Needs',
      'sub_title':
          "ZenFit personalizes workouts just for you Whether you're beginner or a fitness enthusiast, our app adapts to your needs.",
    },
    {
      'image': '',
      'title': 'Stay Informed About Your\nFitness Progress',
      'sub_title':
          "Stay motivated and track your progress effortlessly Start your fitness journey today and achieve the results you've always wanted",
    },
  ];

  static double stringToDouble(String? val) {
    String temp = (val ?? '').isEmpty ? '0' : (val ?? '0');
    return double.parse(temp);
  }

  static String doubleTostring(double? val) {
    return val == null || val.isInfinite || val.isNaN
        ? '0'
        : val.toStringAsFixed(2);
  }

  static const List workoutType = [
    'All',
    'Beginner',
    'Intermediate',
    'Advance',
  ];

  static const List settingTabsList = [
    {
      "icon": Icons.fitness_center_outlined,
      "name": 'Workout Preferences',
      'routes': AppRoutes.kWorkoutPreferencesView,
    },
    {
      "icon": Icons.person_2_outlined,
      "name": 'Personal Info',
      'routes': AppRoutes.kPersonalInfoView,
    },
    {"icon": Icons.security_outlined, "name": 'Account & Security'},
    {"icon": Icons.star_border_outlined, "name": 'Billing & Subscriptions'},
    {"icon": Icons.payment, "name": 'Payment Methods'},
    {"icon": Icons.compare_arrows_outlined, "name": 'Linked Accounts'},
    {"icon": Icons.remove_red_eye_outlined, "name": 'App Appearance'},
    {"icon": Icons.data_thresholding_outlined, "name": 'Data & Analytics'},
    {"icon": Icons.assignment_outlined, "name": 'Help & Support'},
    {
      "icon": Icons.logout_rounded,
      "name": 'Logout',
      'color': AppColor.redColor,
    },
  ];

  static const List subscriptionList = [
    {
      "id": 0,
      "heading": "ZenFit Basic",
      "title": "Free",
      "point": [
        {
          "pro": true,
          "name": "Access to a selection of basic workout programs.",
        },
        {"pro": true, "name": "Track workout progress and history."},
        {"pro": true, "name": "Basic fitness tips and articles."},
        {"pro": true, "name": "Limited ad-supported experience."},
      ],
    },
    {
      "id": 1,
      "heading": "ZenFit Premium",
      "title": "\$9.99",
      "sub_title": " / month",
      "label": "Most Popular",
      "free_show_button": true,
      "point": [
        {
          "pro": true,
          "name":
              "Unlock the entire library of workouts, including premium programs.",
        },
        {
          "pro": true,
          "name": "Personalized workout plans based on fitness goals.",
        },
        {"pro": true, "name": "Ad-free experience."},
        {"pro": true, "name": "Advanced workout statistics and tracking."},
        {"pro": true, "name": "Exclusive access to new features and content."},
      ],
    },
    {
      "id": 2,
      "heading": "ZenFit Premium",
      "title": "\$19.99",
      "sub_title": " / month",
      "point": [
        {"pro": true, "name": "All benefits of ZenFit Premium."},
        {"pro": true, "name": "Up to 5 family members"},
        {
          "pro": true,
          "name":
              "Each family member can have their individual workout profiles.",
        },
      ],
    },
  ];

  static Future<File?> imagePicker() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      return File(image.path);
    } else {
      return null;
    }
  }

  static const List genderList = ["Male", "Woman"];

  static const List appAppearanceList = [
    {"title": "Theme", "value": "Light"},
  ];
  static printDebug(String msg) {
    // if (kDebugMode) {

    debugPrint(msg);
    log(msg);
    // }
  }
}
