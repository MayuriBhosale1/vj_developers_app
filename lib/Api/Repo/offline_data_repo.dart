import 'dart:developer';

import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_flat_activity_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_flat_activity_type_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_floor_activity_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_floor_activity_type_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_project_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_tower_data_res_model.dart';
import 'package:vj_developers_app/Api/Services/api_service.dart';
import 'package:vj_developers_app/Api/Services/base_service.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class OfflineDataRepo {
  Map<String, String> header1 = {
    'Content-Type': 'application/json',
    'Cookie': 'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
  };

  Future<dynamic> getProjectOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineProject,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineProjectDataResponseModel --- response>> $response');

    OfflineProjectDataResponseModel offlineProjectDataResponseModel =
        OfflineProjectDataResponseModel.fromJson(response);

    log('offlineProjectDataResponseModel --- response>> $response');

    return offlineProjectDataResponseModel;
  }

  Future<dynamic> getTowerOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineTower,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineTowerDataResponseModel --- response>> $response');

    OfflineTowerDataResponseModel offlineTowerDataResponseModel =
        OfflineTowerDataResponseModel.fromJson(response);

    log('offlineTowerDataResponseModel --- response>> $response');

    return offlineTowerDataResponseModel;
  }

  Future<dynamic> getFlatOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineFlat,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineFlatDataResponseModel --- response>> $response');

    OfflineFlatDataResponseModel offlineFlatDataResponseModel =
        OfflineFlatDataResponseModel.fromJson(response);

    log('offlineFlatDataResponseModel --- response>> $response');

    return offlineFlatDataResponseModel;
  }

  Future<dynamic> getFloorOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineFloor,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineFloorDataResponseModel --- response>> $response');

    OfflineFloorDataResponseModel offlineFloorDataResponseModel =
        OfflineFloorDataResponseModel.fromJson(response);

    log('offlineFloorDataResponseModel --- response>> $response');

    return offlineFloorDataResponseModel;
  }

  Future<dynamic> getFlatActivityOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineFlatActivity,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineFlatActivityDataResponseModel --- response>> $response');

    OfflineFlatActivityDataResponseModel offlineFlatActivityDataResponseModel =
        OfflineFlatActivityDataResponseModel.fromJson(response);

    log('offlineFlatActivityDataResponseModel --- response>> $response');

    return offlineFlatActivityDataResponseModel;
  }

  Future<dynamic> getFloorActivityOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineFloorActivity,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineFloorActivityDataResponseModel --- response>> $response');

    OfflineFloorActivityDataResponseModel offlineFloorActivityDataResponseModel =
        OfflineFloorActivityDataResponseModel.fromJson(response);

    log('offlineFloorActivityDataResponseModel --- response>> $response');

    return offlineFloorActivityDataResponseModel;
  }

  Future<dynamic> getFloorActivityTypeOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineFloorActivityType,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineFloorActivityTypeDataResponseModel --- response>> $response');

    OfflineFloorActivityTypeDataResponseModel offlineFloorActivityTypeDataResponseModel =
        OfflineFloorActivityTypeDataResponseModel.fromJson(response);

    log('offlineFloorActivityTypeDataResponseModel --- response>> $response');

    return offlineFloorActivityTypeDataResponseModel;
  }

  Future<dynamic> getFlatActivityTypeOffline() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineFlatActivityType,
      apiType: APIType.aPost,
      body: {"user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineFlatActivityTypeDataResponseModel --- response>> $response');

    OfflineFlatActivityTypeDataResponseModel offlineFlatActivityTypeDataResponseModel =
        OfflineFlatActivityTypeDataResponseModel.fromJson(response);

    log('offlineFlatActivityTypeDataResponseModel --- response>> $response');

    return offlineFlatActivityTypeDataResponseModel;
  }
}
