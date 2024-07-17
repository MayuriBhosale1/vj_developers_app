import 'dart:developer';
import 'package:vj_developers_app/Api/ResponseModel/get_checklist_by_activity_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_checkpoint_details_by_activity_type_id.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_floor_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_material_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_tower_checklist_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/material_inspection_response_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_details_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_screen_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/Api/Services/api_service.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

import '../Services/base_service.dart';

class ProjectRepo {
  Map<String, String> header = {
    'Cookie':
        'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
  };
  Map<String, String> header1 = {
    'Content-Type': 'application/json',
    'Cookie':
        'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
  };

  /// GET PROJECT ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getAssignedProjectRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getAssignedProject,
      apiType: APIType.aPost,
      body: {},
      header: header,
    );

    log('projectScreenResponseModel --- response>> $response');

    AssignedProjectResponseModel projectScreenResponseModel =
        AssignedProjectResponseModel.fromJson(response);

    log('projectScreenResponseModel --- response>> $response');

    return projectScreenResponseModel;
  }

  /// GET PROJECT DETAILS ::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> projectDetailsRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.projectDetails,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('projectDetailsResponseModel --- response>> $response');

    ProjectDetailsResponseModel projectDetailsResponseModel =
        ProjectDetailsResponseModel.fromJson(response);

    log('projectDetailsResponseModel --- response>> $response');

    return projectDetailsResponseModel;
  }

  /// GET TOWER INFO :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> towerInfoChecklistRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.towerInfoCheckList,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('getTowerInfoChecklistResponseModel --- response>> $response');

    GetTowerInfoChecklistResponseModel getTowerInfoChecklistResponseModel =
        GetTowerInfoChecklistResponseModel.fromJson(response);

    log('getTowerInfoChecklistResponseModel --- response>> $response');

    return getTowerInfoChecklistResponseModel;
  }

  /// GET FLAT FLOOR DETAILS :::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getFlatFloorRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getFlatFloor,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('getFlatFloorDataResponseModel --- response>> $response');

    GetFlatFloorDataResponseModel getFlatFloorDataResponseModel =
        GetFlatFloorDataResponseModel.fromJson(response);

    log('getFlatFloorDataResponseModel --- response>> $response');

    return getFlatFloorDataResponseModel;
  }

  /// GET Material Inspection::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getMaterialInspection({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getMaterialInspection,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('getMaterialInspectionResponse --- response>> $response');

    MaterialInspectionResponseModel materialInspectionResponseModel =
        MaterialInspectionResponseModel.fromJson(response);

    log('getMaterialInspectionResponse --- response>> $response');

    return materialInspectionResponseModel;
  }

  /// GET FLOOR DETAILS ::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getFloorRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getFloorActivity,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('getFloorDataResponseModel --- response>> $response');

    GetFloorDataResponseModel getFloorDataResponseModel =
        GetFloorDataResponseModel.fromJson(response);

    log('getFloorDataResponseModel --- response>> $response');

    return getFloorDataResponseModel;
  }

  /// GET FLAT DETAILS :::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getFlatRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getFlatActivity,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('getFlatDataResponseModel --- response>> $response');

    GetFlatDataResponseModel getFlatDataResponseModel =
        GetFlatDataResponseModel.fromJson(response);

    log('getFlatDataResponseModel --- response>> $response');

    return getFlatDataResponseModel;
  }

  /// GET ACTIVITY CHECKLIST :::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getActivityChecklistRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getCheckListByActivity,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('getActivityChecklistResponseModel --- response>> $response');

    ChecklistByActivityResponseModel getActivityChecklistResponseModel =
        ChecklistByActivityResponseModel.fromJson(response);

    log('getActivityChecklistResponseModel --- response>> $response');

    return getActivityChecklistResponseModel;
  }

  /// GET Material Inspection Check List :::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getMaterialInspectionCheckList() async {
    var response = await APIService().getResponse(
        url: ApiRouts.getMaterialInspectionCheckList,
        apiType: APIType.aPost,
        header: header1,
        body: {});

    log('getMaterialInspectionCheckList --- response>> $response');

    MaterialInspectionPointsModel getMaterialInspectionCheckList =
        MaterialInspectionPointsModel.fromJson(response);

    log('getMaterialInspectionCheckList --- response>> $response');

    return getMaterialInspectionCheckList;
  }

  /// Create Material Inspection :::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> createMaterialInspection({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.createMaterialInspection,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('createMaterialInspection --- response>> $response');
    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);
    log('createMaterialInspection --- response>> $response');
    return successDataResponseModel;
  }

  /// Delete Material Inspection :::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> deleteMaterialInspection({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.deleteMaterialInspection,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('deleteMaterialInspection --- response>> $response');
    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);
    log('deleteMaterialInspection --- response>> $response');
    return successDataResponseModel;
  }

  /// Replicate Material Inspection :::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> replicateMaterialInspection(
      {Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.replicateMaterialInspection,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('replicateMaterialInspection --- response>> $response');
    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);
    log('replicateMaterialInspection --- response>> $response');
    return successDataResponseModel;
  }

  /// Update Material inspection ::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  // Future<dynamic> updateMaterialInspection({Map<String, dynamic>? body}) async {
  //   var response = await APIService().getResponse(
  //     url: ApiRouts.updateMaterialInspection,
  //     apiType: APIType.aPost,
  //     body: body,
  //     header: header1,
  //   );
  //
  //   log('updateMaterialInspection --- response>> $response');
  //   SuccessDataResponseModel successDataResponseModel =
  //       SuccessDataResponseModel.fromJson(response);
  //   log('updateMaterialInspection --- response>> $response');
  //   return successDataResponseModel;
  // }

  /// UPLOAD DATA ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> updateChecklistRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: preferences.getString(SharedPreference.userType) == "checker"
          ? ApiRouts.updateCheckerData
          : preferences.getString(SharedPreference.userType) == "approver"
              ? ApiRouts.updateApproverData
              : ApiRouts.updateMakerData,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('successDataResponseModel --- response>> $response');

    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);

    log('successDataResponseModel --- response>> $response');

    return successDataResponseModel;
  }

  /// REJECT DATA ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> rejectChecklistRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: preferences.getString(SharedPreference.userType) == "checker"
          ? ApiRouts.rejectMakerData
          : ApiRouts.rejectCheckerData,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('successDataResponseModel --- response>> $response');

    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);

    log('successDataResponseModel --- response>> $response');

    return successDataResponseModel;
  }

  /// GET CHECKLIST BY ACTIVITY_TYPE_ID DATA ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> getChecklistByActivityTypeId(
      {Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.projectChecklistByAc,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('getCheckPointDetailsByActivityTypeId --- response>> $response');

    GetCheckPointDetailsByActivityTypeId getCheckPointDetailsByActivityTypeId =
        GetCheckPointDetailsByActivityTypeId.fromJson(response);

    log('getCheckPointDetailsByActivityTypeId --- response>> $response');

    return getCheckPointDetailsByActivityTypeId;
  }

  /// DUPLICATE ACTIVITY REPO ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> duplicateActivityRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.duplicateActivity,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('duplicateActivityRepo --- response>> $response');

    SuccessDataResponseModel duplicateActivityRepo =
        SuccessDataResponseModel.fromJson(response);

    log('duplicateActivityRepo --- response>> $response');

    return duplicateActivityRepo;
  }

  /// DELETE ACTIVITY REPO ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> deleteActivityRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.deleteActivity,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('duplicateActivityRepo --- response>> $response');

    SuccessDataResponseModel duplicateActivityRepo =
        SuccessDataResponseModel.fromJson(response);

    log('duplicateActivityRepo --- response>> $response');

    return duplicateActivityRepo;
  }

  /// MATERIAL INSPECTION DATA ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> updateMaterialRepo({Map<String, dynamic>? body}) async {
    log('body----------updateMaterialRepo- ${body}');

    var response = await APIService().getResponse(
      url: preferences.getString(SharedPreference.userType) == "checker"
          ? ApiRouts.updateChecker
          : preferences.getString(SharedPreference.userType) == "approver"
              ? ApiRouts.updateApprover
              : ApiRouts.updateMaker,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );
    log('successDataResponseModel --- response>> $response');
    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);
    log('successDataResponseModel --- response>> $response');
    return successDataResponseModel;
  }

  /// REJECT
  Future<dynamic> rejectMakerRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: preferences.getString(SharedPreference.userType) == "checker"
          ? ApiRouts.rejectChecker
          : ApiRouts.rejectApprover,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('successDataResponseModel --- response>> $response');

    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);

    log('successDataResponseModel --- response>> $response');

    return successDataResponseModel;
  }

  /// UPLOAD DATA ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> changePasswordRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.changePassword,
      apiType: APIType.aPost,
      body: body,
      header: header1,
    );

    log('successDataResponseModel --- response changePasswordRepo>> $response');

    SuccessDataResponseModel successDataResponseModel =
        SuccessDataResponseModel.fromJson(response);

    log('successDataResponseModel --- response changePasswordRepo>> $response');

    return successDataResponseModel;
  }
}
