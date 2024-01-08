import 'package:flutter/material.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

import '../../Constant/app_assets.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Container(
      color: backGroundColor,
      child: Scaffold(
        backgroundColor: scaffoldColor,
        appBar: AppBarWidget(
          leading: false,
          centerTitle: false,
          title: AppString.notification.boldRobotoTextStyle(fontSize: 20),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.06),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.only(top: h * 0.03, bottom: 5),
                  physics: const BouncingScrollPhysics(),
                  itemCount: 20,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.all(w * 0.026),
                      margin: EdgeInsets.only(bottom: w * 0.035),
                      decoration: BoxDecoration(
                        color: containerColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xffE6E6E6),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                            child: Container(
                              height: h * 0.047,
                              width: h * 0.047,
                              decoration: BoxDecoration(
                                color: appColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.notifications_none,
                                  color: Colors.white),
                            ),
                          ),
                          (h * 0.02).addWSpace(),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppString.dummyTitle
                                    .boldRobotoTextStyle(fontSize: 15),
                                AppString.dummyText.regularRobotoTextStyle(
                                    textOverflow: TextOverflow.ellipsis,
                                    fontSize: 13,
                                    maxLine: 2,
                                    fontColor: Colors.grey.shade500),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              (h * 0.09).addHSpace(),
            ],
          ),
        ),
      ),
    );
  }
}
