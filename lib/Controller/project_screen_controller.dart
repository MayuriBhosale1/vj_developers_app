import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_screen_res_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';

class ProjectScreenController extends GetxController {
  final searchController = TextEditingController();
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
    await getAssignedProjectController();

    update();
  }

  searchData() {
    if (searchController.text.isNotEmpty) {
      searchDataListOnline = [];
      for (var element in projectDataOnline) {
        if (element.name.toString().toLowerCase().contains(searchController.text.toString().toLowerCase())) {
          searchDataListOnline.add(element);
        }
      }
    } else {
      searchDataListOnline = projectDataOnline;
    }

    update();
  }

  /// API

  ApiResponse _getAssignedProjectResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getAssignedProjectResponse => _getAssignedProjectResponse;

  Future<dynamic> getAssignedProjectController() async {
    _getAssignedProjectResponse = ApiResponse.loading(message: 'Loading');

    update();
    projectDataOnline = [];
    searchDataListOnline = [];
    try {
      AssignedProjectResponseModel response = await ProjectRepo().getAssignedProjectRepo();

      projectDataOnline = response.projectData!;

      searchDataListOnline = projectDataOnline;

      _getAssignedProjectResponse = ApiResponse.complete(response);
    } catch (e) {
      _getAssignedProjectResponse = ApiResponse.error(message: e.toString());
      log("ProjectScreenController=ERROR=>$e");
    }
    update();
  }
}
