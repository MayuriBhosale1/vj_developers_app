// To parse this JSON data, do
//
//     final detailsLineModel = detailsLineModelFromJson(jsonString);

import 'dart:convert';

List<DetailsLineModel> detailsLineModelFromJson(String str) =>
    List<DetailsLineModel>.from(json.decode(str).map((x) => DetailsLineModel.fromJson(x)));

String detailsLineModelToJson(List<DetailsLineModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class DetailsLineModel {
  int? id;
  String? detailsLineName;
  String? detailsLineImage;
  String? projectId;

  DetailsLineModel({
    this.id,
    this.detailsLineName,
    this.detailsLineImage,
    this.projectId,
  });

  factory DetailsLineModel.fromJson(Map<String, dynamic> json) => DetailsLineModel(
        id: json["id"],
        detailsLineName: json["detailsLineName"],
        detailsLineImage: json["detailsLineImage"],
        projectId: json["projectId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "detailsLineName": detailsLineName,
        "detailsLineImage": detailsLineImage,
        "projectId": projectId,
      };
}
