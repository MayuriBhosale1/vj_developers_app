import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_checklist_by_activity_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/View/Screen/ActivityScreen/image_capture_screen.dart';
import 'package:vj_developers_app/View/Theme/app_layout.dart';

class EditActivityController extends GetxController {
  ListFloorData? floorData;
  ListFlatData? flatData;
  ListChecklistDataByAc? activityData;
  String? activityId;
  ActivityDataConstModel constData = Get.arguments;
  String? imgFile;

  @override
  void onInit() {
    getActivityFloorFlatData();
    super.onInit();
  }

  capturePhoto({
    required int index,
    required BuildContext context,
  }) async {
    final ImagePicker picker = ImagePicker();
    XFile? image = await picker
        .pickImage(imageQuality: 80, source: ImageSource.gallery)
        .then(
      (value) {
        if (value != null) {
          return Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ImageCaptureScreen(
                  image: File(value.path.toString()),
                  title: constData.flatFloorName.toString()),
            ),
          ).then(
            (value1) {
              if (value1 != true) {
                activityData!.lineData?[index].imageList.add(imgFile);
              }
              return;
            },
          );
        } else {
          return value;
        }
      },
    );
    update();
  }

  removeImage(int id, int index) {
    activityData!.lineData?[index].imageList.removeAt(id);
    update();
  }

  getActivityFloorFlatData() {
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

  /// API

  /// UPLOAD DATA

  ApiResponse _uploadDataApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get uploadDataApiResponse => _uploadDataApiResponse;

  Future<dynamic> uploadCheckListController() async {
    _uploadDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    List<Map<String, dynamic>> checkListData = [];
    List imageData = [];

    activityData?.lineData?.forEach((element) {
      imageData = [];
      for (var element1 in element.imageList) {
        if (!element1.contains('http')) {
          String base64String = '';
          File path = File(element1);
          if (path.existsSync()) {
            List<int> fileBytes = path.readAsBytesSync();
            base64String = base64Encode(fileBytes);
          }
          imageData.add(base64String);
        }
      }

      checkListData.add(
        {
          "line_id": element.lineId,
          "is_pass": element.value == "Yes" || element.value == "yes"
              ? 'yes'
              : element.value == "No" || element.value == "no"
                  ? 'no'
                  : 'nop',
          if (element.value == "No" || element.value == "no")
            "reason": element.controller.text,
          if (element.value == "No" || element.value == "no")
            "image_data": imageData,
        },
      );
    });

    Map<String, dynamic> body = {
      "activity_type_id": activityId,
      "checklist_line": checkListData,
    };

    log("vcxvcvcxvcxvcxvxvcxvxvcx${body}");
    print(body);
    try {
      SuccessDataResponseModel response =
          await ProjectRepo().updateChecklistRepo(body: body);
      _uploadDataApiResponse = ApiResponse.complete(response);

      if (response.status == "SUCCESS") {
        successSnackBar('Checklist data updated successfully');
      }
      log("_makerUploadDataApiResponse==>$response");
    } catch (e) {
      _uploadDataApiResponse = ApiResponse.error(message: e.toString());
      log("_makerUploadDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// REJECT DATA

  ApiResponse _rejectDataApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get rejectDataApiResponse => _rejectDataApiResponse;

  Future<dynamic> rejectCheckListController() async {
    _rejectDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();

    Map<String, dynamic> body = {"activity_type_id": activityId};

    try {
      SuccessDataResponseModel response =
          await ProjectRepo().rejectChecklistRepo(body: body);
      _rejectDataApiResponse = ApiResponse.complete(response);

      if (response.status == "SUCCESS") {
        successSnackBar('Checklist data rejected successfully');
      }
      log("_rejectDataApiResponse==>$response");
    } catch (e) {
      _rejectDataApiResponse = ApiResponse.error(message: e.toString());
      log("_rejectDataApiResponse=ERROR=>$e");
    }
    update();
  }
}
