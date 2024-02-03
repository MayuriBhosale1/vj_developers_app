import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_screen_res_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class ProjectScreenController extends GetxController {
  NetworkController networkController = Get.put(NetworkController());
  final searchController = TextEditingController();
  List<OfflineProjectData> projectData = [];
  List<OfflineProjectData> searchDataList = [];
  List<ProjectDetails> projectDataOnline = [];
  List<ProjectDetails> searchDataListOnline = [];
  bool sync = false;

  updateSync(value) {
    sync = value;
    update();
  }

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  getData() async {
    await networkController.checkConnectivity().then(
      (value) {
        if (networkController.isResult == false) {
          getAssignedProjectController();
        }
        String? rowData = preferences.getString(SharedPreference.offlineAllProjectData);
        if (rowData!.isNotEmpty) {
          projectData = OfflineGetAllProjectData.fromJson(jsonDecode(rowData)).projectData!;
          searchDataList = projectData;
        }
        log('projectData----DATA------>>>>>> $projectData');
        log('projectData----LENGTH------>>>>>> ${projectData.length}');
        log('projectData----ENCODE------>>>>>> ${jsonEncode(projectData)}');
      },
    );
    update();
  }

  searchData() {
    if (networkController.isResult == true) {
      if (searchController.text.isNotEmpty) {
        searchDataList = [];
        for (var element in projectData) {
          if (element.name
              .toString()
              .toLowerCase()
              .contains(searchController.text.toString().toLowerCase())) {
            searchDataList.add(element);
          }
        }
      } else {
        searchDataList = projectData;
      }
    } else {
      if (searchController.text.isNotEmpty) {
        searchDataListOnline = [];
        for (var element in projectDataOnline) {
          if (element.name
              .toString()
              .toLowerCase()
              .contains(searchController.text.toString().toLowerCase())) {
            searchDataListOnline.add(element);
          }
        }
      } else {
        searchDataListOnline = projectDataOnline;
      }
    }
    update();
  }

  /// API

  ApiResponse _getAssignedProjectResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getAssignedProjectResponse => _getAssignedProjectResponse;

  Future<dynamic> getAssignedProjectController() async {
    _getAssignedProjectResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      AssignedProjectResponseModel response = await ProjectRepo().getAssignedProjectRepo();

      projectDataOnline = response.projectData ?? [];

      log('projectDataOnline---------->>>>>> ${projectDataOnline}');

      searchDataListOnline = projectDataOnline;

      _getAssignedProjectResponse = ApiResponse.complete(response);
    } catch (e) {
      _getAssignedProjectResponse = ApiResponse.error(message: e.toString());
      log("ProjectScreenController=ERROR=>$e");
    }
    update();
  }
}
