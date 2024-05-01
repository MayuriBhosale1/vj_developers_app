import 'dart:convert';

List<FlatActivityDataModel> flatActivityDataModelFromJson(String str) =>
    List<FlatActivityDataModel>.from(json.decode(str).map((x) => FlatActivityDataModel.fromJson(x)));

String flatActivityDataModelToJson(List<FlatActivityDataModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FlatActivityDataModel {
  int? id;
  String? name;
  String? projectId;
  String? towerId;
  String? flatId;
  String? description;
  String? writeDate;
  String? detailsLineIds;

  FlatActivityDataModel({
    this.id,
    this.name,
    this.projectId,
    this.towerId,
    this.flatId,
    this.description,
    this.writeDate,
    this.detailsLineIds,
  });

  factory FlatActivityDataModel.fromJson(Map<String, dynamic> json) => FlatActivityDataModel(
        id: json["id"],
        name: json["name"],
        projectId: json["projectId"],
        towerId: json["towerId"],
        flatId: json["flatId"],
        description: json["description"],
        writeDate: json["writeDate"],
        detailsLineIds: json["detailsLineIds"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "projectId": projectId,
        "towerId": towerId,
        "flatId": flatId,
        "description": description,
        "writeDate": writeDate,
        "detailsLineIds": detailsLineIds,
      };
}
