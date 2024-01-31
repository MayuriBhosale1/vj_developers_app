import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/offlinedata_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_tower_checklist_data_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class OfflineDatController extends GetxController {
  NetworkController networkController = Get.put(NetworkController());
  @override
  void onInit() {
    getData();
    super.onInit();
  }

  getData() async {
    await networkController.checkConnectivity().then((value) {
      if (networkController.isResult == true) {
        log('DISPLAY OFFLINE DATA');
      } else {
        getOfflineProjectData();
        getOfflineProjectChecklistData();
        getOfflineProjectFlatFloorData();
      }
    });
  }

  /// API

  ApiResponse _getOfflineProjectDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineProjectDataApiResponse => _getOfflineProjectDataApiResponse;

  Future<dynamic> getOfflineProjectData() async {
    _getOfflineProjectDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineGetAllProjectData response = await OfflineDataRepo().offlineGetAllProjectRepo();
      _getOfflineProjectDataApiResponse = ApiResponse.complete(response);

      preferences.putString(
        SharedPreference.offlineAllProjectData,
        jsonEncode(response),
      );

      log("_getOfflineProjectDataApiResponse==>$response");
    } catch (e) {
      _getOfflineProjectDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineProjectDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// API

  ApiResponse _getOfflineProjectTowerChecklistDataApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineProjectTowerChecklistDataApiResponse =>
      _getOfflineProjectTowerChecklistDataApiResponse;

  Future<dynamic> getOfflineProjectChecklistData() async {
    _getOfflineProjectTowerChecklistDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineGetAllProjectChecklistData response =
          await OfflineDataRepo().offlineGetAllProjectChecklistRepo();
      _getOfflineProjectTowerChecklistDataApiResponse = ApiResponse.complete(response);

      preferences.putString(
        SharedPreference.offlineAllTowerChecklistData,
        jsonEncode(response),
      );

      log("_getOfflineProjectTowerChecklistDataApiResponse==>$response");
    } catch (e) {
      _getOfflineProjectTowerChecklistDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineProjectTowerChecklistDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// API

  ApiResponse _getOfflineProjectFlatFloorDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineProjectFlatFloorDataApiResponse => _getOfflineProjectFlatFloorDataApiResponse;

  Future<dynamic> getOfflineProjectFlatFloorData() async {
    _getOfflineProjectFlatFloorDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineGetAllProjectFlatFloorData response =
          await OfflineDataRepo().offlineGetAllProjectFlatFloorRepo();
      _getOfflineProjectFlatFloorDataApiResponse = ApiResponse.complete(response);

      preferences.putString(
        SharedPreference.offlineFlatFloorData,
        jsonEncode(response),
      );

      log("_getOfflineProjectFlatFloorDataApiResponse==>$response");
    } catch (e) {
      _getOfflineProjectFlatFloorDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineProjectFlatFloorDataApiResponse=ERROR=>$e");
    }
    update();
  }
}
