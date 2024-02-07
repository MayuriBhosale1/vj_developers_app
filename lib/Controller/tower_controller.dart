import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_floor_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class TowerController extends GetxController {
  String towerId = Get.arguments['towerId'];
  OfflineFlatFloorInfo projectData = Get.arguments['projectData'];
  OfflineDetailsLine data = Get.arguments['data'];
  NetworkController networkController = Get.put(NetworkController());
  final searchController = TextEditingController();
  OfflineBuildingInfo? offlineBuildingInfo;

  @override
  void onInit() {
    getData();

    super.onInit();
  }

  getData() async {
    await networkController.checkConnectivity().then(
      (value) {
        if (networkController.isResult == false) {
          getFlatFloorController();
        }

        data.buildingInfo?.forEach((element) {
          for (var element1 in element) {
            if (element1.id.toString() == towerId) {
              offlineBuildingInfo = element1;
            }
          }
        });

        log('offlineBuildingInfo---------->>>>>> $offlineBuildingInfo');
        log('offlineBuildingInfo------ENCODE---->>>>>> ${jsonEncode(offlineBuildingInfo)}');
      },
    );
    update();
  }

  @override
  void dispose() {
    select = 0;
    super.dispose();
  }

  int select = 0;
  selectFlatFloor(int index) {
    select = index;
    update();
  }

  /// API

  ApiResponse _getFlatFlorApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getFlatFlorApiResponse => _getFlatFlorApiResponse;

  Future<dynamic> getFlatFloorController() async {
    _getFlatFlorApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      GetFlatFloorDataResponseModel response =
          await ProjectRepo().getFlatFloorRepo(body: {"tower_id": towerId});

      _getFlatFlorApiResponse = ApiResponse.complete(response);

      log("_getFlatFlorApiResponse==>$response");
    } catch (e) {
      _getFlatFlorApiResponse = ApiResponse.error(message: e.toString());
      log("_getFlatFlorApiResponse=ERROR=>$e");
    }
    update();
  }
}
