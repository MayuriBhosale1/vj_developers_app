// To parse this JSON data, do
//
//     final offlineDataStorageModel = offlineDataStorageModelFromJson(jsonString);

import 'dart:convert';

OfflineDataStorageModel offlineDataStorageModelFromJson(String str) =>
    OfflineDataStorageModel.fromJson(json.decode(str));

String offlineDataStorageModelToJson(OfflineDataStorageModel data) =>
    json.encode(data.toJson());

class OfflineDataStorageModel {
  String? status;
  String? message;
  List<ProjectData>? projectData;

  OfflineDataStorageModel({
    this.status,
    this.message,
    this.projectData,
  });

  factory OfflineDataStorageModel.fromJson(Map<String, dynamic> json) =>
      OfflineDataStorageModel(
        status: json["status"],
        message: json["message"],
        projectData: json["project_data"] == null
            ? []
            : List<ProjectData>.from(
                json["project_data"]!.map((x) => ProjectData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "project_data": projectData == null
            ? []
            : List<dynamic>.from(projectData!.map((x) => x.toJson())),
      };
}

class ProjectData {
  String? name;
  String? image;
  int? projectId;
  ProjectD? projectDetails;
  ProjectD? projectData;

  ProjectData({
    this.name,
    this.image,
    this.projectId,
    this.projectDetails,
    this.projectData,
  });

  factory ProjectData.fromJson(Map<String, dynamic> json) => ProjectData(
        name: json["name"],
        image: json["image"],
        projectId: json["project_id"],
        projectDetails: json["project_details"] == null
            ? null
            : ProjectD.fromJson(json["project_details"]),
        projectData: json["project_data"] == null
            ? null
            : ProjectD.fromJson(json["project_data"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "project_id": projectId,
        "project_details": projectDetails?.toJson(),
        "project_data": projectData?.toJson(),
      };
}

class ProjectD {
  String? status;
  String? message;
  ProjectDataProjectData? projectData;

  ProjectD({
    this.status,
    this.message,
    this.projectData,
  });

  factory ProjectD.fromJson(Map<String, dynamic> json) => ProjectD(
        status: json["status"],
        message: json["message"],
        projectData: json["project_data"] == null
            ? null
            : ProjectDataProjectData.fromJson(json["project_data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "project_data": projectData?.toJson(),
      };
}

class ProjectDataProjectData {
  String? projectName;
  String? imageUrl;
  List<ChecklistDataModel>? checklistData;

  ProjectDataProjectData({
    this.projectName,
    this.imageUrl,
    this.checklistData,
  });

  factory ProjectDataProjectData.fromJson(Map<String, dynamic> json) =>
      ProjectDataProjectData(
        projectName: json["project_name"],
        imageUrl: json["image_url"],
        checklistData: json["checklist_data"] == null
            ? []
            : List<ChecklistDataModel>.from(json["checklist_data"]!
                .map((x) => ChecklistDataModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "project_name": projectName,
        "image_url": imageUrl,
        "checklist_data": checklistData == null
            ? []
            : List<dynamic>.from(checklistData!.map((x) => x.toJson())),
      };
}

class ChecklistDataModel {
  String? name;
  String? image;
  int? checklistId;
  TowerInfo? towerInfo;

  ChecklistDataModel({
    this.name,
    this.image,
    this.checklistId,
    this.towerInfo,
  });

  factory ChecklistDataModel.fromJson(Map<String, dynamic> json) =>
      ChecklistDataModel(
        name: json["name"],
        image: json["image"],
        checklistId: json["checklist_id"],
        towerInfo: json["tower_info"] == null
            ? null
            : TowerInfo.fromJson(json["tower_info"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "checklist_id": checklistId,
        "tower_info": towerInfo?.toJson(),
      };
}

class TowerInfo {
  String? status;
  String? message;
  TowerInfoProjectData? projectData;

  TowerInfo({
    this.status,
    this.message,
    this.projectData,
  });

  factory TowerInfo.fromJson(Map<String, dynamic> json) => TowerInfo(
        status: json["status"],
        message: json["message"],
        projectData: json["project_data"] == null
            ? null
            : TowerInfoProjectData.fromJson(json["project_data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "project_data": projectData?.toJson(),
      };
}

class TowerInfoProjectData {
  String? checklistName;
  String? imageUrl;
  int? checklistId;
  List<TowerDatamodel>? towerData;

  TowerInfoProjectData({
    this.checklistName,
    this.imageUrl,
    this.checklistId,
    this.towerData,
  });

  factory TowerInfoProjectData.fromJson(Map<String, dynamic> json) =>
      TowerInfoProjectData(
        checklistName: json["checklist_name"],
        imageUrl: json["image_url"],
        checklistId: json["checklist_id"],
        towerData: json["tower_data"] == null
            ? []
            : List<TowerDatamodel>.from(
                json["tower_data"]!.map((x) => TowerDatamodel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "checklist_name": checklistName,
        "image_url": imageUrl,
        "checklist_id": checklistId,
        "tower_data": towerData == null
            ? []
            : List<dynamic>.from(towerData!.map((x) => x.toJson())),
      };
}

class TowerDatamodel {
  String? name;
  int? towerId;
  TowerData? towerData;
  FlatFloorData? flatFloorData;

  TowerDatamodel({
    this.name,
    this.towerId,
    this.towerData,
    this.flatFloorData,
  });

  factory TowerDatamodel.fromJson(Map<String, dynamic> json) => TowerDatamodel(
        name: json["name"],
        towerId: json["tower_id"],
        towerData: json["tower_data"] == null
            ? null
            : TowerData.fromJson(json["tower_data"]),
        flatFloorData: json["flat_floor_data"] == null
            ? null
            : FlatFloorData.fromJson(json["flat_floor_data"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "tower_id": towerId,
        "tower_data": towerData?.toJson(),
        "flat_floor_data": flatFloorData?.toJson(),
      };
}

class FlatFloorData {
  String? status;
  String? message;
  TowerData? towerData;

  FlatFloorData({
    this.status,
    this.message,
    this.towerData,
  });

  factory FlatFloorData.fromJson(Map<String, dynamic> json) => FlatFloorData(
        status: json["status"],
        message: json["message"],
        towerData: json["tower_data"] == null
            ? null
            : TowerData.fromJson(json["tower_data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "tower_data": towerData?.toJson(),
      };
}

class TowerData {
  String? towerName;
  int? towerId;
  List<ListFloorData>? listFloorData;
  List<TowerDataListFlatData>? listFlatData;

  TowerData({
    this.towerName,
    this.towerId,
    this.listFloorData,
    this.listFlatData,
  });

  factory TowerData.fromJson(Map<String, dynamic> json) => TowerData(
        towerName: json["tower_name"],
        towerId: json["tower_id"],
        listFloorData: json["list_floor_data"] == null
            ? []
            : List<ListFloorData>.from(
                json["list_floor_data"]!.map((x) => ListFloorData.fromJson(x))),
        listFlatData: json["list_flat_data"] == null
            ? []
            : List<TowerDataListFlatData>.from(json["list_flat_data"]!
                .map((x) => TowerDataListFlatData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "tower_name": towerName,
        "tower_id": towerId,
        "list_floor_data": listFloorData == null
            ? []
            : List<dynamic>.from(listFloorData!.map((x) => x.toJson())),
        "list_flat_data": listFlatData == null
            ? []
            : List<dynamic>.from(listFlatData!.map((x) => x.toJson())),
      };
}

class TowerDataListFlatData {
  String? name;
  int? floorId;
  Data? flatData;

  TowerDataListFlatData({
    this.name,
    this.floorId,
    this.flatData,
  });

  factory TowerDataListFlatData.fromJson(Map<String, dynamic> json) =>
      TowerDataListFlatData(
        name: json["name"],
        floorId: json["floor_id"],
        flatData:
            json["flat_data"] == null ? null : Data.fromJson(json["flat_data"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "floor_id": floorId,
        "flat_data": flatData?.toJson(),
      };
}

class Data {
  String? status;
  String? message;
  ActivityData? activityData;

  Data({
    this.status,
    this.message,
    this.activityData,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        status: json["status"],
        message: json["message"],
        activityData: json["activity_data"] == null
            ? null
            : ActivityData.fromJson(json["activity_data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "activity_data": activityData?.toJson(),
      };
}

class ActivityData {
  String? flatName;
  int? flatId;
  List<ActivityDataListFlatData>? listFlatData;

  ActivityData({
    this.flatName,
    this.flatId,
    this.listFlatData,
  });

  factory ActivityData.fromJson(Map<String, dynamic> json) => ActivityData(
        flatName: json["flat_name"],
        flatId: json["flat_id"],
        listFlatData: json["list_flat_data"] == null
            ? []
            : List<ActivityDataListFlatData>.from(json["list_flat_data"]!
                .map((x) => ActivityDataListFlatData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "flat_name": flatName,
        "flat_id": flatId,
        "list_flat_data": listFlatData == null
            ? []
            : List<dynamic>.from(listFlatData!.map((x) => x.toJson())),
      };
}

class ActivityDataListFlatData {
  String? name;
  String? desc;
  int? activityId;
  DateTime? writeDate;
  ActivityData? activityData;

  ActivityDataListFlatData({
    this.name,
    this.desc,
    this.activityId,
    this.writeDate,
    this.activityData,
  });

  factory ActivityDataListFlatData.fromJson(Map<String, dynamic> json) =>
      ActivityDataListFlatData(
        name: json["name"],
        desc: json["desc"],
        activityId: json["activity_id"],
        writeDate: json["write_date"] == null
            ? null
            : DateTime.parse(json["write_date"]),
        activityData: json["acticity_data"] == null
            ? null
            : ActivityData.fromJson(json["acticity_data"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "desc": desc,
        "activity_id": activityId,
        "write_date": writeDate?.toIso8601String(),
        "acticity_data": activityData?.toJson(),
      };
}

class ActivityDataModel {
  String? status;
  String? message;
  ChecklistData? checklistData;

  ActivityDataModel({
    this.status,
    this.message,
    this.checklistData,
  });

  factory ActivityDataModel.fromJson(Map<String, dynamic> json) =>
      ActivityDataModel(
        status: json["status"],
        message: json["message"],
        checklistData: json["checklist_data"] == null
            ? null
            : ChecklistData.fromJson(json["checklist_data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "checklist_data": checklistData?.toJson(),
      };
}

class ChecklistData {
  String? activityName;
  int? activityId;
  List<ListChecklistData>? listChecklistData;

  ChecklistData({
    this.activityName,
    this.activityId,
    this.listChecklistData,
  });

  factory ChecklistData.fromJson(Map<String, dynamic> json) => ChecklistData(
        activityName: json["activity_name"],
        activityId: json["activity_id"],
        listChecklistData: json["list_checklist_data"] == null
            ? []
            : List<ListChecklistData>.from(json["list_checklist_data"]!
                .map((x) => ListChecklistData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "activity_name": activityName,
        "activity_id": activityId,
        "list_checklist_data": listChecklistData == null
            ? []
            : List<dynamic>.from(listChecklistData!.map((x) => x.toJson())),
      };
}

class ListChecklistData {
  String? name;
  int? activityTypeId;
  String? activityStatus;
  List<LineData>? lineData;

  ListChecklistData({
    this.name,
    this.activityTypeId,
    this.activityStatus,
    this.lineData,
  });

  factory ListChecklistData.fromJson(Map<String, dynamic> json) =>
      ListChecklistData(
        name: json["name"],
        activityTypeId: json["activity_type_id"],
        activityStatus: json["activity_status"],
        lineData: json["line_data"] == null
            ? []
            : List<LineData>.from(
                json["line_data"]!.map((x) => LineData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "activity_type_id": activityTypeId,
        "activity_status": activityStatus,
        "line_data": lineData == null
            ? []
            : List<dynamic>.from(lineData!.map((x) => x.toJson())),
      };
}

class LineData {
  String? name;
  dynamic reason;
  String? isPass;
  List<String>? imageUrl;
  int? lineId;

  LineData({
    this.name,
    this.reason,
    this.isPass,
    this.imageUrl,
    this.lineId,
  });

  factory LineData.fromJson(Map<String, dynamic> json) => LineData(
        name: json["name"],
        reason: json["reason"],
        isPass: json["is_pass"],
        imageUrl: json["image_url"] == null
            ? []
            : List<String>.from(json["image_url"]!.map((x) => x)),
        lineId: json["line_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "reason": reason,
        "is_pass": isPass,
        "image_url":
            imageUrl == null ? [] : List<dynamic>.from(imageUrl!.map((x) => x)),
        "line_id": lineId,
      };
}

class ListFloorData {
  String? name;
  int? floorId;
  Data? floorData;

  ListFloorData({
    this.name,
    this.floorId,
    this.floorData,
  });

  factory ListFloorData.fromJson(Map<String, dynamic> json) => ListFloorData(
        name: json["name"],
        floorId: json["floor_id"],
        floorData: json["floor_data"] == null
            ? null
            : Data.fromJson(json["floor_data"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "floor_id": floorId,
        "floor_data": floorData?.toJson(),
      };
}
