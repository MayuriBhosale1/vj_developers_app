import 'dart:convert';

import 'package:get/get.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

import '../../../../Api/ResponseModel/login_response_model.dart';

class ProfileScreenController extends GetxController {
  @override
  void onInit() {
    getProfileData();
    super.onInit();
  }

  LoginResponseModel? profileData;
  getProfileData() {
    String data = preferences.getString(SharedPreference.userLoginData) ?? "";
    profileData = LoginResponseModel.fromJson(jsonDecode(data));
  }
}
