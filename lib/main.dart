import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/responsive.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Screen/MaterialInspectionScreen/material_inspection_screen_controller.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await preferences.init();
  OneSignal.initialize("3dbd7654-0443-42a0-b8f1-10f0b4770d8d");
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  OneSignal.Notifications.addClickListener((event) {
    // Get.to(() => const HomeScreen());
    log("NOTIFICATION :::::::::: ${event.notification}");
    log("TITLE :::::::::: ${event.notification.title}");
    log("BODY :::::::::: ${event.notification.body}");
  });

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(Responsive.isDesktop(context)
              ? 1.6
              : Responsive.isTablet(context)
                  ? 1.7
                  : 1.1)),
      child: GetMaterialApp(
        title: 'Vilas Javdekar Developers',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
          colorScheme: ColorScheme.fromSeed(seedColor: appColor),
        ),
        initialBinding: BaseBinding(),
        initialRoute: Routes.splashScreen,
        getPages: Routes.routes,
      ),
    );
  }
}

class BaseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MaterialInspectionScreenController(), fenix: true);
  }
}
