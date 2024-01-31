import 'dart:convert';

OfflineGetAllProjectFlatFloorData offlineGetAllProjectFlatFloorDataFromJson(String str) =>
    OfflineGetAllProjectFlatFloorData.fromJson(json.decode(str));

String offlineGetAllProjectFlatFloorDataToJson(OfflineGetAllProjectFlatFloorData data) =>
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

  factory OfflineGetAllProjectFlatFloorData.fromJson(Map<String, dynamic> json) =>
      OfflineGetAllProjectFlatFloorData(
        status: json["status"].toString(),
        message: json["message"].toString(),
        flatFloorInfo: json["flat_floor_info"] == null
            ? []
            : List<OfflineFlatFloorInfo>.from(
                json["flat_floor_info"]!.map((x) => OfflineFlatFloorInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "flat_floor_info":
            flatFloorInfo == null ? [] : List<dynamic>.from(flatFloorInfo!.map((x) => x.toJson())),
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

  factory OfflineFlatFloorInfo.fromJson(Map<String, dynamic> json) => OfflineFlatFloorInfo(
        name: json["name"].toString(),
        image: json["image"].toString(),
        projectId: json["project_id"],
        detailsLine: json["details_line"] == null
            ? []
            : List<OfflineDetailsLine>.from(json["details_line"]!.map((x) => OfflineDetailsLine.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "project_id": projectId,
        "details_line": detailsLine == null ? [] : List<dynamic>.from(detailsLine!.map((x) => x.toJson())),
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

  factory OfflineDetailsLine.fromJson(Map<String, dynamic> json) => OfflineDetailsLine(
        name: json["name"].toString(),
        image: json["image"].toString(),
        id: json["id"],
        buildingInfo: json["building_info"] == null
            ? []
            : List<List<OfflineBuildingInfo>>.from(json["building_info"]!
                .map((x) => List<OfflineBuildingInfo>.from(x.map((x) => OfflineBuildingInfo.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "id": id,
        "building_info": buildingInfo == null
            ? []
            : List<dynamic>.from(buildingInfo!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineBuildingInfo {
  String? name;
  int? id;
  List<List<OfflineFoorDetail>>? foorDetails;

  OfflineBuildingInfo({
    this.name,
    this.id,
    this.foorDetails,
  });

  factory OfflineBuildingInfo.fromJson(Map<String, dynamic> json) => OfflineBuildingInfo(
        name: json["name"].toString(),
        id: json["id"],
        foorDetails: json["foor_details"] == null
            ? []
            : List<List<OfflineFoorDetail>>.from(json["foor_details"]!
                .map((x) => List<OfflineFoorDetail>.from(x.map((x) => OfflineFoorDetail.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "foor_details": foorDetails == null
            ? []
            : List<dynamic>.from(foorDetails!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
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

  factory OfflineFoorDetail.fromJson(Map<String, dynamic> json) => OfflineFoorDetail(
        name: json["name"].toString(),
        id: json["id"],
        florNo: json["flor_no"],
        activityDetails: json["activity_details"] == null
            ? []
            : List<List<OfflineActivityDetail>>.from(json["activity_details"]!.map(
                (x) => List<OfflineActivityDetail>.from(x.map((x) => OfflineActivityDetail.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "flor_no": florNo,
        "activity_details": activityDetails == null
            ? []
            : List<dynamic>.from(activityDetails!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineActivityDetail {
  String? name;
  int? id;
  dynamic description;
  List<List<OfflineTypeDetail>>? typeDetails;

  OfflineActivityDetail({
    this.name,
    this.id,
    this.description,
    this.typeDetails,
  });

  factory OfflineActivityDetail.fromJson(Map<String, dynamic> json) => OfflineActivityDetail(
        name: json["name"].toString(),
        id: json["id"],
        description: json["description"].toString(),
        typeDetails: json["type_details"] == null
            ? []
            : List<List<OfflineTypeDetail>>.from(json["type_details"]!
                .map((x) => List<OfflineTypeDetail>.from(x.map((x) => OfflineTypeDetail.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "description": description,
        "type_details": typeDetails == null
            ? []
            : List<dynamic>.from(typeDetails!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineTypeDetail {
  String? name;
  int? id;
  List<OfflineCheckTemplate>? checkTemplates;

  OfflineTypeDetail({
    this.name,
    this.id,
    this.checkTemplates,
  });

  factory OfflineTypeDetail.fromJson(Map<String, dynamic> json) => OfflineTypeDetail(
        name: json["name"].toString(),
        id: json["id"],
        checkTemplates: json["check_templates"] == null
            ? []
            : List<OfflineCheckTemplate>.from(
                json["check_templates"]!.map((x) => OfflineCheckTemplate.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "check_templates":
            checkTemplates == null ? [] : List<dynamic>.from(checkTemplates!.map((x) => x.toJson())),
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
  dynamic isPass;

  OfflineCheckTemplate({
    this.id,
    this.checklistTemplateId,
    this.checklistTemplateName,
    this.reason,
    this.projectLineNc,
    this.projectLineYellow,
    this.projectLineOrange,
    this.projectLineRed,
    this.projectLineCreDate,
    this.isPass,
  });

  factory OfflineCheckTemplate.fromJson(Map<String, dynamic> json) => OfflineCheckTemplate(
        id: json["id"],
        checklistTemplateId: json["checklist_template_id"] == false ||
                json["checklist_template_id"] == true ||
                json["checklist_template_id"] == null
            ? 0
            : json["checklist_template_id"],
        checklistTemplateName: json["checklist_template_name"].toString(),
        reason: json["reason"].toString(),
        projectLineNc: json["project_line_nc"],
        projectLineYellow: json["project_line_yellow"],
        projectLineOrange: json["project_line_orange"],
        projectLineRed: json["project_line_red"],
        projectLineCreDate: json["project_line_cre_date"].toString(),
        isPass: json["is_pass"],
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
      };
}
