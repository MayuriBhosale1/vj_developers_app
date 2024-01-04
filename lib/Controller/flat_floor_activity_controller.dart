import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_details_res_model.dart';

class FlatFloorActivityController extends GetxController {
  final searchController = TextEditingController();

  /// FLAT ACTIVITY API

  ApiResponse _getFlatApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getFlatApiResponse => _getFlatApiResponse;

  Future<dynamic> getFlatController({Map<String, dynamic>? body}) async {
    _getFlatApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      GetFlatDataResponseModel response =
          await ProjectRepo().getFlatRepo(body: body);
      _getFlatApiResponse = ApiResponse.complete(response);

      log("_getFlatApiResponse==>$response");
    } catch (e) {
      _getFlatApiResponse = ApiResponse.error(message: e.toString());
      log("_getFlatApiResponse=ERROR=>$e");
    }
    update();
  }

  ///  FLOOR ACTIVITY API

  ApiResponse _getFloorApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getFloorApiResponse => _getFloorApiResponse;

  Future<dynamic> getFloorController({Map<String, dynamic>? body}) async {
    _getFloorApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      GetFloorDataResponseModel response =
          await ProjectRepo().getFloorRepo(body: body);
      _getFloorApiResponse = ApiResponse.complete(response);

      log("_getFlatFlorApiResponse==>$response");
    } catch (e) {
      _getFloorApiResponse = ApiResponse.error(message: e.toString());
      log("_getFlatFlorApiResponse=ERROR=>$e");
    }
    update();
  }
}
