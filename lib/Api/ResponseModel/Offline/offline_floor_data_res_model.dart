// To parse this JSON data, do
//
//     final offlineFloorDataResponseModel = offlineFloorDataResponseModelFromJson(jsonString);

import 'dart:convert';

OfflineFloorDataResponseModel offlineFloorDataResponseModelFromJson(
        String str) =>
    OfflineFloorDataResponseModel.fromJson(json.decode(str));

String offlineFloorDataResponseModelToJson(
        OfflineFloorDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineFloorDataResponseModel {
  String? status;
  String? message;
  List<OfflineFloorData>? floorData;

  OfflineFloorDataResponseModel({
    this.status,
    this.message,
    this.floorData,
  });

  factory OfflineFloorDataResponseModel.fromJson(Map<String, dynamic> json) =>
      OfflineFloorDataResponseModel(
        status: json["status"],
        message: json["message"],
        floorData: json["floor_data"] == null
            ? []
            : List<OfflineFloorData>.from(
                json["floor_data"]!.map((x) => OfflineFloorData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "floor_data": floorData == null
            ? []
            : List<dynamic>.from(floorData!.map((x) => x.toJson())),
      };
}

class OfflineFloorData {
  int? id;
  String? name;
  int? projectId;
  int? towerId;
  int? detailsLineIds;

  OfflineFloorData({
    this.id,
    this.name,
    this.projectId,
    this.towerId,
    this.detailsLineIds,
  });

  factory OfflineFloorData.fromJson(Map<String, dynamic> json) =>
      OfflineFloorData(
        id: json["id"],
        name: json["name"],
        projectId: json["project_id"],
        towerId: json["tower_id"],
        detailsLineIds: json["details_line_ids"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "project_id": projectId,
        "tower_id": towerId,
        "details_line_ids": detailsLineIds,
      };
}
