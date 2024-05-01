import 'dart:developer';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/offline_data_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_flat_activity_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_flat_activity_type_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_floor_activity_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_floor_activity_type_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_project_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/Offline/offline_tower_data_res_model.dart';
import 'package:vj_developers_app/SQL/sqflite_database_helper.dart';

class OfflineDataController extends GetxController {
  final dbHelper = DatabaseHelper();

  /// GET PROJECTS

  ApiResponse _getOfflineProjectDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineProjectDataApiResponse => _getOfflineProjectDataApiResponse;

  Future<dynamic> getProjectController() async {
    _getOfflineProjectDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineProjectDataResponseModel response = await OfflineDataRepo().getProjectOffline();
      _getOfflineProjectDataApiResponse = ApiResponse.complete(response);
      await dbHelper.deleteAllData('ProjectData');
      await dbHelper.deleteAllData('DetailsLine');
      OfflineProjectDataResponseModel responseProjectData = response;
      responseProjectData.projectData?.forEach((element) async {
        ProjectData projectData = ProjectData(
            id: element.id ?? 0, projectName: '${element.name}', projectImage: '${element.image}');
        await dbHelper.insertProjectDetails(projectData);

        element.detailsLine?.forEach((element1) async {
          DetailsLine scope = DetailsLine(
              id: element1.id ?? 0,
              detailsLineName: '${element1.name}',
              detailsLineImage: '${element1.image}',
              projectId: '${element.id}');
          await dbHelper.insertDetailsLine(scope);
        });
      });
    } catch (e) {
      _getOfflineProjectDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineProjectDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// GET TOWER

  ApiResponse _getOfflineTowerDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineTowerDataApiResponse => _getOfflineTowerDataApiResponse;

  Future<dynamic> getTowerController() async {
    _getOfflineTowerDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineTowerDataResponseModel response = await OfflineDataRepo().getTowerOffline();
      _getOfflineTowerDataApiResponse = ApiResponse.complete(response);
      await dbHelper.deleteAllData('Towerdata');
      OfflineTowerDataResponseModel towerDataResponseModel = response;
      towerDataResponseModel.towerData?.forEach((element) async {
        TowerData towerInsert = TowerData(
            towerId: element.id ?? 0,
            projectId: element.projectId ?? 0,
            detailsLineId: element.detailsLineIds ?? 0,
            towerName: "${element.name}");
        await dbHelper.insertTowerdata(towerInsert);
      });
    } catch (e) {
      _getOfflineTowerDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineTowerDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// GET FLAT

  ApiResponse _getOfflineFlatDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineFlatDataApiResponse => _getOfflineFlatDataApiResponse;

  Future<dynamic> getFlatController() async {
    _getOfflineFlatDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineFlatDataResponseModel response = await OfflineDataRepo().getFlatOffline();
      _getOfflineFlatDataApiResponse = ApiResponse.complete(response);
      await dbHelper.deleteAllData('FlatData');
      OfflineFlatDataResponseModel flatDataResponseModel = response;
      flatDataResponseModel.flatData?.forEach((element) async {
        FlatData flatData = FlatData(
          flatId: element.id ?? 0,
          towerId: "${element.towerId}",
          projectId: "${element.projectId}",
          detailsLineId: "${element.detailsLineIds}",
          flatName: "${element.name}",
        );
        await dbHelper.insertFlatdata(flatData);
      });
    } catch (e) {
      _getOfflineFlatDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineFlatDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// GET FLOOR

  ApiResponse _getOfflineFloorDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineFloorDataApiResponse => _getOfflineFloorDataApiResponse;

  Future<dynamic> getFloorController() async {
    _getOfflineFloorDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineFloorDataResponseModel response = await OfflineDataRepo().getFloorOffline();
      _getOfflineFloorDataApiResponse = ApiResponse.complete(response);
      await dbHelper.deleteAllData('FloorData');
      OfflineFloorDataResponseModel floorDataResponseModel = response;
      floorDataResponseModel.floorData?.forEach((element) async {
        FloorData floorData = FloorData(
          floorId: element.id ?? 0,
          towerId: element.towerId ?? 0,
          projectId: element.projectId ?? 0,
          detailsLineId: element.detailsLineIds ?? 0,
          floorName: "${element.name}",
        );

        await dbHelper.insertFloordata(floorData);
      });
    } catch (e) {
      _getOfflineFloorDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineFloorDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// GET FLAT ACTIVITY

  ApiResponse _getOfflineFlatActivityDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineFlatActivityDataApiResponse => _getOfflineFlatActivityDataApiResponse;

  Future<dynamic> getFlatActivityController() async {
    _getOfflineFlatActivityDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineFlatActivityDataResponseModel response = await OfflineDataRepo().getFlatActivityOffline();
      _getOfflineFlatActivityDataApiResponse = ApiResponse.complete(response);
      await dbHelper.deleteAllData('FlatActivity');
      response.activityData?.forEach((element) async {
        FlatActivity flatActivity = FlatActivity(
            id: element.id ?? 0,
            name: "${element.name}",
            projectId: "${element.projectId}",
            towerId: "${element.towerId}",
            flatId: "${element.flatId}",
            description: "${element.description}",
            writeDate: "${element.writeDate}",
            detailsLineIds: "${element.detailsLineIds}");
        await dbHelper.insertFlatActivity(flatActivity);
      });
    } catch (e) {
      _getOfflineFlatActivityDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineFlatActivityDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// GET FLOOR ACTIVITY

  ApiResponse _getOfflineFloorActivityDataApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineFloorActivityDataApiResponse => _getOfflineFloorActivityDataApiResponse;

  Future<dynamic> getFloorActivityController() async {
    _getOfflineFloorActivityDataApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineFloorActivityDataResponseModel response = await OfflineDataRepo().getFloorActivityOffline();
      _getOfflineFloorActivityDataApiResponse = ApiResponse.complete(response);
      await dbHelper.deleteAllData('FloorActivity');
      response.activityData?.forEach((element) async {
        FloorActivity floorActivity = FloorActivity(
            id: element.id ?? 0,
            name: "${element.name}",
            projectId: "${element.projectId}",
            towerId: "${element.towerId}",
            floorId: "${element.floorId}",
            description: "${element.description}",
            writeDate: "${element.writeDate}",
            detailsLineIds: "${element.detailsLineIds}");
        await dbHelper.insertFloorActivity(floorActivity);
      });
    } catch (e) {
      _getOfflineFloorActivityDataApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineFloorActivityDataApiResponse=ERROR=>$e");
    }
    update();
  }

  /// GET FLOOR ACTIVITY TYPE

  ApiResponse _getOfflineFloorActivityTypeApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineFloorActivityTypeApiResponse => _getOfflineFloorActivityTypeApiResponse;

  Future<dynamic> getFloorActivityTypeController() async {
    _getOfflineFloorActivityTypeApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineFloorActivityTypeDataResponseModel response =
          await OfflineDataRepo().getFloorActivityTypeOffline();
      _getOfflineFloorActivityTypeApiResponse = ApiResponse.complete(response);

      await dbHelper.deleteAllData('FloorActivityType');
      response.floorsActivityData?.forEach((element) async {
        FloorActivityType floorActivityType = FloorActivityType(
          id: element.id ?? 0,
          name: "${element.name}",
          activityId: "${element.activityId}",
          projectId: "${element.projectId}",
          towerId: "${element.towerId}",
          floorId: "${element.floorId}",
          writeDate: "${element.writeDate}",
          status: "${element.status}",
          progress: "${element.progress}",
          overallRemarks: "${element.overallRemarks}",
          detailsLineIds: "${element.detailsLineIds}",
        );
        await dbHelper.insertFloorActivityType(floorActivityType);
      });
    } catch (e) {
      _getOfflineFloorActivityTypeApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineFloorActivityTypeApiResponse=ERROR=>$e");
    }
    update();
  }

  /// GET FLAT ACTIVITY TYPE

  ApiResponse _getOfflineFlatActivityTypeApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getOfflineFlatActivityTypeApiResponse => _getOfflineFlatActivityTypeApiResponse;

  Future<dynamic> getFlatActivityTypeController() async {
    _getOfflineFlatActivityTypeApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      OfflineFlatActivityTypeDataResponseModel response =
          await OfflineDataRepo().getFlatActivityTypeOffline();
      _getOfflineFlatActivityTypeApiResponse = ApiResponse.complete(response);

      await dbHelper.deleteAllData('FlatActivityType');
      response.flatsActivityData?.forEach((element) async {
        FlatActivityType flatActivityType = FlatActivityType(
          id: element.id ?? 0,
          name: "${element.name}",
          activityId: "${element.activityId}",
          projectId: "${element.projectId}",
          towerId: "${element.towerId}",
          flatId: "${element.flatId}",
          writeDate: "${element.writeDate}",
          status: "${element.status}",
          progress: "${element.progress}",
          overallRemarks: "${element.overallRemarks}",
          detailsLineIds: "${element.detailsLineIds}",
        );
        await dbHelper.insertFlatActivityType(flatActivityType);
      });
    } catch (e) {
      _getOfflineFlatActivityTypeApiResponse = ApiResponse.error(message: e.toString());
      log("_getOfflineFlatActivityTypeApiResponse=ERROR=>$e");
    }
    update();
  }
}
