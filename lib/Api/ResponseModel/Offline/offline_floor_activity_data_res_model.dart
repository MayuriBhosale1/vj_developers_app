// To parse this JSON data, do
//
//     final offlineFlatActivityDataResponseModel = offlineFlatActivityDataResponseModelFromJson(jsonString);

import 'dart:convert';

OfflineFloorActivityDataResponseModel
    offlineFloorActivityDataResponseModelFromJson(String str) =>
        OfflineFloorActivityDataResponseModel.fromJson(json.decode(str));

String offlineFloorActivityDataResponseModelToJson(
        OfflineFloorActivityDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineFloorActivityDataResponseModel {
  String? status;
  String? message;
  List<OfflineFloorActivityData>? activityData;

  OfflineFloorActivityDataResponseModel({
    this.status,
    this.message,
    this.activityData,
  });

  factory OfflineFloorActivityDataResponseModel.fromJson(
          Map<String, dynamic> json) =>
      OfflineFloorActivityDataResponseModel(
        status: json["status"],
        message: json["message"],
        activityData: json["activity_data"] == null
            ? []
            : List<OfflineFloorActivityData>.from(json["activity_data"]!
                .map((x) => OfflineFloorActivityData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "activity_data": activityData == null
            ? []
            : List<dynamic>.from(activityData!.map((x) => x.toJson())),
      };
}

class OfflineFloorActivityData {
  int? id;
  String? name;
  int? projectId;
  int? towerId;
  int? floorId;
  String? description;
  DateTime? writeDate;
  int? detailsLineIds;

  OfflineFloorActivityData({
    this.id,
    this.name,
    this.projectId,
    this.towerId,
    this.floorId,
    this.description,
    this.writeDate,
    this.detailsLineIds,
  });

  factory OfflineFloorActivityData.fromJson(Map<String, dynamic> json) =>
      OfflineFloorActivityData(
        id: json["id"],
        name: json["name"],
        projectId: json["project_id"],
        towerId: json["tower_id"],
        floorId: json["floor_id"],
        description: json["description"],
        writeDate: json["write_date"] == null
            ? null
            : DateTime.parse(json["write_date"]),
        detailsLineIds: json["details_line_ids"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "project_id": projectId,
        "tower_id": towerId,
        "floor_id": floorId,
        "description": description,
        "write_date": writeDate?.toIso8601String(),
        "details_line_ids": detailsLineIds,
      };
}
