import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_tower_checklist_res_model.dart';

class ProjectDetailsController extends GetxController {
  String checkListId = Get.arguments;
  final searchController = TextEditingController();
  bool isFavorite = true;

  @override
  void onInit() {
    getTowerChecklistController();
    super.onInit();
  }

  favourite() {
    isFavorite = !isFavorite;
    update();
  }

  /// API

  ApiResponse _getTowerChecklistResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getTowerChecklistResponse => _getTowerChecklistResponse;

  Future<dynamic> getTowerChecklistController() async {
    _getTowerChecklistResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      GetTowerInfoChecklistResponseModel response = await ProjectRepo()
          .towerInfoChecklistRepo(body: {"checklist_id": checkListId});
      _getTowerChecklistResponse = ApiResponse.complete(response);

      log("_getTowerChecklistResponse==>$response");
    } catch (e) {
      _getTowerChecklistResponse = ApiResponse.error(message: e.toString());
      log("_getTowerChecklistResponse=ERROR=>$e");
    }
    update();
  }
}
