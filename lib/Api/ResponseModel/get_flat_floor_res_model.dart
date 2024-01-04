// To parse this JSON data, do
//
//     final getFlatFloorDataResponseModel = getFlatFloorDataResponseModelFromJson(jsonString);

import 'dart:convert';

GetFlatFloorDataResponseModel getFlatFloorDataResponseModelFromJson(
        String str) =>
    GetFlatFloorDataResponseModel.fromJson(json.decode(str));

String getFlatFloorDataResponseModelToJson(
        GetFlatFloorDataResponseModel data) =>
    json.encode(data.toJson());

class GetFlatFloorDataResponseModel {
  String? status;
  String? message;
  TowerData? towerData;

  GetFlatFloorDataResponseModel({
    this.status,
    this.message,
    this.towerData,
  });

  factory GetFlatFloorDataResponseModel.fromJson(Map<String, dynamic> json) =>
      GetFlatFloorDataResponseModel(
        status: json["status"],
        message: json["message"],
        towerData: json["tower_data"] == null
            ? null
            : TowerData.fromJson(json["tower_data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "tower_data": towerData?.toJson(),
      };
}

class TowerData {
  String? towerName;
  int? towerId;
  List<ListFloor>? listFloorData;
  List<ListFloor>? listFlatData;

  TowerData({
    this.towerName,
    this.towerId,
    this.listFloorData,
    this.listFlatData,
  });

  factory TowerData.fromJson(Map<String, dynamic> json) => TowerData(
        towerName: json["tower_name"],
        towerId: json["tower_id"],
        listFloorData: json["list_floor_data"] == null
            ? []
            : List<ListFloor>.from(
                json["list_floor_data"]!.map((x) => ListFloor.fromJson(x))),
        listFlatData: json["list_flat_data"] == null
            ? []
            : List<ListFloor>.from(
                json["list_flat_data"]!.map((x) => ListFloor.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "tower_name": towerName,
        "tower_id": towerId,
        "list_floor_data": listFloorData == null
            ? []
            : List<dynamic>.from(listFloorData!.map((x) => x.toJson())),
        "list_flat_data": listFlatData == null
            ? []
            : List<dynamic>.from(listFlatData!.map((x) => x.toJson())),
      };
}

class ListFloor {
  String? name;
  int? floorId;

  ListFloor({
    this.name,
    this.floorId,
  });

  factory ListFloor.fromJson(Map<String, dynamic> json) => ListFloor(
        name: json["name"],
        floorId: json["floor_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "floor_id": floorId,
      };
}
