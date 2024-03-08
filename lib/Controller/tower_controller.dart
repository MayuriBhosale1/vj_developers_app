import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_floor_res_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';

class TowerController extends GetxController {
  String towerId = Get.arguments['towerId'];

  final searchController = TextEditingController();

  @override
  void onInit() {
    getData();

    super.onInit();
  }

  getData() async {
    await getFlatFloorController();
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

  ApiResponse _getFlatFlorApiResponse = ApiResponse.initial(message: 'Initialization');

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
