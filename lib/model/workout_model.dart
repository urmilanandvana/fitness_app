import 'dart:convert';

WorkoutModel workoutModelFromJson(String str) =>
    WorkoutModel.fromJson(json.decode(str));

String workoutModelToJson(WorkoutModel data) => json.encode(data.toJson());

class WorkoutModel {
  List<Program>? programs;

  WorkoutModel({this.programs});

  factory WorkoutModel.fromJson(Map<String, dynamic> json) => WorkoutModel(
    programs:
        json["programs"] == null
            ? []
            : List<Program>.from(
              json["programs"].map((x) => Program.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "programs": List<dynamic>.from((programs ?? []).map((x) => x.toJson())),
  };
}

class Program {
  var programId;
  var title;
  var image;
  var time;
  var level;
  var levelId;

  Program({
    this.programId,
    this.title,
    this.image,
    this.time,
    this.level,
    this.levelId,
  });

  factory Program.fromJson(Map<String, dynamic> json) => Program(
    programId: json["program_id"],
    title: json["title"],
    image: json["image"],
    time: json["time"],
    level: json["level"],
    levelId: json["level_id"],
  );

  Map<String, dynamic> toJson() => {
    "program_id": programId,
    "title": title,
    "image": image,
    "time": time,
    "level": level,
    "level_id": levelId,
  };
}
