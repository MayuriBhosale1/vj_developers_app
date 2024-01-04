import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';

showAppSnackBar(
  String tittle,
) {
  return Get.showSnackbar(GetSnackBar(
      messageText: Text(
        tittle,
        style: const TextStyle(color: Colors.white),
      ),
      borderRadius: 0,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      shouldIconPulse: false,
      icon: Container(
        height: 25,
        width: 25,
        decoration:
            const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: const Center(
          child: Icon(
            Icons.close_rounded,
            color: appColor,
          ),
        ),
      ),
      backgroundColor: appColor,
      duration: const Duration(seconds: 3)));
}

showERRORSnackBar(
  String tittle,
) {
  return Get.showSnackbar(GetSnackBar(
      messageText: Text(
        tittle,
        style: const TextStyle(color: Colors.white),
      ),
      borderRadius: 0,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      shouldIconPulse: false,
      icon: Container(
        height: 25,
        width: 25,
        decoration:
            const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
        child: const Center(
          child: Icon(
            Icons.close_rounded,
            color: Colors.white,
          ),
        ),
      ),
      backgroundColor: redColor,
      duration: const Duration(seconds: 3)));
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
