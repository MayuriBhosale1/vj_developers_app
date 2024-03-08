import 'dart:developer';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_details_res_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';

class ProjectCheckListController extends GetxController {
  String projectId = Get.arguments;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  getData() async {
    await projectDetailsController();
    update();
  }

  /// API

  ApiResponse _projectDetailsResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get projectDetailsResponse => _projectDetailsResponse;

  Future<dynamic> projectDetailsController() async {
    _projectDetailsResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      ProjectDetailsResponseModel response =
          await ProjectRepo().projectDetailsRepo(body: {"project_id": projectId});
      _projectDetailsResponse = ApiResponse.complete(response);

      log("_projectDetailsResponse==>$response");
    } catch (e) {
      _projectDetailsResponse = ApiResponse.error(message: e.toString());
      log("_projectDetailsResponse=ERROR=>$e");
    }
    update();
  }
}
