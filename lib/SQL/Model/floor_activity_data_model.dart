// To parse this JSON data, do
//
//     final floorActivityDataModel = floorActivityDataModelFromJson(jsonString);

import 'dart:convert';

List<FloorActivityDataModel> floorActivityDataModelFromJson(String str) =>
    List<FloorActivityDataModel>.from(json.decode(str).map((x) => FloorActivityDataModel.fromJson(x)));

String floorActivityDataModelToJson(List<FloorActivityDataModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FloorActivityDataModel {
  int? id;
  String? name;
  String? projectId;
  String? towerId;
  String? floorId;
  String? description;
  String? writeDate;
  String? detailsLineIds;

  FloorActivityDataModel({
    this.id,
    this.name,
    this.projectId,
    this.towerId,
    this.floorId,
    this.description,
    this.writeDate,
    this.detailsLineIds,
  });

  factory FloorActivityDataModel.fromJson(Map<String, dynamic> json) => FloorActivityDataModel(
        id: json["id"],
        name: json["name"],
        projectId: json["projectId"],
        towerId: json["towerId"],
        floorId: json["floorId"],
        description: json["description"],
        writeDate: json["writeDate"],
        detailsLineIds: json["detailsLineIds"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "projectId": projectId,
        "towerId": towerId,
        "floorId": floorId,
        "description": description,
        "writeDate": writeDate,
        "detailsLineIds": detailsLineIds,
      };
}
