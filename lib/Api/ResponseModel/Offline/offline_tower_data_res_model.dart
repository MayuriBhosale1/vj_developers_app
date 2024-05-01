// To parse this JSON data, do
//
//     final offlineTowerDataResponseModel = offlineTowerDataResponseModelFromJson(jsonString);

import 'dart:convert';

OfflineTowerDataResponseModel offlineTowerDataResponseModelFromJson(
        String str) =>
    OfflineTowerDataResponseModel.fromJson(json.decode(str));

String offlineTowerDataResponseModelToJson(
        OfflineTowerDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineTowerDataResponseModel {
  String? status;
  String? message;
  List<OfflineTowerData>? towerData;

  OfflineTowerDataResponseModel({
    this.status,
    this.message,
    this.towerData,
  });

  factory OfflineTowerDataResponseModel.fromJson(Map<String, dynamic> json) =>
      OfflineTowerDataResponseModel(
        status: json["status"],
        message: json["message"],
        towerData: json["tower_data"] == null
            ? []
            : List<OfflineTowerData>.from(
                json["tower_data"]!.map((x) => OfflineTowerData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "tower_data": towerData == null
            ? []
            : List<dynamic>.from(towerData!.map((x) => x.toJson())),
      };
}

class OfflineTowerData {
  int? id;
  String? name;
  int? projectId;
  int? detailsLineIds;

  OfflineTowerData({
    this.id,
    this.name,
    this.projectId,
    this.detailsLineIds,
  });

  factory OfflineTowerData.fromJson(Map<String, dynamic> json) =>
      OfflineTowerData(
        id: json["id"],
        name: json["name"],
        projectId: json["project_id"],
        detailsLineIds: json["details_line_ids"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "project_id": projectId,
        "details_line_ids": detailsLineIds,
      };
}
