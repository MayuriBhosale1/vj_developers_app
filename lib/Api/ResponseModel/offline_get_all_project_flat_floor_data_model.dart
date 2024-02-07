import 'dart:convert';

import 'package:flutter/material.dart';

OfflineGetAllProjectFlatFloorData offlineGetAllProjectFlatFloorDataFromJson(
        String str) =>
    OfflineGetAllProjectFlatFloorData.fromJson(json.decode(str));

String offlineGetAllProjectFlatFloorDataToJson(
        OfflineGetAllProjectFlatFloorData data) =>
    json.encode(data.toJson());

class OfflineGetAllProjectFlatFloorData {
  String? status;
  String? message;
  List<OfflineFlatFloorInfo>? flatFloorInfo;

  OfflineGetAllProjectFlatFloorData({
    this.status,
    this.message,
    this.flatFloorInfo,
  });

  factory OfflineGetAllProjectFlatFloorData.fromJson(
          Map<String, dynamic> json) =>
      OfflineGetAllProjectFlatFloorData(
        status: json["status"].toString(),
        message: json["message"].toString(),
        flatFloorInfo: json["flat_floor_info"] == null
            ? []
            : List<OfflineFlatFloorInfo>.from(json["flat_floor_info"]!
                .map((x) => OfflineFlatFloorInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "flat_floor_info": flatFloorInfo == null
            ? []
            : List<dynamic>.from(flatFloorInfo!.map((x) => x.toJson())),
      };
}

class OfflineFlatFloorInfo {
  String? name;
  String? image;
  int? projectId;
  List<OfflineDetailsLine>? detailsLine;

  OfflineFlatFloorInfo({
    this.name,
    this.image,
    this.projectId,
    this.detailsLine,
  });

  factory OfflineFlatFloorInfo.fromJson(Map<String, dynamic> json) =>
      OfflineFlatFloorInfo(
        name: json["name"].toString(),
        image: json["image"].toString(),
        projectId: json["project_id"],
        detailsLine: json["details_line"] == null
            ? []
            : List<OfflineDetailsLine>.from(json["details_line"]!
                .map((x) => OfflineDetailsLine.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "project_id": projectId,
        "details_line": detailsLine == null
            ? []
            : List<dynamic>.from(detailsLine!.map((x) => x.toJson())),
      };
}

class OfflineDetailsLine {
  String? name;
  String? image;
  int? id;
  List<List<OfflineBuildingInfo>>? buildingInfo;

  OfflineDetailsLine({
    this.name,
    this.image,
    this.id,
    this.buildingInfo,
  });

  factory OfflineDetailsLine.fromJson(Map<String, dynamic> json) =>
      OfflineDetailsLine(
        name: json["name"].toString(),
        image: json["image"].toString(),
        id: json["id"],
        buildingInfo: json["building_info"] == null
            ? []
            : List<List<OfflineBuildingInfo>>.from(json["building_info"]!.map(
                (x) => List<OfflineBuildingInfo>.from(
                    x.map((x) => OfflineBuildingInfo.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "id": id,
        "building_info": buildingInfo == null
            ? []
            : List<dynamic>.from(buildingInfo!
                .map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineBuildingInfo {
  String? name;
  int? id;
  List<List<OfflineFoorDetail>>? foorDetails;
  List<List<OfflineFlatDetail>>? flatDetails;

  OfflineBuildingInfo({
    this.name,
    this.id,
    this.foorDetails,
    this.flatDetails,
  });

  factory OfflineBuildingInfo.fromJson(Map<String, dynamic> json) =>
      OfflineBuildingInfo(
        name: json["name"].toString(),
        id: json["id"],
        foorDetails: json["foor_details"] == null
            ? []
            : List<List<OfflineFoorDetail>>.from(json["foor_details"]!.map(
                (x) => List<OfflineFoorDetail>.from(
                    x.map((x) => OfflineFoorDetail.fromJson(x))))),
        flatDetails: json["flat_details"] == null
            ? []
            : List<List<OfflineFlatDetail>>.from(json["flat_details"]!.map(
                (x) => List<OfflineFlatDetail>.from(
                    x.map((x) => OfflineFlatDetail.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "foor_details": foorDetails == null
            ? []
            : List<dynamic>.from(foorDetails!
                .map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
        "flat_details": foorDetails == null
            ? []
            : List<dynamic>.from(flatDetails!
                .map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineFoorDetail {
  String? name;
  int? id;
  int? florNo;
  List<List<OfflineActivityDetail>>? activityDetails;

  OfflineFoorDetail({
    this.name,
    this.id,
    this.florNo,
    this.activityDetails,
  });

  factory OfflineFoorDetail.fromJson(Map<String, dynamic> json) =>
      OfflineFoorDetail(
        name: json["name"].toString(),
        id: json["id"],
        florNo: json["flor_no"],
        activityDetails: json["activity_details"] == null
            ? []
            : List<List<OfflineActivityDetail>>.from(json["activity_details"]!
                .map((x) => List<OfflineActivityDetail>.from(
                    x.map((x) => OfflineActivityDetail.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "flor_no": florNo,
        "activity_details": activityDetails == null
            ? []
            : List<dynamic>.from(activityDetails!
                .map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineFlatDetail {
  String? name;
  int? id;
  int? flatNo;
  List<List<OfflineActivityDetail>>? activityDetails;

  OfflineFlatDetail({
    this.name,
    this.id,
    this.flatNo,
    this.activityDetails,
  });

  factory OfflineFlatDetail.fromJson(Map<String, dynamic> json) =>
      OfflineFlatDetail(
        name: json["name"].toString(),
        id: json["id"],
        flatNo: json["flat_no"],
        activityDetails: json["activity_details"] == null
            ? []
            : List<List<OfflineActivityDetail>>.from(json["activity_details"]!
                .map((x) => List<OfflineActivityDetail>.from(
                    x.map((x) => OfflineActivityDetail.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "flat_no": flatNo,
        "activity_details": activityDetails == null
            ? []
            : List<dynamic>.from(activityDetails!
                .map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineActivityDetail {
  String? name;
  int? id;
  dynamic description;
  String? writeDate;
  List<List<OfflineTypeDetail>>? typeDetails;

  OfflineActivityDetail(
      {this.name, this.id, this.description, this.typeDetails, this.writeDate});

  factory OfflineActivityDetail.fromJson(Map<String, dynamic> json) =>
      OfflineActivityDetail(
        name: json["name"].toString(),
        id: json["id"],
        description: json["description"].toString(),
        writeDate: json["write_date"].toString(),
        typeDetails: json["type_details"] == null
            ? []
            : List<List<OfflineTypeDetail>>.from(json["type_details"]!.map(
                (x) => List<OfflineTypeDetail>.from(
                    x.map((x) => OfflineTypeDetail.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "description": description,
        "write_date": writeDate,
        "type_details": typeDetails == null
            ? []
            : List<dynamic>.from(typeDetails!
                .map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineTypeDetail {
  String? name;
  int? id;
  int? activityId;
  String? activityStatus;
  String? activityProcess;
  List<OfflineCheckTemplate> checkTemplates;

  OfflineTypeDetail(
      {this.name,
      this.id,
      required this.checkTemplates,
      this.activityId,
      this.activityProcess,
      this.activityStatus});

  factory OfflineTypeDetail.fromJson(Map<String, dynamic> json) =>
      OfflineTypeDetail(
        name: json["name"].toString(),
        activityId: json["activity_type_id"],
        activityProcess: json["activity_type_progress"].toString(),
        activityStatus: json["activity_status"].toString(),
        id: json["id"],
        checkTemplates: json["check_templates"] == null
            ? []
            : List<OfflineCheckTemplate>.from(json["check_templates"]!
                .map((x) => OfflineCheckTemplate.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "activity_type_id": activityId,
        "activity_status": activityStatus,
        "activity_type_progress": activityProcess,
        "check_templates": /*checkTemplates == null
            ? []
            :*/
            List<dynamic>.from(checkTemplates.map((x) => x.toJson())),
      };
}

class OfflineCheckTemplate {
  int? id;
  int? checklistTemplateId;
  dynamic checklistTemplateName;
  dynamic reason;
  int? projectLineNc;
  int? projectLineYellow;
  int? projectLineOrange;
  int? projectLineRed;
  String? projectLineCreDate;
  TextEditingController controller;
  List imageList;
  List imagePathList;
  dynamic isPass = "Yes";

  OfflineCheckTemplate({
    this.id,
    this.checklistTemplateId,
    required this.controller,
    this.checklistTemplateName,
    required this.imageList,
    required this.imagePathList,
    this.reason,
    this.projectLineNc,
    this.projectLineYellow,
    this.projectLineOrange,
    this.projectLineRed,
    this.projectLineCreDate,
    this.isPass,
  });

  factory OfflineCheckTemplate.fromJson(Map<String, dynamic> json) =>
      OfflineCheckTemplate(
        id: json["id"],
        checklistTemplateId: json["checklist_template_id"] == false ||
                json["checklist_template_id"] == true ||
                json["checklist_template_id"] == null
            ? 0
            : json["checklist_template_id"],
        checklistTemplateName: json["checklist_template_name"].toString(),
        reason: json["reason"] == null ||
                json["reason"] == false ||
                json["reason"] == "false"
            ? ""
            : json["reason"].toString(),
        controller: TextEditingController(
            text: json["reason"] == null ||
                    json["reason"] == false ||
                    json["reason"] == "false"
                ? ""
                : json["reason"].toString()),
        imageList: json["image_url"] ?? [],
        projectLineNc: json["project_line_nc"],
        projectLineYellow: json["project_line_yellow"],
        projectLineOrange: json["project_line_orange"],
        projectLineRed: json["project_line_red"],
        projectLineCreDate: json["project_line_cre_date"].toString(),
        isPass: json["is_pass"] == null ||
                json["is_pass"] == false ||
                json["is_pass"].toString() == "false" ||
                json["is_pass"].toString() == "False"
            ? "yes"
            : json["is_pass"].toString(),
        imagePathList: json["image_path"] ?? [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "checklist_template_id": checklistTemplateId,
        "checklist_template_name": checklistTemplateName,
        "reason": reason,
        "project_line_nc": projectLineNc,
        "project_line_yellow": projectLineYellow,
        "project_line_orange": projectLineOrange,
        "project_line_red": projectLineRed,
        "project_line_cre_date": projectLineCreDate,
        "is_pass": isPass,
        "image_path": imagePathList
      };
}
