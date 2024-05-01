import 'dart:convert';

OfflineProjectDataResponseModel offlineProjectDataResponseModelFromJson(
        String str) =>
    OfflineProjectDataResponseModel.fromJson(json.decode(str));

String offlineProjectDataResponseModelToJson(
        OfflineProjectDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineProjectDataResponseModel {
  String? status;
  String? message;
  List<OfflineProjectData>? projectData;

  OfflineProjectDataResponseModel({
    this.status,
    this.message,
    this.projectData,
  });

  factory OfflineProjectDataResponseModel.fromJson(Map<String, dynamic> json) =>
      OfflineProjectDataResponseModel(
        status: json["status"],
        message: json["message"],
        projectData: json["project_data"] == null
            ? []
            : List<OfflineProjectData>.from(json["project_data"]!
                .map((x) => OfflineProjectData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "project_data": projectData == null
            ? []
            : List<dynamic>.from(projectData!.map((x) => x.toJson())),
      };
}

class OfflineProjectData {
  int? id;
  String? name;
  String? image;
  List<OfflineDetailsLineData>? detailsLine;

  OfflineProjectData({
    this.id,
    this.name,
    this.image,
    this.detailsLine,
  });

  factory OfflineProjectData.fromJson(Map<String, dynamic> json) =>
      OfflineProjectData(
        id: json["id"],
        name: json["name"],
        image: json["image"],
        detailsLine: json["details_line"] == null
            ? []
            : List<OfflineDetailsLineData>.from(json["details_line"]!
                .map((x) => OfflineDetailsLineData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "details_line": detailsLine == null
            ? []
            : List<dynamic>.from(detailsLine!.map((x) => x.toJson())),
      };
}

class OfflineDetailsLineData {
  int? id;
  String? name;
  String? image;

  OfflineDetailsLineData({
    this.id,
    this.name,
    this.image,
  });

  factory OfflineDetailsLineData.fromJson(Map<String, dynamic> json) =>
      OfflineDetailsLineData(
        id: json["id"],
        name: json["name"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
      };
}
