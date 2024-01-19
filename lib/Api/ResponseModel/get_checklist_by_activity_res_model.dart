import 'dart:convert';
import 'package:flutter/material.dart';

ChecklistByActivityResponseModel checklistByActivityResponseModelFromJson(
        String str) =>
    ChecklistByActivityResponseModel.fromJson(json.decode(str));

String checklistByActivityResponseModelToJson(
        ChecklistByActivityResponseModel data) =>
    json.encode(data.toJson());

class ChecklistByActivityResponseModel {
  String? status;
  String? message;
  ChecklistData? checklistData;

  ChecklistByActivityResponseModel({
    this.status,
    this.message,
    this.checklistData,
  });

  factory ChecklistByActivityResponseModel.fromJson(
          Map<String, dynamic> json) =>
      ChecklistByActivityResponseModel(
        status: json["status"].toString(),
        message: json["message"].toString(),
        checklistData: json["checklist_data"] == null
            ? null
            : ChecklistData.fromJson(json["checklist_data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "checklist_data": checklistData?.toJson(),
      };
}

class ChecklistData {
  String? activityName;
  int? activityId;
  List<ListChecklistDataByAc>? listChecklistData;

  ChecklistData({
    this.activityName,
    this.activityId,
    this.listChecklistData,
  });

  factory ChecklistData.fromJson(Map<String, dynamic> json) => ChecklistData(
        activityName: json["activity_name"].toString(),
        activityId: json["activity_id"],
        listChecklistData: json["list_checklist_data"] == null
            ? []
            : List<ListChecklistDataByAc>.from(json["list_checklist_data"]!
                .map((x) => ListChecklistDataByAc.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "activity_name": activityName,
        "activity_id": activityId,
        "list_checklist_data": listChecklistData == null
            ? []
            : List<dynamic>.from(listChecklistData!.map((x) => x.toJson())),
      };
}

class ListChecklistDataByAc {
  String? name;
  String? activityStatus;
  int? checklistId;
  int? activityTypeId;
  String? activityTypeProgress;
  List<LineData>? lineData;

  ListChecklistDataByAc(
      {this.name,
      this.activityStatus,
      this.checklistId,
      this.activityTypeId,
      this.lineData,
      this.activityTypeProgress});

  factory ListChecklistDataByAc.fromJson(Map<String, dynamic> json) =>
      ListChecklistDataByAc(
        name: json["name"].toString(),
        checklistId: json["checklist_id"],
        activityTypeId: json["activity_type_id"],
        activityStatus: json["activity_status"].toString(),
        activityTypeProgress: json["activity_type_progress"].toString(),
        lineData: json["line_data"] == null
            ? []
            : List<LineData>.from(
                json["line_data"]!.map((x) => LineData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "activity_status": activityStatus,
        "checklist_id": checklistId,
        "activity_type_progress": activityTypeProgress,
        "activity_type_id": activityTypeId,
        "line_data": lineData == null
            ? []
            : List<dynamic>.from(lineData!.map((x) => x.toJson())),
      };
}

class LineData {
  dynamic name;
  int? lineId;
  TextEditingController controller;
  List imageList;
  String value = "Yes";
  String? reason;

  LineData(
      {this.name,
      this.lineId,
      required this.controller,
      required this.imageList,
      this.value = "Yes",
      this.reason});

  factory LineData.fromJson(Map<String, dynamic> json) => LineData(
        name: json["name"].toString(),
        lineId: json["line_id"],
        controller: TextEditingController(
            text: json["reason"] == null ||
                    json["reason"] == false ||
                    json["reason"] == "false"
                ? ""
                : json["reason"].toString()),
        imageList: json["image_url"],
        value: json["is_pass"] == null ||
                json["is_pass"] == false ||
                json["is_pass"] == "false"
            ? "yes"
            : json["is_pass"].toString(),
        reason: json["reason"] == null ||
                json["reason"] == false ||
                json["reason"] == "false"
            ? ""
            : json["reason"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "line_id": lineId,
        "image_url": imageList,
        "is_pass": value,
        "reason": reason,
      };
}
