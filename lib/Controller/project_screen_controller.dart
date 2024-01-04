import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_checklist_by_activity_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_floor_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_tower_checklist_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_details_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_screen_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';

class ProjectScreenController extends GetxController {
  final searchController = TextEditingController();

  @override
  void onInit() {
    getAssignedProjectController();
    super.onInit();
  }

  /// API

  ApiResponse _getAssignedProjectResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getAssignedProjectResponse => _getAssignedProjectResponse;

  Future<dynamic> getAssignedProjectController() async {
    _getAssignedProjectResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      AssignedProjectResponseModel response =
          await ProjectRepo().getAssignedProjectRepo();
      _getAssignedProjectResponse = ApiResponse.complete(response);

      log("ProjectScreenController==>$response");
    } catch (e) {
      _getAssignedProjectResponse = ApiResponse.error(message: e.toString());
      log("ProjectScreenController=ERROR=>$e");
    }
    update();
  }
}
