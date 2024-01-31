import 'dart:developer';

import 'package:vj_developers_app/Api/ResponseModel/login_response_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/register_response_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/Api/Services/api_service.dart';

import '../Services/base_service.dart';

class AuthRepo {
  Map<String, String> header = {
    'Content-Type': 'application/json',
  };

  var headers = {
    'Content-Type': 'application/json',
    'Cookie': 'Cookie_1=value; session_id=359eb373e07457b700aae01de94132091f21a336'
  };

  /// LOGIN REPO

  Future<dynamic> loginRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.loginAPI,
      apiType: APIType.aPost,
      body: body,
      header: headers,
    );

    log('loginResponseModel----123----response>> $response');

    LoginResponseModel loginResponseModel = LoginResponseModel.fromJson(response);

    log('loginResponseModel --- response>> $loginResponseModel');

    return loginResponseModel;
  }

  /// REGISTER REPO

  Future<dynamic> registerRepo({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.registerAPI,
      apiType: APIType.aPost,
      body: body,
      header: header,
    );

    log('registerResponseModel --- response>> $response');

    RegisterResponseModel registerResponseModel = RegisterResponseModel.fromJson(response);

    log('registerResponseModel --- response>> $response');

    return registerResponseModel;
  }

  /// ONE SIGNAL NOTIFICATION

  Future<dynamic> sendOneSignalData({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.oneSignal,
      apiType: APIType.aPost,
      body: body,
      header: header,
    );

    log('response --- response>> $response');

    SuccessDataResponseModel successDataResponseModel = SuccessDataResponseModel.fromJson(response);

    log('successDataResponseModel --- response>> $successDataResponseModel');

    return successDataResponseModel;
  }

  // /// LOG OUT
  //
  // Future logOut() async {
  //   var response = await APIService().getResponse(
  //     url: ApiRouts.logOutAPI,
  //     apiType: APIType.aPost,
  //     body: {},
  //     header: header,
  //   );
  //   log('logout --- response>> $response');
  // }
}
