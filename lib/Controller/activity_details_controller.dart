import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_checklist_by_activity_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

import '../Api/ResponseModel/offline_data_model.dart';

class ActivityDetailsController extends GetxController {
  NetworkController networkController = Get.put(NetworkController());
  ConstDataModel constData = Get.arguments["model"];
  String id = Get.arguments["id"].toString();
  DataModelOffline dataModelOffline = DataModelOffline(storeData: []);
  OfflineFlatDetail? offlineFlatDetail;
  OfflineFoorDetail? offlineFoorDetail;
  OfflineActivityDetail? offlineActivityDetail;
  ListFloorData? floorData;
  ListFlatData? flatData;

  @override
  void onInit() {
    getActivityData();
    super.onInit();
  }

  Future<dynamic> getActivityData() async {
    if (networkController.isResult == false) {
      if (constData.screen == 'flat') {
        flatData = constData.data;
        await getActivityChecklistController(
            body: {"activity_id": '${flatData?.activityId ?? ""}'});
      } else {
        floorData = constData.data;
        await getActivityChecklistController(
            body: {"activity_id": '${floorData?.activityId ?? ""}'});
      }
    }

    if (constData.screen == 'flat') {
      offlineFlatDetail = Get.arguments["data"];
      offlineFlatDetail?.activityDetails?.forEach(
        (element) {
          if (element.first.id.toString() == id) {
            offlineActivityDetail = element.first;
          }
        },
      );
    } else {
      offlineFoorDetail = Get.arguments["data"];
      offlineFoorDetail?.activityDetails?.forEach(
        (element) {
          if (element.first.id.toString() == id) {
            offlineActivityDetail = element.first;
          }
        },
      );
    }
    update();
  }

  String status = '';

  setStatus(index) {
    if (offlineActivityDetail?.typeDetails?[index].first.activityStatus ==
        "submit") {
      status = "Maker";
    } else if (offlineActivityDetail
            ?.typeDetails?[index].first.activityStatus ==
        "approve") {
      status = "Approver";
    } else {
      status = "Checker";
    }
    update();
  }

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
