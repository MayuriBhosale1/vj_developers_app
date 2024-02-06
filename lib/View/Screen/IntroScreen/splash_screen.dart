import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Controller/project_screen_controller.dart';
import 'package:vj_developers_app/View/Constant/app_assets.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Screen/bottom_bar.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/Widgets/bottom_bar.dart';
import 'package:vj_developers_app/View/Widgets/search_filter_row.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  _onInit() {
    Future.delayed(const Duration(seconds: 3), () {
      if (preferences.getString(SharedPreference.isLogin) == "true") {
        Get.offAllNamed(Routes.bottomBar);
      } else {
        Get.offAllNamed(Routes.introScreen);
      }
    });
  }

  @override
  void initState() {
    _onInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backGroundColor,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: backGroundColor,
          body: Center(
            child: assetImage(AppAssets.appLogo,
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.height * 0.15),
          ),
        ),
      ),
    );
  }
}
