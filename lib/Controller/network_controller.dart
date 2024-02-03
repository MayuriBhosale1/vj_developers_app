import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/Controller/edit_activity_controller.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class NetworkController extends GetxController {
  bool isResult = false;
  late ConnectivityResult result;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> connectivitySubscription;

  void changeBool(bool value) {
    isResult = value;
    update();
  }

  void changeResult(var value) {
    result = value;
    update();
  }

  Future<void> initConnectivity() async {
    late ConnectivityResult result;
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      log('Couldn\'t check connectivity status', error: e);
      return;
    }
    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    changeResult(result);
    log("ConnectivityResult.none----${ConnectivityResult.none}");

    if (result == ConnectivityResult.none) {
      log("RESULT----HELLO$result");
      changeBool(true);
      log("ISRESULT----$isResult");
    } else {
      changeBool(false);
    }

/*if (isResult == false) {
      String rowData = preferences.getString(SharedPreference.checkPointData).toString();
      if (rowData.isNotEmpty) {
        DataModelOffline dataModelOffline = DataModelOffline.fromJson(jsonDecode(rowData));

        for (var element in dataModelOffline.storeData) {
          log('HELLLOOOOOOOOOOOOO');

          List<Map<String, dynamic>> checkListData = [];
          List imageData = [];

          element.checkListData?.forEach((element) {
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
                if (element.value == "No" || element.value == "no") "reason": element.controller.text,
                if (element.value == "No" || element.value == "no") "image_data": imageData,
              },
            );
          });

          Map<String, dynamic> body1 = {
            "user_id": element.userId,
            "activity_type_id": element.activityTypeId,
            "checklist_line": checkListData,
          };

          SuccessDataResponseModel response = await ProjectRepo().updateChecklistRepo(body: body1);

          log('response---------->>>>>> $response');
          log('response.message---------->>>>>> ${response.message}');
          log('response.status---------->>>>>> ${response.status}');
        }
      }
    }*/
  }

  Future<void> checkConnectivity() async {
    await initConnectivity().then((value) async {
      connectivitySubscription = _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
      log("ISRESULT---$isResult");
    });
  }
}
