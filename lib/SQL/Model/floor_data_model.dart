// To parse this JSON data, do
//
//     final floorDataModel = floorDataModelFromJson(jsonString);

import 'dart:convert';

List<FloorDataModel> floorDataModelFromJson(String str) =>
    List<FloorDataModel>.from(json.decode(str).map((x) => FloorDataModel.fromJson(x)));

String floorDataModelToJson(List<FloorDataModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FloorDataModel {
  int? floorId;
  String? towerId;
  String? projectId;
  String? detailsLineId;
  String? floorName;

  FloorDataModel({
    this.floorId,
    this.towerId,
    this.projectId,
    this.detailsLineId,
    this.floorName,
  });

  factory FloorDataModel.fromJson(Map<String, dynamic> json) => FloorDataModel(
        floorId: json["floorId"],
        towerId: json["towerId"],
        projectId: json["projectId"],
        detailsLineId: json["detailsLineId"],
        floorName: json["floorName"],
      );

  Map<String, dynamic> toJson() => {
        "floorId": floorId,
        "towerId": towerId,
        "projectId": projectId,
        "detailsLineId": detailsLineId,
        "floorName": floorName,
      };
}
