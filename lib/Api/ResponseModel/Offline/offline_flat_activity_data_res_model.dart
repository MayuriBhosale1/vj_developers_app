// To parse this JSON data, do
//
//     final offlineFlatActivityDataResponseModel = offlineFlatActivityDataResponseModelFromJson(jsonString);

import 'dart:convert';

OfflineFlatActivityDataResponseModel
    offlineFlatActivityDataResponseModelFromJson(String str) =>
        OfflineFlatActivityDataResponseModel.fromJson(json.decode(str));

String offlineFlatActivityDataResponseModelToJson(
        OfflineFlatActivityDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineFlatActivityDataResponseModel {
  String? status;
  String? message;
  List<OfflineFlatActivityData>? activityData;

  OfflineFlatActivityDataResponseModel({
    this.status,
    this.message,
    this.activityData,
  });

  factory OfflineFlatActivityDataResponseModel.fromJson(
          Map<String, dynamic> json) =>
      OfflineFlatActivityDataResponseModel(
        status: json["status"],
        message: json["message"],
        activityData: json["activity_data"] == null
            ? []
            : List<OfflineFlatActivityData>.from(json["activity_data"]!
                .map((x) => OfflineFlatActivityData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "activity_data": activityData == null
            ? []
            : List<dynamic>.from(activityData!.map((x) => x.toJson())),
      };
}

class OfflineFlatActivityData {
  int? id;
  String? name;
  int? projectId;
  int? towerId;
  int? flatId;
  String? description;
  DateTime? writeDate;
  int? detailsLineIds;

  OfflineFlatActivityData({
    this.id,
    this.name,
    this.projectId,
    this.towerId,
    this.flatId,
    this.description,
    this.writeDate,
    this.detailsLineIds,
  });

  factory OfflineFlatActivityData.fromJson(Map<String, dynamic> json) =>
      OfflineFlatActivityData(
        id: json["id"],
        name: json["name"],
        projectId: json["project_id"],
        towerId: json["tower_id"],
        flatId: json["flat_id"],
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
        "flat_id": flatId,
        "description": description,
        "write_date": writeDate?.toIso8601String(),
        "details_line_ids": detailsLineIds,
      };
}
