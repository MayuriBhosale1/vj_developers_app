import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
// import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart' as activityData;
import 'package:vj_developers_app/Api/ResponseModel/get_flat_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
// import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart' as activityFloorData;
// import 'package:vj_developers_app/SQL/Model/flat_activity_data_model.dart';
// import 'package:vj_developers_app/SQL/Model/flat_data_model.dart';
// import 'package:vj_developers_app/SQL/Model/floor_activity_data_model.dart';
// import 'package:vj_developers_app/SQL/Model/floor_data_model.dart';
import 'package:vj_developers_app/SQL/sqflite_database_helper.dart';

class FlatFloorActivityController extends GetxController {
  final searchController = TextEditingController();
  GetFlatDataResponseModel? flatActivityRes;
  GetFloorDataResponseModel? floorActivityRes;
  bool loading = false;
  final dbHelper = DatabaseHelper();
  List<ListFlatData> listOfActivityData = [];
  List<ListFlatData> searchListOfActivityData = [];
  List<ListFloorData> listOfFloorActivityData = [];
  List<ListFloorData> searchListFloorOfActivityData = [];
  int flatDataLength = 0;
  int floorDataLength = 0;
  bool load = false;

  setFlatDataLength(bool isFirst) async {
    if (!isFirst) {
      load = true;
      update();
      await Future.delayed(const Duration(seconds: 1));
    }

    if (flatDataLength > searchListOfActivityData.length) {
      flatDataLength = searchListOfActivityData.length;
    } else if (flatDataLength + 20 > searchListOfActivityData.length) {
      flatDataLength = searchListOfActivityData.length;
    } else {
      flatDataLength += 20;
    }
    load = false;
    update();
  }

  // fetchFlatActivityData({String? flatId}) async {
  //   loading = true;
  //   update();
  //
  //   final fetchFlatData = await dbHelper.getSingleDataFromTable(
  //       tableName: 'FlatData', id: int.parse(flatId.toString()), where: 'flatId');
  //   FlatDataModel flatDataModel = FlatDataModel.fromJson(fetchFlatData!);
  //
  //   final fetchFlatActivityData = await dbHelper.getDataFromTable(
  //       tableName: 'FlatActivity', where: "flatId", id: int.parse(flatId.toString()));
  //
  //   List<FlatActivityDataModel> flatActivityData =
  //       List<FlatActivityDataModel>.from(fetchFlatActivityData.map((x) => FlatActivityDataModel.fromJson(x)));
  //
  //   for (var element in flatActivityData) {
  //     ListFlatData data = ListFlatData(
  //       activityId: element.id,
  //       desc: element.description,
  //       writeDate: DateTime.parse(element.writeDate.toString()),
  //       name: element.name,
  //     );
  //     listOfActivityData.add(data);
  //   }
  //
  //   searchListOfActivityData = listOfActivityData;
  //
  //   activityData.ActivityData finalData = activityData.ActivityData(
  //       listFlatData: listOfActivityData, flatName: flatDataModel.flatName, flatId: flatDataModel.flatId);
  //   flatActivityRes = GetFlatDataResponseModel(activityData: finalData);
  //   setFlatDataLength(true);
  //   loading = false;
  //   update();
  // }

  searchActivity() {
    flatDataLength = 0;
    update();
    if (searchController.text.isNotEmpty) {
      searchListOfActivityData = [];
      for (var element in listOfActivityData) {
        if (element.name.toString().toLowerCase().contains(searchController.text.toString().toLowerCase())) {
          searchListOfActivityData.add(element);
        }
      }
    } else {
      searchListOfActivityData = listOfActivityData;
    }
    setFlatDataLength(true);
    update();
  }

  /// FLAT ACTIVITY API

  ApiResponse _getFlatApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getFlatApiResponse => _getFlatApiResponse;

  Future<dynamic> getFlatController({Map<String, dynamic>? body}) async {
    _getFlatApiResponse = ApiResponse.loading(message: 'Loading');
    listOfActivityData = [];
    searchListOfActivityData = [];

    update();
    try {
      flatActivityRes = await ProjectRepo().getFlatRepo(body: body);
      _getFlatApiResponse = ApiResponse.complete(flatActivityRes);

      listOfActivityData = flatActivityRes?.activityData?.listFlatData ?? [];
      searchListOfActivityData = listOfActivityData;
      setFlatDataLength(true);
      log("_getFlatApiResponse==>$flatActivityRes");
    } catch (e) {
      _getFlatApiResponse = ApiResponse.error(message: e.toString());
      log("_getFlatApiResponse=ERROR=>$e");
    }
    update();
  }

  setFloorDataLength(bool isFirst) async {
    if (!isFirst) {
      load = true;
      update();
      await Future.delayed(const Duration(seconds: 1));
    }

    if (floorDataLength > searchListFloorOfActivityData.length) {
      floorDataLength = searchListFloorOfActivityData.length;
    } else if (floorDataLength + 20 > searchListFloorOfActivityData.length) {
      floorDataLength = searchListFloorOfActivityData.length;
    } else {
      floorDataLength += 20;
    }
    load = false;
    update();
  }

  // fetchFloorActivityData({String? floorId}) async {
  //   loading = true;
  //   update();
  //
  //   final fetchFoorData = await dbHelper.getSingleDataFromTable(
  //       tableName: 'FloorData', id: int.parse(floorId.toString()), where: 'floorId');
  //   FloorDataModel floorDataModel = FloorDataModel.fromJson(fetchFoorData!);
  //
  //   final fetchFloorActivityData = await dbHelper.getDataFromTable(
  //       tableName: 'FloorActivity', where: "floorId", id: int.parse(floorId.toString()));
  //
  //   List<FloorActivityDataModel> floorActivityData = List<FloorActivityDataModel>.from(
  //       fetchFloorActivityData.map((x) => FloorActivityDataModel.fromJson(x)));
  //
  //   for (var element in floorActivityData) {
  //     ListFloorData data = ListFloorData(
  //       activityId: element.id,
  //       desc: element.description,
  //       writeDate: DateTime.parse(element.writeDate.toString()),
  //       name: element.name,
  //     );
  //     listOfFloorActivityData.add(data);
  //   }
  //
  //   searchListFloorOfActivityData = listOfFloorActivityData;
  //
  //   activityFloorData.ActivityData finalData = activityFloorData.ActivityData(
  //       listFloorData: listOfFloorActivityData,
  //       floorName: floorDataModel.floorName,
  //       floorId: floorDataModel.floorId);
  //   floorActivityRes = GetFloorDataResponseModel(activityData: finalData);
  //   setFloorDataLength(true);
  //   loading = false;
  //   update();
  // }

  searchFloorActivity() {
    floorDataLength = 0;
    if (searchController.text.isNotEmpty) {
      searchListFloorOfActivityData = [];
      for (var element in listOfFloorActivityData) {
        if (element.name.toString().toLowerCase().contains(searchController.text.toString().toLowerCase())) {
          searchListFloorOfActivityData.add(element);
        }
      }
    } else {
      searchListFloorOfActivityData = listOfFloorActivityData;
    }
    setFloorDataLength(true);
    update();
  }

  ///  FLOOR ACTIVITY API

  ApiResponse _getFloorApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getFloorApiResponse => _getFloorApiResponse;

  Future<dynamic> getFloorController({Map<String, dynamic>? body}) async {
    _getFloorApiResponse = ApiResponse.loading(message: 'Loading');
    listOfFloorActivityData = [];
    searchListFloorOfActivityData = [];
    update();
    try {
      floorActivityRes = await ProjectRepo().getFloorRepo(body: body);
      _getFloorApiResponse = ApiResponse.complete(floorActivityRes);

      listOfFloorActivityData = floorActivityRes?.activityData?.listFloorData ?? [];
      searchListFloorOfActivityData = listOfFloorActivityData;
      setFloorDataLength(true);
      log("_getFlatFlorApiResponse==>$floorActivityRes");
    } catch (e) {
      _getFloorApiResponse = ApiResponse.error(message: e.toString());
      log("_getFlatFlorApiResponse=ERROR=>$e");
    }
    update();
  }

  /// REPLICATE ACTIVITY

  ApiResponse _getReplicateActivityApiResponse = ApiResponse.initial(message: 'Initialization');

  ApiResponse get getReplicateActivityApiResponse => _getReplicateActivityApiResponse;

  Future<dynamic> getReplicateActivityController({Map<String, dynamic>? body}) async {
    _getReplicateActivityApiResponse = ApiResponse.loading(message: 'Loading');

    update();
    try {
      SuccessDataResponseModel successDataResponseModel =
          await ProjectRepo().duplicateActivityRepo(body: body);
      _getReplicateActivityApiResponse = ApiResponse.complete(successDataResponseModel);

      log("successDataResponseModel==>$successDataResponseModel");
    } catch (e) {
      _getReplicateActivityApiResponse = ApiResponse.error(message: e.toString());
      log("successDataResponseModel=ERROR=>$e");
    }
    update();
  }
}
