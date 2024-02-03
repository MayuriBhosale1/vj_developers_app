import 'dart:developer';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_tower_checklist_data_model.dart';
import 'package:vj_developers_app/Api/Services/api_service.dart';
import 'package:vj_developers_app/Api/Services/base_service.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class OfflineDataRepo {
  Map<String, String> header1 = {
    'Content-Type': 'application/json',
    'Cookie': 'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
  };

  /// GET OFFLINE PROJECT DETAILS ::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> offlineGetAllProjectRepo() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineGetAllProject,
      apiType: APIType.aPost,
      body: {"id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineGetAllProjectData --- response>> $response');

    OfflineGetAllProjectData offlineGetAllProjectData = OfflineGetAllProjectData.fromJson(response);

    log('offlineGetAllProjectData --- response>> $response');

    return offlineGetAllProjectData;
  }

  /// GET OFFLINE PROJECT CHECKLIST DETAILS :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> offlineGetAllProjectChecklistRepo() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineGetAllProjectTowerChecklist,
      apiType: APIType.aPost,
      body: {"id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineGetAllProjectChecklistData --- response>> $response');

    OfflineGetAllProjectChecklistData offlineGetAllProjectChecklistData =
        OfflineGetAllProjectChecklistData.fromJson(response);

    log('offlineGetAllProjectChecklistData --- response>> $response');

    return offlineGetAllProjectChecklistData;
  }

  /// GET OFFLINE PROJECT FLAT FLOOR DETAILS :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> offlineGetAllProjectFlatFloorRepo() async {
    var response = await APIService().getResponse(
      url: ApiRouts.offlineGetAllProjectFlatFloor,
      apiType: APIType.aPost,
      body: {"id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")},
      header: header1,
    );

    log('offlineGetAllProjectFlatFloorData --- response>> $response');

    OfflineGetAllProjectFlatFloorData offlineGetAllProjectFlatFloorData =
        OfflineGetAllProjectFlatFloorData.fromJson(response);

    log('offlineGetAllProjectFlatFloorData --- response>> $response');

    return offlineGetAllProjectFlatFloorData;
  }
}
