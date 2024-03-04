import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/View/Screen/ActivityScreen/activity_details_screen.dart';
import 'package:vj_developers_app/View/Screen/ActivityScreen/edit_activity_screen.dart';
import 'package:vj_developers_app/View/Screen/ActivityScreen/history_screen.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/home_screen.dart';
import 'package:vj_developers_app/View/Screen/FlatFloorActivityScreen/flat_activity_screen.dart';
import 'package:vj_developers_app/View/Screen/FlatFloorActivityScreen/floor_activity_screen.dart';
import 'package:vj_developers_app/View/Screen/ActivityScreen/image_capture_screen.dart';
import 'package:vj_developers_app/View/Screen/Admin/admin_dashboard_screen.dart';
import 'package:vj_developers_app/View/Screen/Admin/admin_project_details_screen.dart';
import 'package:vj_developers_app/View/Screen/AuthScreen/forgot_password_screen.dart';
import 'package:vj_developers_app/View/Screen/AuthScreen/login_screen.dart';
import 'package:vj_developers_app/View/Screen/AuthScreen/register_screen.dart';
import 'package:vj_developers_app/View/Screen/FlatFloorActivityScreen/pdf_view_screen.dart';
import 'package:vj_developers_app/View/Screen/ProjectScreen/project_checklist_screen.dart';
import 'package:vj_developers_app/View/Screen/ProjectScreen/project_details_screen.dart';
import 'package:vj_developers_app/View/Screen/IntroScreen/intro_screen.dart';
import 'package:vj_developers_app/View/Screen/IntroScreen/splash_screen.dart';
import 'package:vj_developers_app/View/Screen/TowerScreen/tower_details_screen.dart';
import 'package:vj_developers_app/View/Screen/bottom_bar.dart';

class Routes {
  static String splashScreen = "/";
  static String bottomBar = "/bottomBar";

  static String introScreen = "/introScreen";
  static String loginScreen = "/loginScreen";
  static String homeScreen = "/homeScreen";
  static String projectChecklistScreen = "/projectChecklistScreen";
  static String projectDetailsScreen = "/projectScreen";
  static String towerDetailsScreen = "/towerDetailsScreen";
  static String flatActivityScreen = "/flatActivityScreen";
  static String floorActivityScreen = "/floorActivityScreen";
  static String activityDetailsScreen = "/activityDetailsScreen";
  static String editActivityScreen = "/editActivityScreen";
  // static String imageCaptureScreen = "/imageCaptureScreen";
  static String adminDashboardScreen = "/adminDashboardScreen";
  static String adminProjectDetailsScreen = "/adminProjectDetailsScreen";
  static String forGotPasswordScreen = "/forGotPasswordScreen";
  static String registerScreen = "/registerScreen";
  static String viewPdf = "/viewPdf";
  static String historyScreen = "/historyScreen";

  static List<GetPage> routes = [
    GetPage(
      name: splashScreen,
      page: () => const SplashScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: bottomBar,
      page: () => const BottomBar(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: introScreen,
      page: () => const IntroScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: loginScreen,
      page: () => const LoginScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: homeScreen,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: projectChecklistScreen,
      page: () => const ProjectChecklistScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: projectDetailsScreen,
      page: () => const ProjectDetailsScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: towerDetailsScreen,
      page: () => const TowerDetailsScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: flatActivityScreen,
      page: () => const FlatActivityScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: floorActivityScreen,
      page: () => const FloorActivityScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
        name: activityDetailsScreen,
        page: () => const ActivityDetailsScreen(),
        transition: Transition.fadeIn),
    GetPage(
      name: editActivityScreen,
      page: () => const EditActivityScreen(),
      transition: Transition.fadeIn,
    ),

    // GetPage(
    //     name: imageCaptureScreen,
    //     page: () => ImageCaptureScreen(),
    //     transition: Transition.fadeIn),
    GetPage(
      name: adminDashboardScreen,
      page: () => const AdminDashBoardScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: adminProjectDetailsScreen,
      page: () => const AdminProjectDetailsScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: forGotPasswordScreen,
      page: () => const ForGotPasswordScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: registerScreen,
      page: () => const RegisterScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: viewPdf,
      page: () => const PdfViewScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: historyScreen,
      page: () => const HistoryScreen(),
      transition: Transition.fadeIn,
    ),
  ];
}
