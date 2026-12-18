// To parse this JSON data, do
//
//     final focusAreasModel = focusAreasModelFromJson(jsonString);

import 'dart:convert';

FocusAreasModel focusAreasModelFromJson(String str) =>
    FocusAreasModel.fromJson(json.decode(str));

String focusAreasModelToJson(FocusAreasModel data) =>
    json.encode(data.toJson());

class FocusAreasModel {
  List<FocusArea>? focusAreas;

  FocusAreasModel({this.focusAreas});

  factory FocusAreasModel.fromJson(Map<String, dynamic> json) =>
      FocusAreasModel(
        focusAreas:
            json["focus_areas"] == null
                ? null
                : List<FocusArea>.from(
                  json["focus_areas"].map((x) => FocusArea.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "focus_areas": List<dynamic>.from(
      (focusAreas ?? []).map((x) => x.toJson()),
    ),
  };
}

class FocusArea {
  String? title;
  String? image;

  FocusArea({this.title, this.image});

  factory FocusArea.fromJson(Map<String, dynamic> json) =>
      FocusArea(title: json["title"], image: json["image"]);

  Map<String, dynamic> toJson() => {"title": title, "image": image};
}
