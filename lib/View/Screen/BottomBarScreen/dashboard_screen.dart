import 'package:flutter/material.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: backGroundColor,
      child: Scaffold(
        backgroundColor: scaffoldColor,
        appBar: AppBarWidget(
          leading: false,
          centerTitle: false,
          title: AppString.dashboard.boldRobotoTextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
