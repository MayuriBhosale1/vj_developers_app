// To parse this JSON data, do
//
//     final offlineFlatDataResponseModel = offlineFlatDataResponseModelFromJson(jsonString);

import 'dart:convert';

OfflineFlatDataResponseModel offlineFlatDataResponseModelFromJson(String str) =>
    OfflineFlatDataResponseModel.fromJson(json.decode(str));

String offlineFlatDataResponseModelToJson(OfflineFlatDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineFlatDataResponseModel {
  String? status;
  String? message;
  List<OfflineFlatData>? flatData;

  OfflineFlatDataResponseModel({
    this.status,
    this.message,
    this.flatData,
  });

  factory OfflineFlatDataResponseModel.fromJson(Map<String, dynamic> json) =>
      OfflineFlatDataResponseModel(
        status: json["status"],
        message: json["message"],
        flatData: json["flat_data"] == null
            ? []
            : List<OfflineFlatData>.from(
                json["flat_data"]!.map((x) => OfflineFlatData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "flat_data": flatData == null
            ? []
            : List<dynamic>.from(flatData!.map((x) => x.toJson())),
      };
}

class OfflineFlatData {
  int? id;
  String? name;
  int? projectId;
  int? towerId;
  int? detailsLineIds;

  OfflineFlatData({
    this.id,
    this.name,
    this.projectId,
    this.towerId,
    this.detailsLineIds,
  });

  factory OfflineFlatData.fromJson(Map<String, dynamic> json) =>
      OfflineFlatData(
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
