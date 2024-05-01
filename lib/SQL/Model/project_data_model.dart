// To parse this JSON data, do
//
//     final projectDataModel = projectDataModelFromJson(jsonString);

import 'dart:convert';

List<ProjectDataModel> projectDataModelFromJson(String str) =>
    List<ProjectDataModel>.from(json.decode(str).map((x) => ProjectDataModel.fromJson(x)));

String projectDataModelToJson(List<ProjectDataModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProjectDataModel {
  int? id;
  String? projectName;
  String? projectImage;

  ProjectDataModel({
    this.id,
    this.projectName,
    this.projectImage,
  });

  factory ProjectDataModel.fromJson(Map<String, dynamic> json) => ProjectDataModel(
        id: json["id"],
        projectName: json["projectName"],
        projectImage: json["projectImage"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "projectName": projectName,
        "projectImage": projectImage,
      };
}
