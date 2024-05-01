// To parse this JSON data, do
//
//     final flatDataModel = flatDataModelFromJson(jsonString);

import 'dart:convert';

List<FlatDataModel> flatDataModelFromJson(String str) =>
    List<FlatDataModel>.from(json.decode(str).map((x) => FlatDataModel.fromJson(x)));

String flatDataModelToJson(List<FlatDataModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FlatDataModel {
  int? flatId;
  String? towerId;
  String? projectId;
  String? detailsLineId;
  String? flatName;

  FlatDataModel({
    this.flatId,
    this.towerId,
    this.projectId,
    this.detailsLineId,
    this.flatName,
  });

  factory FlatDataModel.fromJson(Map<String, dynamic> json) => FlatDataModel(
        flatId: json["flatId"],
        towerId: json["towerId"],
        projectId: json["projectId"],
        detailsLineId: json["detailsLineId"],
        flatName: json["flatName"],
      );

  Map<String, dynamic> toJson() => {
        "flatId": flatId,
        "towerId": towerId,
        "projectId": projectId,
        "detailsLineId": detailsLineId,
        "flatName": flatName,
      };
}
