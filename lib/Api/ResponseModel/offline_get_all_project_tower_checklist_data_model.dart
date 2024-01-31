import 'dart:convert';

OfflineGetAllProjectChecklistData offlineGetAllProjectChecklistDataFromJson(String str) =>
    OfflineGetAllProjectChecklistData.fromJson(json.decode(str));

String offlineGetAllProjectChecklistDataToJson(OfflineGetAllProjectChecklistData data) =>
    json.encode(data.toJson());

class OfflineGetAllProjectChecklistData {
  String? status;
  String? message;
  List<OfflineTowerInfo>? towerInfo;

  OfflineGetAllProjectChecklistData({
    this.status,
    this.message,
    this.towerInfo,
  });

  factory OfflineGetAllProjectChecklistData.fromJson(Map<String, dynamic> json) =>
      OfflineGetAllProjectChecklistData(
        status: json["status"].toString(),
        message: json["message"].toString(),
        towerInfo: json["tower_info"] == null
            ? []
            : List<OfflineTowerInfo>.from(json["tower_info"]!.map((x) => OfflineTowerInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "tower_info": towerInfo == null ? [] : List<dynamic>.from(towerInfo!.map((x) => x.toJson())),
      };
}

class OfflineTowerInfo {
  String? name;
  String? image;
  int? projectId;
  List<OfflineChecklistData>? checklistData;
  List<OfflineTowerData>? towerData;

  OfflineTowerInfo({
    this.name,
    this.image,
    this.projectId,
    this.checklistData,
    this.towerData,
  });

  factory OfflineTowerInfo.fromJson(Map<String, dynamic> json) => OfflineTowerInfo(
        name: json["name"].toString(),
        image: json["image"].toString(),
        projectId: json["project_id"],
        checklistData: json["checklist_data"] == null
            ? []
            : List<OfflineChecklistData>.from(
                json["checklist_data"]!.map((x) => OfflineChecklistData.fromJson(x))),
        towerData: json["tower_data"] == null
            ? []
            : List<OfflineTowerData>.from(json["tower_data"]!.map((x) => OfflineTowerData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "project_id": projectId,
        "checklist_data":
            checklistData == null ? [] : List<dynamic>.from(checklistData!.map((x) => x.toJson())),
        "tower_data": towerData == null ? [] : List<dynamic>.from(towerData!.map((x) => x.toJson())),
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

class OfflineTowerData {
  String? name;
  int? towerId;

  OfflineTowerData({
    this.name,
    this.towerId,
  });

  factory OfflineTowerData.fromJson(Map<String, dynamic> json) => OfflineTowerData(
        name: json["name"].toString(),
        towerId: json["tower_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "tower_id": towerId,
      };
}
