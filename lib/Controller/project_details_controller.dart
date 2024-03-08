import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_tower_checklist_res_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class ProjectDetailsController extends GetxController {
  var checkListId = Get.arguments['cId'];
  var projectId = Get.arguments['pId'];
  final searchController = TextEditingController();
  bool isFavorite = true;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  getData() async {
    await getTowerChecklistController();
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
      GetTowerInfoChecklistResponseModel response = await ProjectRepo().towerInfoChecklistRepo(body: {
        "checklist_id": checkListId,
        "user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")
      });
      _getTowerChecklistResponse = ApiResponse.complete(response);

      log("_getTowerChecklistResponse==>$response");
    } catch (e) {
      _getTowerChecklistResponse = ApiResponse.error(message: e.toString());
      log("_getTowerChecklistResponse=ERROR=>$e");
    }
    update();
  }
}
