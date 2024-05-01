// To parse this JSON data, do
//
//     final offlineFlatActivityTypeDataResponseModel = offlineFlatActivityTypeDataResponseModelFromJson(jsonString);

import 'dart:convert';

OfflineFlatActivityTypeDataResponseModel offlineFlatActivityTypeDataResponseModelFromJson(String str) =>
    OfflineFlatActivityTypeDataResponseModel.fromJson(json.decode(str));

String offlineFlatActivityTypeDataResponseModelToJson(OfflineFlatActivityTypeDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineFlatActivityTypeDataResponseModel {
  String? status;
  String? message;
  List<FlatsActivityTypeData>? flatsActivityData;

  OfflineFlatActivityTypeDataResponseModel({
    this.status,
    this.message,
    this.flatsActivityData,
  });

  factory OfflineFlatActivityTypeDataResponseModel.fromJson(Map<String, dynamic> json) =>
      OfflineFlatActivityTypeDataResponseModel(
        status: json["status"],
        message: json["message"],
        flatsActivityData: json["flats_activity_data"] == null
            ? []
            : List<FlatsActivityTypeData>.from(
                json["flats_activity_data"]!.map((x) => FlatsActivityTypeData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "flats_activity_data":
            flatsActivityData == null ? [] : List<dynamic>.from(flatsActivityData!.map((x) => x.toJson())),
      };
}

class FlatsActivityTypeData {
  int? id;
  String? name;
  int? activityId;
  int? projectId;
  int? towerId;
  int? flatId;
  String? writeDate;
  String? status;
  int? progress;
  String? overallRemarks;
  int? detailsLineIds;

  FlatsActivityTypeData({
    this.id,
    this.name,
    this.activityId,
    this.projectId,
    this.towerId,
    this.flatId,
    this.writeDate,
    this.status,
    this.progress,
    this.overallRemarks,
    this.detailsLineIds,
  });

  factory FlatsActivityTypeData.fromJson(Map<String, dynamic> json) => FlatsActivityTypeData(
        id: json["id"],
        name: json["name"],
        activityId: json["activity_id"],
        projectId: json["project_id"],
        towerId: json["tower_id"],
        flatId: json["flat_id"],
        writeDate: json["write_date"],
        status: json["status"],
        progress: json["progress"],
        overallRemarks: json["overall_remarks"],
        detailsLineIds: json["details_line_ids"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "activity_id": activityId,
        "project_id": projectId,
        "tower_id": towerId,
        "flat_id": flatId,
        "write_date": writeDate,
        "status": status,
        "progress": progress,
        "overall_remarks": overallRemarks,
        "details_line_ids": detailsLineIds,
      };
}
