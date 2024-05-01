import 'dart:convert';

OfflineFloorActivityTypeDataResponseModel offlineFloorActivityTypeDataResponseModelFromJson(String str) =>
    OfflineFloorActivityTypeDataResponseModel.fromJson(json.decode(str));

String offlineFloorActivityTypeDataResponseModelToJson(OfflineFloorActivityTypeDataResponseModel data) =>
    json.encode(data.toJson());

class OfflineFloorActivityTypeDataResponseModel {
  String? status;
  String? message;
  List<OfflineFloorsActivityTypeData>? floorsActivityData;

  OfflineFloorActivityTypeDataResponseModel({
    this.status,
    this.message,
    this.floorsActivityData,
  });

  factory OfflineFloorActivityTypeDataResponseModel.fromJson(Map<String, dynamic> json) =>
      OfflineFloorActivityTypeDataResponseModel(
        status: json["status"],
        message: json["message"],
        floorsActivityData: json["floors_activity_data"] == null
            ? []
            : List<OfflineFloorsActivityTypeData>.from(
                json["floors_activity_data"]!.map((x) => OfflineFloorsActivityTypeData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "floors_activity_data":
            floorsActivityData == null ? [] : List<dynamic>.from(floorsActivityData!.map((x) => x.toJson())),
      };
}

class OfflineFloorsActivityTypeData {
  int? id;
  String? name;
  int? activityId;
  int? projectId;
  int? towerId;
  int? floorId;
  String? writeDate;
  String? status;
  int? progress;
  String? overallRemarks;
  int? detailsLineIds;

  OfflineFloorsActivityTypeData({
    this.id,
    this.name,
    this.activityId,
    this.projectId,
    this.towerId,
    this.floorId,
    this.writeDate,
    this.status,
    this.progress,
    this.overallRemarks,
    this.detailsLineIds,
  });

  factory OfflineFloorsActivityTypeData.fromJson(Map<String, dynamic> json) => OfflineFloorsActivityTypeData(
        id: json["id"],
        name: json["name"],
        activityId: json["activity_id"],
        projectId: json["project_id"],
        towerId: json["tower_id"],
        floorId: json["floor_id"],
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
        "floor_id": floorId,
        "write_date": writeDate,
        "status": status,
        "progress": progress,
        "overall_remarks": overallRemarks,
        "details_line_ids": detailsLineIds,
      };
}
