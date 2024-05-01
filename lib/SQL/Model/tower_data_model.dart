// To parse this JSON data, do
//
//     final towerDataModel = towerDataModelFromJson(jsonString);

import 'dart:convert';

List<TowerDataModel> towerDataModelFromJson(String str) =>
    List<TowerDataModel>.from(json.decode(str).map((x) => TowerDataModel.fromJson(x)));

String towerDataModelToJson(List<TowerDataModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TowerDataModel {
  int? towerId;
  String? projectId;
  String? detailsLineId;
  String? towerName;

  TowerDataModel({
    this.towerId,
    this.projectId,
    this.detailsLineId,
    this.towerName,
  });

  factory TowerDataModel.fromJson(Map<String, dynamic> json) => TowerDataModel(
        towerId: json["towerId"],
        projectId: json["projectId"],
        detailsLineId: json["detailsLineId"],
        towerName: json["towerName"],
      );

  Map<String, dynamic> toJson() => {
        "towerId": towerId,
        "projectId": projectId,
        "detailsLineId": detailsLineId,
        "towerName": towerName,
      };
}
