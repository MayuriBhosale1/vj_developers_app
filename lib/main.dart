import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await preferences.init();
  OneSignal.initialize("3dbd7654-0443-42a0-b8f1-10f0b4770d8d");

  OneSignal.Notifications.addClickListener((event) {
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
    return GetMaterialApp(
      title: 'Vilas Javdekar Developers',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: ColorScheme.fromSeed(seedColor: appColor),
      ),
      initialRoute: Routes.splashScreen,
      getPages: Routes.routes,
    );
  }
}
