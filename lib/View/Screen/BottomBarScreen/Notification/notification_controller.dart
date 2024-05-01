import 'dart:developer';

import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/notification_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/notification_res_model.dart';

class NotificationController extends GetxController {
  /// GET NOTIFICATION

  ApiResponse _getNotificationApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get getNotificationApiResponse => _getNotificationApiResponse;

  Future<dynamic> getNotificationController() async {
    _getNotificationApiResponse = ApiResponse.loading(message: 'Loading');
    update();
    try {
      NotificationResModel response =
          await NotificationRepo().getNotificationRepo();
      _getNotificationApiResponse = ApiResponse.complete(response);

      log("_getNotificationApiResponse==>$response");
    } catch (e) {
      _getNotificationApiResponse = ApiResponse.error(message: e.toString());
      log("_getNotificationApiResponse=ERROR=>$e");
    }
    update();
  }
}
