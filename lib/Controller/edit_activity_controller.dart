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
import 'package:vj_developers_app/Api/ResponseModel/offline_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Screen/ActivityScreen/image_capture_screen.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';

class EditActivityController extends GetxController {
  NetworkController networkController = Get.put(NetworkController());
  ListFloorData? floorData;
  ListFlatData? flatData;
  ListChecklistDataByAc? activityData;
  String? activityId;
  ActivityDataConstModel? constData;
  OfflineActivityDetail? data;
  String screen = Get.arguments["screen"];
  String? imgFile;
  String status = '';
  bool isEdit = false;
  bool imageSaver = false;
  int userId = int.parse(preferences.getString(SharedPreference.userId) ?? "0");
  OfflineTypeDetail? offlineTypeDetail;
  DataModelOffline dataModelOffline = DataModelOffline(storeData: []);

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

  getActivityFloorFlatData() {
    if (screen == "activity") {
      constData = Get.arguments["model"];
      data = Get.arguments["data"];
      if (networkController.isResult == false) {
        activityId = constData?.activityId.toString();
        activityData = constData?.activityData;
        changeStatus();
        if (constData?.floorFlatData.runtimeType.toString() == "ListFloorData") {
          floorData = constData?.floorFlatData;
        } else {
          flatData = constData?.floorFlatData;
        }
      }
      setOfflineData();
    } else {
      isNotification = true;
      update();

      int id = int.parse(Get.arguments["activity_type_id"].toString());
      getCheckpointDataController(id).then(
        (value) {
          if (getCheckpointDataApiResponse.status == Status.COMPLETE) {
            GetCheckPointDetailsByActivityTypeId res = getCheckpointDataApiResponse.data;
            activityData = res.activityData;
            changeStatus();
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

  void setOfflineData() {
    String rowData = preferences.getString(SharedPreference.checkPointData).toString();

    log('rowData---------->>>>>> ${rowData}');

    if (rowData.isNotEmpty && networkController.isResult == true) {
      dataModelOffline = DataModelOffline.fromJson(jsonDecode(rowData));

      log('dataModelOffline---------->>>>>> $dataModelOffline');

      log(' constData?.activityId---------->>>>>> ${constData?.activityId}');

      for (var element in dataModelOffline.storeData) {
        if (element.activityTypeId.toString() == constData?.activityId) {
          print('HELLO');

          offlineTypeDetail?.activityStatus = element.activityStatus;
          offlineDataChangeStatus();
          offlineTypeDetail?.id = element.id;
          offlineTypeDetail?.activityProcess = element.activityProcess;
          offlineTypeDetail?.name = element.name;

          log('element.checkListData---------->>>>>> ${element.checkListData}');

          List<OfflineCheckTemplate> checkTemplates = [];

          element.checkListData?.forEach((data) {
            checkTemplates.add(OfflineCheckTemplate(
                controller: data.controller,
                imageList: data.imageList,
                id: data.lineId,
                isPass: data.value,
                reason: data.reason));
          });

          log('offlineTypeDetail---------->>>>>> $offlineTypeDetail');

          // for (var i = 0; i < element.checkListData!.length; i++) {
          //   offlineTypeDetail?.checkTemplates?[i].id = element.checkListData![i].lineId;
          //   offlineTypeDetail?.checkTemplates?[i].controller = element.checkListData![i].controller;
          //   offlineTypeDetail?.checkTemplates?[i].isPass = element.checkListData![i].value;
          //   offlineTypeDetail?.checkTemplates?[i].reason = element.checkListData?[i].reason;
          // }
        } else {
          data?.typeDetails?.forEach(
            (element) {
              if (element.first.id.toString() == constData?.activityId.toString()) {
                offlineTypeDetail = element.first;
                offlineDataChangeStatus();
              }
            },
          );
        }
      }
    } else {
      data?.typeDetails?.forEach(
        (element) {
          if (element.first.id.toString() == constData?.activityId.toString()) {
            offlineTypeDetail = element.first;
            offlineDataChangeStatus();
          }
        },
      );
    }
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
    // update();
  }

  offlineDataChangeStatus() {
    status = offlineTypeDetail?.activityStatus == "draft"
        ? 'maker'
        : offlineTypeDetail?.activityStatus == "submit"
            ? 'checker'
            : 'approver';

    if (preferences.getString(SharedPreference.userType) == status) {
      isEdit = true;
    } else {
      isEdit = false;
    }
    // update();
  }

  capturePhoto({
    required int index,
    required BuildContext context,
  }) async {
    final ImagePicker picker = ImagePicker();
    XFile? image = await picker.pickImage(imageQuality: 80, source: ImageSource.camera).then(
      (value) {
        if (value != null) {
          return Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ImageCaptureScreen(
                  image: File(value.path.toString()), title: (constData?.flatFloorName ?? "").toString()),
            ),
          ).then(
            (value1) {
              if (value1 != true) {
                if (networkController.isResult == true) {
                  offlineTypeDetail?.checkTemplates?[index].imageList.add(imgFile);
                } else {
                  activityData?.lineData?[index].imageList.add(imgFile);
                }
              }
              return;
            },
          );
        } else {
          return value;
        }
      },
    );

    log('image---------->>>>>> $image');

    update();
  }

  removeImage(int id, int index) {
    activityData!.lineData?[index].imageList.removeAt(id);
    update();
  }

  changeDropDownValue(int index, ListChecklistDataByAc activityData, String newValue) {
    activityData.lineData?[index].value = newValue;
    update();
  }

  changeOfflineDropDownValue(int index, String newValue) {
    offlineTypeDetail?.checkTemplates?[index].isPass = newValue;
    update();
  }

  removeOfflineImage(int id, int index) {
    offlineTypeDetail?.checkTemplates?[index].imageList.removeAt(id);
    update();
  }

  /// API

  /// UPLOAD DATA

  ApiResponse _uploadDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get uploadDataApiResponse => _uploadDataApiResponse;

  Future<dynamic> uploadCheckListController() async {
    if (activityData?.lineData?.any((element) =>
            element.controller.text.isEmpty && (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field", "Please enter description for 'No' selected checkpoints");
      log('Hello description validation');
    } else if (activityData?.lineData?.any(
            (element) => element.imageList.isEmpty && (element.value == "No" || element.value == "no")) ==
        true) {
      errorSnackBar("Required Field", "Please enter at least one image for 'No' selected checkpoints");
    } else {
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
            "is_pass": element.value.toLowerCase() == "yes"
                ? 'yes'
                : element.value.toLowerCase() == "no"
                    ? 'no'
                    : 'nop',
            if (element.value.toLowerCase() == "no") "reason": element.controller.text,
            if (element.value.toLowerCase() == "no") "image_data": imageData,
          },
        );
      });

      Map<String, dynamic> body = {
        "user_id": userId,
        "activity_type_id": activityData?.activityTypeId,
        "checklist_line": checkListData,
      };

      log('body----------- $body');

      try {
        SuccessDataResponseModel response = await ProjectRepo().updateChecklistRepo(body: body);
        _uploadDataApiResponse = ApiResponse.complete(response);

        if (response.status == "SUCCESS" || response.status == "Maker") {
          Get.back();
          await Future.delayed(const Duration(milliseconds: 500));
          successSnackBar("Success", 'Checklist data updated successfully');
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

  ApiResponse _rejectDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get rejectDataApiResponse => _rejectDataApiResponse;

  Future<dynamic> rejectCheckListController() async {
    _rejectDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();

    Map<String, dynamic> body = {"user_id": userId, "activity_type_id": activityData?.activityTypeId};

    try {
      SuccessDataResponseModel response = await ProjectRepo().rejectChecklistRepo(body: body);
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

  /// REJECT DATA

  ApiResponse _getCheckpointDataApiResponse = ApiResponse.initial(message: 'Initialization');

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

  addOfflineData() async {
    if (offlineTypeDetail?.checkTemplates?.any((element) =>
            element.controller.text.isEmpty && (element.isPass == "No" || element.isPass == "no")) ==
        true) {
      errorSnackBar("Required Field", "Please enter description for 'No' selected checkpoints");
      log('Hello description validation');
    } else if (offlineTypeDetail?.checkTemplates?.any(
            (element) => element.imageList.isEmpty && (element.isPass == "No" || element.isPass == "no")) ==
        true) {
      errorSnackBar("Required Field", "Please enter at least one image for 'No' selected checkpoints");
    } else {
      String rowData = preferences.getString(SharedPreference.checkPointData).toString();

      if (rowData.isNotEmpty) {
        dataModelOffline = DataModelOffline.fromJson(jsonDecode(rowData));
      }

      List<Map<String, dynamic>> checkListData = [];
      List imageData = [];

      offlineTypeDetail?.checkTemplates?.forEach((element) {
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
            "line_id": element.id,
            "is_pass": element.isPass.toString().toLowerCase() == "yes"
                ? 'yes'
                : element.isPass.toString().toLowerCase() == "no"
                    ? 'no'
                    : 'nop',
            if (element.isPass.toString().toLowerCase() == "no") "reason": element.controller.text,
            if (element.isPass.toString().toLowerCase() == "no") "image_data": imageData,
          },
        );
      });

      String status = (preferences.getString(SharedPreference.userType) == "maker" &&
              offlineTypeDetail?.activityStatus ==
                  "draft" /*||
              offlineTypeDetail?.activityStatus == "checker_reject"*/
          )
          ? "submit"
          : (preferences.getString(SharedPreference.userType) == "maker" &&
                  offlineTypeDetail?.activityStatus ==
                      "submit" /*||
                  offlineTypeDetail?.activityStatus == "approver_reject"*/
              )
              ? "checked"
              : "approver";

      Map<String, dynamic> body = {
        "user_id": userId,
        "activity_type_id": offlineTypeDetail?.activityId,
        "checklist_line": checkListData,
        "activity_type_progress": offlineTypeDetail?.activityProcess,
        "id": offlineTypeDetail?.id,
        "activity_status": status,
        "name": offlineTypeDetail?.name,
      };

      dataModelOffline.storeData
          .removeWhere((element) => element.activityTypeId == offlineTypeDetail?.activityId);

      dataModelOffline.storeData.add(StoreData.fromJson(body));

      preferences.putString(SharedPreference.checkPointData, jsonEncode(dataModelOffline));

      Get.back();
      await Future.delayed(const Duration(milliseconds: 500));
      setOfflineData();
      successSnackBar(
          "Data saved", "Checklist data saved but please sync data when you have internet connection!");
    }

    update();
  }
}
