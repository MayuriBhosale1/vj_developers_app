import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_tower_checklist_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_tower_checklist_data_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class ProjectDetailsController extends GetxController {
  NetworkController networkController = Get.put(NetworkController());
  var checkListId = Get.arguments['cId'];
  var projectId = Get.arguments['pId'];
  final searchController = TextEditingController();
  bool isFavorite = true;
  OfflineFlatFloorInfo? flatFloorData;
  OfflineDetailsLine? detailsLine;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  getData() async {
    await networkController.checkConnectivity().then(
      (value) {
        if (networkController.isResult == false) {
          getTowerChecklistController();
        }
        String? rowData = preferences.getString(SharedPreference.offlineFlatFloorData);

        log('rowData---------->>>>>> $rowData');

        if (rowData!.isNotEmpty) {
          final data = OfflineGetAllProjectFlatFloorData.fromJson(jsonDecode(rowData));
          data.flatFloorInfo?.forEach((element) {
            if (element.projectId.toString() == projectId.toString()) {
              flatFloorData = element;
            }
          });

          log('flatFloorData?.detailsLine---------->>>>>> ${jsonEncode(flatFloorData)}');

          detailsLine =
              flatFloorData?.detailLines?.where((element) => element.lineId.toString() == checkListId).first;

          log('flatFloorInfo----DATA------>>>>>> $flatFloorData');
          log('flatFloorInfo----ENCODE------>>>>>> ${jsonEncode(flatFloorData)}');
          log('detailsLine----DATA------>>>>>> $detailsLine');
          log('detailsLine----ENCODE------>>>>>> ${jsonEncode(detailsLine)}');
        }
      },
    );
    update();
  }

  favourite() {
    isFavorite = !isFavorite;
    update();
  }

  /// API

  ApiResponse _getTowerChecklistResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getTowerChecklistResponse => _getTowerChecklistResponse;

  Future<dynamic> getTowerChecklistController() async {
    _getTowerChecklistResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      GetTowerInfoChecklistResponseModel response =
          await ProjectRepo().towerInfoChecklistRepo(body: {"checklist_id": checkListId});
      _getTowerChecklistResponse = ApiResponse.complete(response);

      log("_getTowerChecklistResponse==>$response");
    } catch (e) {
      _getTowerChecklistResponse = ApiResponse.error(message: e.toString());
      log("_getTowerChecklistResponse=ERROR=>$e");
    }
    update();
  }
}
