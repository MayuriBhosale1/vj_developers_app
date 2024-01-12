import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';

successSnackBar(
  String title,
  String message,
) {
  return Get.showSnackbar(
    GetSnackBar(
      titleText: Text(
        title.toString(),
        style: const TextStyle(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
      ),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      borderRadius: 8,
      backgroundColor: Colors.blueGrey,
      messageText: Text(
        message,
        style: const TextStyle(
            color: Colors.white, fontSize: 13, fontWeight: FontWeight.w400),
      ),
      borderWidth: 2,
      borderColor: Colors.white,
      duration: const Duration(seconds: 2),
      barBlur: 10,
    ),
  );
}

errorSnackBar(
  String title,
  String error,
) {
  return Get.showSnackbar(
    GetSnackBar(
      titleText: Text(
        title.toString(),
        style: const TextStyle(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
      ),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      borderRadius: 8,
      backgroundColor: Colors.red,
      messageText: Text(
        error,
        style: const TextStyle(
            color: Colors.white, fontSize: 13, fontWeight: FontWeight.w400),
      ),
      borderWidth: 2,
      borderColor: Colors.white,
      duration: const Duration(seconds: 2),
      barBlur: 10,
    ),
  );
}

showCircular() {
  return Center(
    child: Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        border: Border.all(color: appColor, width: 0.5),
        color: Colors.black,
        borderRadius: BorderRadius.circular(5),
      ),
      child: const Center(
        child: SpinKitSpinningLines(
          color: Colors.white,
          size: 25,
        ),
      ),
    ),
  );
}
