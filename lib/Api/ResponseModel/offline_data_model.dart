import 'package:flutter/material.dart';

class DataModelOffline {
  List<StoreData> storeData;
  DataModelOffline({required this.storeData});

  factory DataModelOffline.fromJson(Map<String, dynamic> json) => DataModelOffline(
        storeData: json["storeData"] == null
            ? []
            : List<StoreData>.from(json["storeData"]!.map((x) => StoreData.fromJson(x))),
      );
  Map<String, dynamic> toJson() => {
        "storeData": List<dynamic>.from(
          storeData.map(
            (x) => x.toJson(),
          ),
        ),
      };
}

class StoreData {
  String? name;
  int? id;

  String? activityStatus;
  String? activityProcess;

  ///

  int? userId;
  int? activityTypeId;
  List<OfflineChecklistData>? checkListData;

  StoreData({
    this.name,
    this.id,
    this.activityProcess,
    this.activityStatus,

    ///
    this.userId,
    this.activityTypeId,
    this.checkListData,
  });

  factory StoreData.fromJson(Map<String, dynamic> json) => StoreData(
        name: json["name"].toString(),

        activityProcess: json["activity_type_progress"].toString(),
        activityStatus: json["activity_status"].toString(),
        id: json["id"],

        ///

        userId: json["user_id"],
        activityTypeId: json["activity_type_id"],
        checkListData: json["checklist_line"] == null
            ? []
            : List<OfflineChecklistData>.from(
                json["checklist_line"]!.map((x) => OfflineChecklistData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "activity_status": activityStatus,
        "activity_type_progress": activityProcess,

        ///

        "user_id": userId,
        "activity_type_id": activityTypeId,
        "checklist_line":
            checkListData == null ? [] : List<dynamic>.from(checkListData!.map((x) => x.toJson())),
      };
}

class OfflineChecklistData {
  int? lineId;
  TextEditingController controller;
  List imageList;
  String value = "Yes";
  String? reason;

  OfflineChecklistData(
      {this.lineId, required this.controller, required this.imageList, this.value = "Yes", this.reason});

  factory OfflineChecklistData.fromJson(Map<String, dynamic> json) => OfflineChecklistData(
        lineId: json["line_id"],
        controller: TextEditingController(
            text: json["reason"] == null || json["reason"] == false || json["reason"] == "false"
                ? ""
                : json["reason"].toString()),
        imageList: json["image_data"] ?? [],
        value: json["is_pass"] == null || json["is_pass"] == false || json["is_pass"] == "false"
            ? "yes"
            : json["is_pass"].toString(),
        reason: json["reason"] == null || json["reason"] == false || json["reason"] == "false"
            ? ""
            : json["reason"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "line_id": lineId,
        "image_data": imageList,
        "is_pass": value,
        "reason": reason,
      };
}
