import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_screen_res_model.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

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

      // OfflineDataStorageModel offlineDataStorageModel =
      //     OfflineDataStorageModel.fromJson(_getAssignedProjectResponse.data);
      //
      // preferences.putString(
      //   SharedPreference.offlineData,
      //   jsonEncode(offlineDataStorageModel),
      // );
    } catch (e) {
      _getAssignedProjectResponse = ApiResponse.error(message: e.toString());
      log("ProjectScreenController=ERROR=>$e");
    }
    update();
  }
}
