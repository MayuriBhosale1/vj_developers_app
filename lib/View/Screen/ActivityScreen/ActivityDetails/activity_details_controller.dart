import 'dart:developer';

import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_checklist_by_activity_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';

class ActivityDetailsController extends GetxController {
  ConstDataModel constData = Get.arguments["model"];
  String id = Get.arguments["id"].toString();
  ListFloorData? floorData;
  ListFlatData? flatData;
  List<ListChecklistDataByAc>? checklistData;

  @override
  void onInit() {
    getActivityData();
    super.onInit();
  }

  Future<dynamic> getActivityData() async {
    if (constData.screen == 'flat') {
      flatData = constData.data;
      await getActivityChecklistController(
          body: {"activity_id": '${flatData?.activityId ?? ""}'});
    } else if (constData.screen == 'floor') {
      floorData = constData.data;
      await getActivityChecklistController(
          body: {"activity_id": '${floorData?.activityId ?? ""}'});
    } else {
      checklistData = constData.data;
    }
    update();
  }

  String status = '';

  /// API

  ApiResponse _getActivityChecklistApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getActivityChecklistApiResponse =>
      _getActivityChecklistApiResponse;

  Future<dynamic> getActivityChecklistController(
      {Map<String, dynamic>? body}) async {
    _getActivityChecklistApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      ChecklistByActivityResponseModel response =
          await ProjectRepo().getActivityChecklistRepo(body: body);
      _getActivityChecklistApiResponse = ApiResponse.complete(response);

      log("_getActivityChecklistApiResponse==>$response");
    } catch (e) {
      _getActivityChecklistApiResponse =
          ApiResponse.error(message: e.toString());
      log("_getActivityChecklistApiResponse=ERROR=>$e");
    }
    update();
  }
}
