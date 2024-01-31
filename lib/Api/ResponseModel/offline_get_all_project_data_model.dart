import 'dart:convert';

OfflineGetAllProjectData offlineGetAllProjectDataFromJson(String str) =>
    OfflineGetAllProjectData.fromJson(json.decode(str));

String offlineGetAllProjectDataToJson(OfflineGetAllProjectData data) => json.encode(data.toJson());

class OfflineGetAllProjectData {
  String? status;
  String? message;
  List<OfflineProjectData>? projectData;

  OfflineGetAllProjectData({
    this.status,
    this.message,
    this.projectData,
  });

  factory OfflineGetAllProjectData.fromJson(Map<String, dynamic> json) => OfflineGetAllProjectData(
        status: json["status"].toString(),
        message: json["message"].toString(),
        projectData: json["project_data"] == null
            ? []
            : List<OfflineProjectData>.from(json["project_data"]!.map((x) => OfflineProjectData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "project_data": projectData == null ? [] : List<dynamic>.from(projectData!.map((x) => x.toJson())),
      };
}

class OfflineProjectData {
  String? name;
  String? image;
  int? projectId;
  List<OfflineChecklistData>? checklistData;

  OfflineProjectData({
    this.name,
    this.image,
    this.projectId,
    this.checklistData,
  });

  factory OfflineProjectData.fromJson(Map<String, dynamic> json) => OfflineProjectData(
        name: json["name"].toString(),
        image: json["image"].toString(),
        projectId: json["project_id"],
        checklistData: json["checklist_data"] == null
            ? []
            : List<OfflineChecklistData>.from(
                json["checklist_data"]!.map((x) => OfflineChecklistData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "project_id": projectId,
        "checklist_data":
            checklistData == null ? [] : List<dynamic>.from(checklistData!.map((x) => x.toJson())),
      };
}

class OfflineChecklistData {
  String? name;
  String? image;
  int? checklistId;

  OfflineChecklistData({
    this.name,
    this.image,
    this.checklistId,
  });

  factory OfflineChecklistData.fromJson(Map<String, dynamic> json) => OfflineChecklistData(
        name: json["name"].toString(),
        image: json["image"].toString(),
        checklistId: json["checklist_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "checklist_id": checklistId,
      };
}
