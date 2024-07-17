import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/notification_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/notification_res_model.dart';

class NotificationController extends GetxController {
  /// GET NOTIFICATION
  List<NotificationData> notificationData = [];
  List<NotificationData> searchNotificationData = [];
  List<NotificationData> notificationFilterData = [];

  final searchController = TextEditingController();

  int selectInspection = 0;
  int selectStatus = 0;

  /// SELECTION Inspections

  selectInspections(int index) {
    selectInspection = index;
    update();
  }

  /// SELECTION Status
  selectInspectionStatus(int index) {
    selectStatus = index;
    update();
  }

  /// CLEAR FILTER
  clearFilter() {
    selectInspection = 0;
    selectStatus = 0;
    searchController.clear();
    notificationFilterData = [];
    searchNotificationData = notificationData;
    update();
  }

  /// APPLY FILTER
  applyFilter() {
    searchNotificationData = [];
    notificationFilterData = [];
    searchController.clear();
    for (var element in notificationData) {
      if (element.detailLine
          .toString()
          .toLowerCase()
          .contains(selectInspection == 1 ? "mi" : 'wi')) {
        searchNotificationData.add(element);
        notificationFilterData.add(element);
      }
    }
    update();
    Get.back();
  }

  ApiResponse _getNotificationApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getNotificationApiResponse => _getNotificationApiResponse;

  Future<dynamic> getNotificationController() async {
    notificationData = [];
    searchNotificationData = [];
    _getNotificationApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      NotificationResModel response =
          await NotificationRepo().getNotificationRepo();
      _getNotificationApiResponse = ApiResponse.complete(response);
      notificationData = response.notificationData!;
      searchNotificationData = notificationData;
      log("_getNotificationApiResponse==>$response");
    } catch (e) {
      _getNotificationApiResponse = ApiResponse.error(message: e.toString());
      log("_getNotificationApiResponse=ERROR=>$e");
    }
    update();
  }

  searchData() {
    if (searchController.text.isNotEmpty) {
      searchNotificationData = [];
      if (notificationFilterData.isEmpty) {
        for (var element in notificationData) {
          if (element.seq_no
              .toString()
              .toLowerCase()
              .contains(searchController.text.toString().toLowerCase())) {
            searchNotificationData.add(element);
          }
        }
      } else {
        for (var element in notificationFilterData) {
          if (element.seq_no
              .toString()
              .toLowerCase()
              .contains(searchController.text.toString().toLowerCase())) {
            searchNotificationData.add(element);
          }
        }
      }
    } else {
      searchNotificationData = notificationData;
    }
    update();
  }
}
