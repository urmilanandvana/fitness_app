import 'dart:convert';

RoutineDetailsModel routineDetailsModelFromJson(String str) =>
    RoutineDetailsModel.fromJson(json.decode(str));

String routineDetailsModelToJson(RoutineDetailsModel data) =>
    json.encode(data.toJson());

class RoutineDetailsModel {
  var title;
  var image;
  var description;
  var time;
  var kcal;
  List<Workout>? workouts;

  RoutineDetailsModel({
    this.title,
    this.image,
    this.description,
    this.time,
    this.kcal,
    this.workouts,
  });

  factory RoutineDetailsModel.fromJson(Map<String, dynamic> json) =>
      RoutineDetailsModel(
        title: json["title"],
        image: json["image"],
        description: json["description"],
        time: json["time"],
        kcal: json["kcal"],
        workouts:
            json["workouts"] == null
                ? null
                : List<Workout>.from(
                  json["workouts"].map((x) => Workout.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "title": title,
    "image": image,
    "description": description,
    "time": time,
    "kcal": kcal,
    "workouts": List<dynamic>.from((workouts ?? []).map((x) => x.toJson())),
  };
}

class Workout {
  var name;
  var thumb;
  var animationUrl;
  var videoUrl;
  var exerciseOrder;
  var sets;
  var repsTime;

  Workout({
    this.name,
    this.thumb,
    this.animationUrl,
    this.videoUrl,
    this.exerciseOrder,
    this.sets,
    this.repsTime,
  });

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
    name: json["name"],
    thumb: json["thumb"],
    animationUrl: json["animation_url"],
    videoUrl: json["video_url"],
    exerciseOrder: json["exercise_order"],
    sets: json["sets"],
    repsTime: json["reps_time"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "thumb": thumb,
    "animation_url": animationUrl,
    "video_url": videoUrl,
    "exercise_order": exerciseOrder,
    "sets": sets,
    "reps_time": repsTime,
  };
}
