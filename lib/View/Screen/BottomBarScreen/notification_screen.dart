import 'package:flutter/material.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: backGroundColor,
      child: Scaffold(
        backgroundColor: scaffoldColor,
        appBar: AppBarWidget(
          leading: false,
          centerTitle: false,
          title: AppString.notification.boldRobotoTextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
