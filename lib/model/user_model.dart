import 'dart:convert';
import 'dart:typed_data';

class UserModel {
  int? id;
  String? name;
  String? email;
  String? country;
  String? gender;
  String? focusArea;
  int? age;
  int? height;
  int? weight;
  String? activityLevel;
  String? workoutGoal;
  String? motivation; // stored as comma separated
  String? pushUpsType;
  int? pushUpsMin;
  int? pushUpsMax;
  int? weeklyWorkoutPlan;
  String? profileImage; // BLOB
  String? createdAt;
  String? updatedAt;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.country,
    this.gender,
    this.focusArea,
    this.age,
    this.height,
    this.weight,
    this.activityLevel,
    this.workoutGoal,
    this.motivation,
    this.pushUpsType,
    this.pushUpsMin,
    this.pushUpsMax,
    this.weeklyWorkoutPlan,
    this.profileImage,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,

      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (country != null) 'country': country,
      if (gender != null) 'gender': gender,
      if (focusArea != null) 'focus_area': focusArea,
      if (age != null) 'age': age,
      if (height != null) 'height': height,
      if (weight != null) 'weight': weight,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (workoutGoal != null) 'workout_goal': workoutGoal,
      if (motivation != null) 'motivation': motivation,
      if (pushUpsType != null) 'push_ups_type': pushUpsType,
      if (pushUpsMin != null) 'push_ups_min': pushUpsMin,

      'push_ups_max': pushUpsMax,
      if (weeklyWorkoutPlan != null) 'weekly_workout_plan': weeklyWorkoutPlan,
      if (profileImage != null) 'profile_image': profileImage,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      country: map['country'],
      gender: map['gender'] ?? '',
      focusArea: map['focus_area'] ?? '',
      age: map['age'],
      height: map['height'],
      weight: map['weight'],
      activityLevel: map['activity_level'],
      workoutGoal: map['workout_goal'],
      motivation: map['motivation'],
      pushUpsType: map['push_ups_type'],
      pushUpsMin: map['push_ups_min'],
      pushUpsMax: map['push_ups_max'],
      weeklyWorkoutPlan: map['weekly_workout_plan'],
      profileImage: map['profile_image'],
      createdAt: map['created_at'],
      updatedAt: map['updated_at'],
    );
  }
}
