import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_screen_res_model.dart';
import 'package:vj_developers_app/SQL/sqflite_database_helper.dart';
import 'package:vj_developers_app/View/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Controller/offline_data_controller.dart';

class HomeScreenController extends GetxController {
  final searchController = TextEditingController();
  List<ProjectDetails> projectData = [];
  List<ProjectDetails> searchDataList = [];
  bool sync = false;
  final dbHelper = DatabaseHelper();
  OfflineDataController offlineDataController =
      Get.put(OfflineDataController());
  bool loading = false;

  NetworkController networkController = Get.put(NetworkController());

  // fetchSqlData() async {
  //   var data = await dbHelper.fetchData(projectName: "ProjectData");
  //   List<ProjectDataModel> temp = List<ProjectDataModel>.from(data.map((x) => ProjectDataModel.fromJson(x)));
  //
  //   List<ProjectDetails> projectDetails = [];
  //
  //   for (var element in temp) {
  //     ProjectDetails data = ProjectDetails(
  //       projectId: element.id,
  //       image: element.projectImage,
  //       name: element.projectName,
  //     );
  //     projectDetails.add(data);
  //   }
  //   projectData.addAll(projectDetails);
  //   searchDataList = projectData;
  //
  //   loading = false;
  //   update();
  // }

  updateSync(value) {
    sync = value;
    update();
  }

  getData() async {
    // loading = true;
    // update();
    // networkController.checkConnectivity().then((value) async {
    //   if (networkController.isResult == false) {
    //     await offlineDataController.getProjectController();
    //     await fetchSqlData();
    //     await offlineDataController.getTowerController();
    //     await offlineDataController.getFlatController();
    //     await offlineDataController.getFloorController();
    //     await offlineDataController.getFlatActivityController();
    //     await offlineDataController.getFloorActivityController();
    //   } else {
    //     fetchSqlData();
    //   }
    // });
    // update();

    await getAssignedProjectController();
  }

  searchData() {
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
    update();
  }

  /// API

  ApiResponse _getAssignedProjectResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getAssignedProjectResponse => _getAssignedProjectResponse;

  Future<dynamic> getAssignedProjectController() async {
    if (projectData.isNotEmpty && searchDataList.isNotEmpty) {
      return;
    }
    _getAssignedProjectResponse = ApiResponse.loading(message: 'Loading');

    update();
    projectData = [];
    searchDataList = [];
    try {
      AssignedProjectResponseModel response =
          await ProjectRepo().getAssignedProjectRepo();
      projectData = response.projectData!;
      searchDataList = projectData;
      _getAssignedProjectResponse = ApiResponse.complete(response);
    } catch (e) {
      _getAssignedProjectResponse = ApiResponse.error(message: e.toString());
      log("ProjectScreenController=ERROR=>$e");
    }
    update();
  }
}
