import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_checklist_by_activity_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/View/Theme/app_layout.dart';

class EditActivityController extends GetxController {
  ListFloorData? floorData;
  ListFlatData? flatData;
  ListChecklistDataByAc? activityData;
  String? activityId;
  ActivityDataConstModel constData = Get.arguments;

  @override
  void onInit() {
    getActivityFloorFlatData();
    super.onInit();
  }

  capturePhoto({required int index}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      imageQuality: 80,
      source: ImageSource.gallery,
    );
    activityData!.lineData?[index].imageList.add(image!.path);
    update();
  }

  removeImage(int id, int index) {
    activityData!.lineData?[index].imageList.removeAt(id);
    update();
  }

  getActivityFloorFlatData() async {
    activityId = constData.activityId.toString();
    activityData = constData.activityData;
    if (constData.floorFlatData.runtimeType.toString() == "ListFloorData") {
      floorData = constData.floorFlatData;
    } else {
      flatData = constData.floorFlatData;
    }
    update();
  }

  changeDropDownValue(
      int index, ListChecklistDataByAc activityData, String newValue) {
    activityData.lineData?[index].value = newValue;
    update();
  }

  ApiResponse _makerUploadDataApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get makerUploadDataApiResponse => _makerUploadDataApiResponse;

  /// API

  Future uploadCheckListController() async {
    _makerUploadDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    List<Map<String, dynamic>> checkListData = [];
    // List<Map<String, dynamic>> imageData = [];
    List imageData = [];

    activityData?.lineData?.forEach((element) {
      imageData = [];
      for (var element1 in element.imageList) {
        String base64String = '';
        File path = File(element1);
        if (path.existsSync()) {
          List<int> fileBytes = path.readAsBytesSync();
          base64String = base64Encode(fileBytes);
        }
        // imageData.add({"image_binary": base64String});
        imageData.add(base64String);
      }

      checkListData.add(
        {
          "line_id": element.lineId,
          "is_pass": element.value == "Yes" || element.value == "yes"
              ? 'yes'
              : element.value == "No"
                  ? 'no'
                  : 'nop',
          if (element.value == "No") "reason": element.controller.text,
          if (element.value == "No") "image_data": imageData,
        },
      );
    });

    Map<String, dynamic> body = {
      "activity_type_id": activityId,
      "checklist_line": checkListData,
    };

    try {
      SuccessDataResponseModel response =
          await ProjectRepo().updateChecklistRepo(body: body);
      _makerUploadDataApiResponse = ApiResponse.complete(response);

      if (response.status == "SUCCESS") {
        showAppSnackBar('Checklist data updated successfully');
      }
      log("_makerUploadDataApiResponse==>$response");
    } catch (e) {
      _makerUploadDataApiResponse = ApiResponse.error(message: e.toString());
      log("_makerUploadDataApiResponse=ERROR=>$e");
    }
    update();
  }
}
