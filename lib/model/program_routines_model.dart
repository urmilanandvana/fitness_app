import 'dart:convert';

ProgramRoutinesModel programRoutinesModelFromJson(String str) =>
    ProgramRoutinesModel.fromJson(json.decode(str));

String programRoutinesModelToJson(ProgramRoutinesModel data) =>
    json.encode(data.toJson());

class ProgramRoutinesModel {
  var programId;
  var title;
  var focusArea;
  var programDescription;
  var totalEstimatedTime;
  var levelName;
  var levelTitle;
  var frequency;
  var intensity;
  var goal;
  List<Routine>? routines;

  ProgramRoutinesModel({
    this.programId,
    this.title,
    this.focusArea,
    this.programDescription,
    this.totalEstimatedTime,
    this.levelName,
    this.levelTitle,
    this.frequency,
    this.intensity,
    this.goal,
    this.routines,
  });

  factory ProgramRoutinesModel.fromJson(Map<String, dynamic> json) =>
      ProgramRoutinesModel(
        programId: json["program_id"],
        title: json["title"],
        focusArea: json["focus_area"],
        programDescription: json["program_description"],
        totalEstimatedTime: json["total_estimated_time"],
        levelName: json["level_name"],
        levelTitle: json["level_title"],
        frequency: json["frequency"],
        intensity: json["intensity"],
        goal: json["goal"],
        routines:
            json["routines"] == null
                ? null
                : List<Routine>.from(
                  json["routines"].map((x) => Routine.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "program_id": programId,
    "title": title,
    "focus_area": focusArea,
    "program_description": programDescription,
    "total_estimated_time": totalEstimatedTime,
    "level_name": levelName,
    "level_title": levelTitle,
    "frequency": frequency,
    "intensity": intensity,
    "goal": goal,
    "routines": List<dynamic>.from((routines ?? []).map((x) => x.toJson())),
  };
}

class Routine {
  var routineId;
  var routineName;
  var description;
  var durationMin;
  var kcalBurn;

  Routine({
    this.routineId,
    this.routineName,
    this.description,
    this.durationMin,
    this.kcalBurn,
  });

  factory Routine.fromJson(Map<String, dynamic> json) => Routine(
    routineId: json["routine_id"],
    routineName: json["routine_name"],
    description: json["description"],
    durationMin: json["duration_min"],
    kcalBurn: json["kcal_burn"],
  );

  Map<String, dynamic> toJson() => {
    "routine_id": routineId,
    "routine_name": routineName,
    "description": description,
    "duration_min": durationMin,
    "kcal_burn": kcalBurn,
  };
}
