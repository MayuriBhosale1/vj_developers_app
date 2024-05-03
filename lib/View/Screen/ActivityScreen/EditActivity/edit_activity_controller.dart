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
import 'package:vj_developers_app/Api/ResponseModel/get_checkpoint_details_by_activity_type_id.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Screen/ActivityScreen/EditActivity/image_capture_screen.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';

class EditActivityController extends GetxController {
  ListFloorData? floorData;
  ListFlatData? flatData;
  ListChecklistDataByAc? activityData;
  String? activityId;
  ActivityDataConstModel? constData;

  String screen = Get.arguments["screen"];
  String isNetwork = Get.arguments["network"] ?? "";
  String? imgFile;
  String status = '';
  bool isEdit = false;
  bool imageSaver = false;
  int userId = int.parse(preferences.getString(SharedPreference.userId) ?? "0");

  List<History> history = [];

  loader(bool value) {
    imageSaver = value;
    update();
  }

  @override
  void onInit() {
    getActivityFloorFlatData();
    super.onInit();
  }

  bool isNotification = false;

  getActivityFloorFlatData() async {
    if (screen == "activity") {
      constData = Get.arguments["model"];

      activityId = constData?.activityId.toString();
      activityData = constData?.activityData;
      changeStatus();
      if (constData?.floorFlatData.runtimeType.toString() == "ListFloorData") {
        floorData = constData?.floorFlatData;
      } else {
        flatData = constData?.floorFlatData;
      }
    } else {
      isNotification = true;
      update();

      int id = int.parse(Get.arguments["activity_type_id"].toString());
      getCheckpointDataController(id).then(
        (value) {
          if (getCheckpointDataApiResponse.status == Status.COMPLETE) {
            GetCheckPointDetailsByActivityTypeId res =
                getCheckpointDataApiResponse.data;
            activityData = res.activityData;

            status = activityData?.activityStatus == "draft"
                ? 'maker'
                : activityData?.activityStatus == "submit"
                    ? 'checker'
                    : 'approver';

            if (preferences.getString(SharedPreference.userType) == status) {
              isEdit = true;
            } else {
              isEdit = false;
            }

            isNotification = false;
            update();
          } else if (getCheckpointDataApiResponse.status == Status.ERROR) {
            isNotification = false;
            update();
          }
        },
      );
    }
    update();
  }

  changeStatus() {
    status = activityData?.activityStatus == "draft"
        ? 'maker'
        : activityData?.activityStatus == "submit"
            ? 'checker'
            : 'approver';

    if (preferences.getString(SharedPreference.userType) == status) {
      isEdit = true;
    } else {
      isEdit = false;
    }

    update();
  }

  capturePhoto({required int index, required BuildContext context}) async {
    final ImagePicker picker = ImagePicker();
    XFile? image = await picker
        .pickImage(imageQuality: 15, source: ImageSource.camera)
        .then(
      (value) {
        if (value != null) {
          return Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ImageCaptureScreen(
                  image: File(value.path.toString()),
                  title: (constData?.flatFloorName ?? "").toString()),
            ),
          ).then(
            (value1) {
              if (value1 != true) {
                activityData?.lineData?[index].imageList.add(imgFile);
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

  Future<dynamic> uploadCheckListController({required String isDraft}) async {
    if (activityData?.lineData?.any((element) =>
            element.controller.text.isEmpty &&
            (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field",
          "Please enter description for 'No' selected checkpoints");
      log('Hello description validation');
    } else if (activityData?.lineData?.any((element) =>
            element.imageList.isEmpty &&
            (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field",
          "Please enter at least one image for 'No' selected checkpoints");
    } else {
      _uploadDataApiResponse = ApiResponse.loading(message: 'Loading');
      update();
      List<Map<String, dynamic>> checkListData = [];

      activityData?.lineData?.forEach((element) {
        element.imageData = [];
        for (var element1 in element.imageList) {
          if (!element1.contains('http://')) {
            String base64String = '';
            File path = File(element1);
            if (path.existsSync()) {
              List<int> fileBytes = path.readAsBytesSync();

              base64String = base64Encode(fileBytes);
            }
            element.imageData.add(base64String);
          }
        }

        checkListData.add(
          {
            "line_id": element.lineId,
            "is_pass": element.value.toLowerCase() == "yes"
                ? 'yes'
                : element.value.toLowerCase() == "no"
                    ? 'no'
                    : 'nop',
            if (element.value.toLowerCase() == "no")
              "reason": element.controller.text,
            if (element.value.toLowerCase() == "yes" &&
                element.controller.text.isNotEmpty)
              "reason": element.controller.text,
            if (element.value.toLowerCase() == "no")
              "image_data": element.imageData,
            if (element.value.toLowerCase() == "yes" &&
                element.imageData.isNotEmpty)
              "image_data": element.imageData,
          },
        );
      });

      Map<String, dynamic> body = {
        "user_id": userId,
        "is_draft": isDraft,
        "activity_type_id": activityData?.activityTypeId,
        "checklist_line": checkListData,
        "overall_remarks": activityData?.controller.text.toString().trim(),
      };

      try {
        SuccessDataResponseModel response =
            await ProjectRepo().updateChecklistRepo(body: body);
        _uploadDataApiResponse = ApiResponse.complete(response);

        if (response.status == "SUCCESS" || response.status == "Maker") {
          Get.back();
          await Future.delayed(const Duration(milliseconds: 500));
          successSnackBar(
              "Success",
              isDraft == "yes"
                  ? 'Checklist data saved successfully'
                  : 'Checklist data updated successfully');
        }
        log("_makerUploadDataApiResponse==>$response");
      } catch (e) {
        _uploadDataApiResponse = ApiResponse.error(message: e.toString());
        log("_makerUploadDataApiResponse=ERROR=>$e");
      }
      update();
    }
  }

  /// REJECT DATA

  ApiResponse _rejectDataApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get rejectDataApiResponse => _rejectDataApiResponse;

  Future<dynamic> rejectCheckListController() async {
    if (activityData?.lineData?.any((element) =>
            element.controller.text.isEmpty &&
            (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field",
          "Please enter description for 'No' selected checkpoints");
      log('Hello description validation');
    } else if (activityData?.lineData?.any((element) =>
            element.imageList.isEmpty &&
            (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field",
          "Please enter at least one image for 'No' selected checkpoints");
    } else {
      _rejectDataApiResponse = ApiResponse.loading(message: 'Loading');
      update();

      List<Map<String, dynamic>> checkListData = [];

      activityData?.lineData?.forEach((element) {
        element.imageData = [];

        for (var element1 in element.imageList) {
          if (!element1.contains('http')) {
            String base64String = '';
            File path = File(element1);
            if (path.existsSync()) {
              List<int> fileBytes = path.readAsBytesSync();
              base64String = base64Encode(fileBytes);
            }
            element.imageData.add(base64String);
          }
        }

        checkListData.add(
          {
            "line_id": element.lineId,
            "is_pass": element.value.toLowerCase() == "yes"
                ? 'yes'
                : element.value.toLowerCase() == "no"
                    ? 'no'
                    : 'nop',
            if (element.value.toLowerCase() == "no")
              "reason": element.controller.text,
            if (element.value.toLowerCase() == "yes" &&
                element.controller.text.isNotEmpty)
              "reason": element.controller.text,
            if (element.value.toLowerCase() == "no")
              "image_data": element.imageData,
            if (element.value.toLowerCase() == "yes" &&
                element.imageData.isNotEmpty)
              "image_data": element.imageData,
          },
        );
      });

      Map<String, dynamic> body = {
        "user_id": userId,
        "activity_type_id": activityData?.activityTypeId,
        "checklist_line": checkListData,
        "overall_remarks": activityData?.controller.text.toString().trim(),
      };

      try {
        SuccessDataResponseModel response =
            await ProjectRepo().rejectChecklistRepo(body: body);
        _rejectDataApiResponse = ApiResponse.complete(response);

        if (response.status == "SUCCESS") {
          Get.back();
          await Future.delayed(const Duration(milliseconds: 500));
          successSnackBar("Success", 'Checklist data rejected successfully');
        }
        log("_rejectDataApiResponse==>$response");
      } catch (e) {
        _rejectDataApiResponse = ApiResponse.error(message: e.toString());
        log("_rejectDataApiResponse=ERROR=>$e");
      }
      update();
    }
  }

  /// GET CHECKPOINT DARA BY ACTIVITY TYPE ID

  ApiResponse _getCheckpointDataApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getCheckpointDataApiResponse => _getCheckpointDataApiResponse;

  Future<dynamic> getCheckpointDataController(int id) async {
    _getCheckpointDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();

    Map<String, dynamic> body = {"id": id};

    try {
      GetCheckPointDetailsByActivityTypeId response =
          await ProjectRepo().getChecklistByActivityTypeId(body: body);
      _getCheckpointDataApiResponse = ApiResponse.complete(response);

      log("_getCheckpointDataApiResponse==>$response");
    } catch (e) {
      _getCheckpointDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getCheckpointDataApiResponse=ERROR=>$e");
    }
    update();
  }

  saveData() async {
    if (activityData?.lineData?.any((element) =>
            element.controller.text.isEmpty &&
            (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field",
          "Please enter description for 'No' selected checkpoints");
      log('Hello description validation');
    } else if (activityData?.lineData?.any((element) =>
            element.imageList.isEmpty &&
            (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field",
          "Please enter at least one image for 'No' selected checkpoints");
    } else {
      List<Map<String, dynamic>> checkListData = [];

      activityData?.lineData?.forEach((element) {
        element.imageData = [];
        for (var element1 in element.imageList) {
          if (!element1.contains('http://')) {
            String base64String = '';
            File path = File(element1);
            if (path.existsSync()) {
              List<int> fileBytes = path.readAsBytesSync();

              base64String = base64Encode(fileBytes);
            }
            element.imageData.add(base64String);
          }
        }

        checkListData.add(
          {
            "line_id": element.lineId,
            "name": element.name,
            "is_pass": element.value.toLowerCase() == "yes"
                ? 'yes'
                : element.value.toLowerCase() == "no"
                    ? 'no'
                    : 'nop',
            if (element.value.toLowerCase() == "no")
              "reason": element.controller.text,
            if (element.value.toLowerCase() == "yes" &&
                element.controller.text.isNotEmpty)
              "reason": element.controller.text,
            if (element.value.toLowerCase() == "no")
              "image_data": element.imageData,
            if (element.value.toLowerCase() == "yes" &&
                element.imageData.isNotEmpty)
              "image_data": element.imageData,
          },
        );
      });

      log('checkListData==========>>>>>$checkListData');

      Map<String, dynamic> body = {
        "user_id": userId,
        "is_draft": "no",
        "activity_type_id": activityData?.activityTypeId,
        "checklist_line": checkListData,
        "overall_remarks": activityData?.controller.text.toString().trim(),
      };

      log('body==========>>>>>$body');

      String resData =
          preferences.getString(SharedPreference.activityData).toString();
      var data = jsonDecode(resData);
      List<ChecklistData> tempData =
          List<ChecklistData>.from(data.map((x) => ChecklistData.fromJson(x)));
      log('tempData=====<<:D:>>=====>>>>>$tempData');

      int tempIndex1 = tempData.indexWhere(
          (element) => element.activityId.toString() == constData?.activityId);

      int? tempIndex2 = tempData[tempIndex1].listChecklistData?.indexWhere(
          (e) =>
              e.activityTypeId.toString() ==
              activityData?.activityTypeId.toString());
      log('tempData[tempIndex1].listChecklistData==========>>>>>${jsonEncode(tempData[tempIndex1].listChecklistData?[tempIndex2!].lineData)}');
      log('data==========>>>>>$data');
      tempData[tempIndex1].listChecklistData?[tempIndex2!].lineData =
          List<LineData>.from(
        data.map(
          (x) => LineData.fromJson(x as Map<String, dynamic>),
        ),
      );

      log('::::----->>>>>>>>>==========>>>>>${jsonEncode(tempData[tempIndex1].listChecklistData?[tempIndex2!].lineData)}');

      // tempData[0].listChecklistData?[0].lineData =
      // tempData.removeWhere(
      // (e) => e.activityId.toString() == constData?.activityId.toString());
      // preferences.putString(
      // SharedPreference.activityData, jsonEncode(tempData));
    }
  }
}
