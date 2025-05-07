import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/View/Constant/no_internet.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/Notification/notification_controller.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/Widgets/search_filter_row.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  NotificationController notificationController =
      Get.put(NotificationController());
  NetworkController networkController = Get.put(NetworkController());

  @override
  void initState() {
    super.initState();
    getNotificationData();
  }

  Future<void> getNotificationData() async {
    networkController.checkConnectivity().then((value) async {
      if (networkController.isResult == false) {
        await notificationController.getNotificationController();
      }
    });
  }

  @override
  void dispose() {
    notificationController.clearFilter();
    super.dispose();
  }

  List<dynamic> getUniqueNotifications(List<dynamic> notifications) {
    Set<String> seenSeqNumbers = {};
    return notifications.where((notification) {
      if (seenSeqNumbers.contains(notification.seq_no)) {
        return false;
      } else {
        seenSeqNumbers.add(notification.seq_no);
        return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    log("********SharedPreference.userId***${preferences.getString(SharedPreference.userId)}");
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return GetBuilder<NetworkController>(
      builder: (netController) {
        return Container(
          color: backGroundColor,
          child: Scaffold(
            backgroundColor: const Color(0xffFDFDFD),
            appBar: AppBarWidget(
              leading: false,
              centerTitle: false,
              title: AppString.notification.boldRobotoTextStyle(fontSize: 20),
            ),
            body: netController.isResult == true
                ? NoInternetWidget(
                    h: h,
                    w: w,
                    onPressed: () {
                      getNotificationData();
                    },
                  ).paddingOnly(bottom: h * 0.178)
                : Padding(
                    padding: EdgeInsets.symmetric(horizontal: w * 0.05),
                    child: GetBuilder<NotificationController>(
                      builder: (controller) {
                        if (controller.getNotificationApiResponse.status ==
                            Status.LOADING) {
                          return showCircular();
                        } else if (controller
                                .getNotificationApiResponse.status ==
                            Status.COMPLETE) {
                          List<dynamic> uniqueNotifications =
                              getUniqueNotifications(
                                  controller.searchNotificationData);

                          return Column(
                            children: [
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(vertical: h * 0.02),
                                child: SearchAndFilterRow(
                                  type: TextInputType.text,
                                  onChanged: (p0) {
                                    controller.searchData();
                                  },
                                  controller: controller.searchController,
                                  hintText: "Search sequence no..",
                                  onTap: () {
                                    Get.toNamed(
                                        Routes.notificationFilterScreen);
                                  },
                                ),
                              ),
                              Expanded(
                                  child: controller
                                          .searchNotificationData.isEmpty
                                      ? const Center(
                                          child: Text('No Notification!'))
                                      : RefreshIndicator(
                                          onRefresh: () async {
                                            await getNotificationData();
                                          },
                                          child
                                          :
                                           ListView.builder(
                                            padding: EdgeInsets.zero
                                                .copyWith(bottom: h * 0.12),
                                            physics:
                                                const BouncingScrollPhysics(),
                                            itemCount:
                                                uniqueNotifications.length,
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              var notification =
                                                  uniqueNotifications[index];
                                              return GestureDetector(
                                                onTap: () async {
                                                  if (notification
                                                      .redirectId!.isNotEmpty) {
                                                    if (notification.detailLine
                                                            ?.toLowerCase() ==
                                                        "mi") {
                                                      Get.toNamed(
                                                          Routes
                                                              .updateMaterialInspectionScreen,
                                                          arguments: {
                                                            "screen":
                                                                "notification",
                                                            "id": notification
                                                                .redirectId
                                                          });
                                                    } else {
                                                      await Get.toNamed(
                                                        Routes
                                                            .editActivityScreen,
                                                        arguments: {
                                                          "screen":
                                                              "notification",
                                                          "activity_type_id":
                                                              notification
                                                                  .redirectId
                                                        },
                                                      );
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  padding:
                                                      EdgeInsets.all(w * 0.02),
                                                  margin: EdgeInsets.only(
                                                      bottom: w * 0.038),
                                                  decoration: BoxDecoration(
                                                    color: containerColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    border: Border.all(
                                                      color: const Color(
                                                          0xffE6E6E6),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Center(
                                                        child: Container(
                                                          height: h * 0.047,
                                                          width: h * 0.047,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: appColor,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: const Icon(
                                                              Icons
                                                                  .notifications_none,
                                                              color:
                                                                  Colors.white),
                                                        ),
                                                      ),
                                                      (h * 0.01).addWSpace(),
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            "${notification.title}".regularRobotoTextStyle(
                                                                textOverflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                fontSize: 14,
                                                                maxLine: 5,
                                                                fontColor: Colors
                                                                    .grey
                                                                    .shade700),
                                                            "Sequence Number : ${notification.seq_no}"
                                                                .regularRobotoTextStyle(
                                                                    fontSize:
                                                                        14,
                                                                    fontColor: Colors
                                                                        .grey
                                                                        .shade700)
                                                          ],
                                                        ),
                                                      ),
                                                      (h * 0.005).addWSpace(),
                                                      Builder(
                                                        builder: (context) {
                                                          String formattedDateTime = DateFormat(
                                                                  'dd MMM, hh:mm a')
                                                              .format(DateTime
                                                                      .parse(
                                                                          "${notification.notificationDt}")
                                                                  .add(const Duration(
                                                                      hours: 5,
                                                                      minutes:
                                                                          30)));

                                                          return Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    bottom: h *
                                                                        0.025),
                                                            child: formattedDateTime
                                                                .toString()
                                                                .boldRobotoTextStyle(
                                                                    fontSize:
                                                                        10,
                                                                    fontColor:
                                                                        appColor),
                                                          );
                                                        },
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        )),
                            ],
                          );
                        } else if (controller
                                .getNotificationApiResponse.status ==
                            Status.ERROR) {
                          return const Center(
                            child: Text('Server Error'),
                          );
                        } else {
                          return const SizedBox();
                        }
                      },
                    ),
                  ),
          ),
        );
      },
    );
  }
}































































































/// OLD CODE
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:vj_developers_app/Api/Apis/api_response.dart';
// import 'package:vj_developers_app/View/Constant/no_internet.dart';
// import 'package:vj_developers_app/View/Controller/network_controller.dart';
// import 'package:vj_developers_app/View/Screen/BottomBarScreen/Notification/notification_controller.dart';
// import 'package:vj_developers_app/View/Constant/app_color.dart';
// import 'package:vj_developers_app/View/Constant/app_string.dart';
// import 'package:vj_developers_app/View/Utils/app_layout.dart';
// import 'package:vj_developers_app/View/Utils/app_routes.dart';
// import 'package:vj_developers_app/View/Widgets/app_bar.dart';
// import 'package:vj_developers_app/View/Widgets/search_filter_row.dart';
// import 'package:vj_developers_app/View/utils/extension.dart';
//
// class NotificationScreen extends StatefulWidget {
//   const NotificationScreen({super.key});
//
//   @override
//   State<NotificationScreen> createState() => _NotificationScreenState();
// }
//
// class _NotificationScreenState extends State<NotificationScreen> {
//   NotificationController notificationController =
//       Get.put(NotificationController());
//   NetworkController networkController = Get.put(NetworkController());
//
//   @override
//   void initState() {
//     getNotificationData();
//     super.initState();
//   }
//
//   getNotificationData() async {
//     networkController.checkConnectivity().then((value) async {
//       if (networkController.isResult == false) {
//         await notificationController.getNotificationController();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final h = MediaQuery.of(context).size.height;
//     final w = MediaQuery.of(context).size.width;
//     return GetBuilder<NetworkController>(builder: (netController) {
//       return Container(
//         color: backGroundColor,
//         child: Scaffold(
//           backgroundColor: const Color(0xffFDFDFD),
//           appBar: AppBarWidget(
//             leading: false,
//             centerTitle: false,
//             title: AppString.notification.boldRobotoTextStyle(fontSize: 20),
//           ),
//           body: netController.isResult == true
//               ? NoInternetWidget(
//                   h: h,
//                   w: w,
//                   onPressed: () {
//                     getNotificationData();
//                   },
//                 ).paddingOnly(bottom: h * 0.178)
//               : Padding(
//                   padding: EdgeInsets.symmetric(horizontal: w * 0.05),
//                   child: GetBuilder<NotificationController>(
//                     builder: (controller) {
//                       if (controller.getNotificationApiResponse.status ==
//                           Status.LOADING) {
//                         return showCircular();
//                       } else if (controller.getNotificationApiResponse.status ==
//                           Status.COMPLETE) {
//                         return Column(
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.symmetric(vertical: h * 0.02),
//                               child: SearchAndFilterRow(
//                                   type: TextInputType.text,
//                                   onChanged: (p0) {
//                                     controller.searchData();
//                                   },
//                                   isFilter: false,
//                                   controller: controller.searchController,
//                                   hintText: "Search sequence no.."),
//                             ),
//                             Expanded(
//                               child: controller.searchNotificationData.isEmpty
//                                   ? const Center(
//                                       child: Text('No Notification!'),
//                                     ).paddingOnly(bottom: h * 0.15)
//                                   : ListView.builder(
//                                       padding: EdgeInsets.zero
//                                           .copyWith(bottom: h * 0.12),
//                                       physics: const BouncingScrollPhysics(),
//                                       itemCount: controller
//                                           .searchNotificationData.length,
//                                       shrinkWrap: true,
//                                       itemBuilder: (context, index) {
//                                         return GestureDetector(
//                                           onTap: () async {
//                                             if (controller
//                                                 .searchNotificationData[index]
//                                                 .redirectId!
//                                                 .isNotEmpty) {
//                                               if (controller
//                                                       .searchNotificationData[
//                                                           index]
//                                                       .detailLine
//                                                       ?.toLowerCase() ==
//                                                   "mi") {
//                                                 Get.toNamed(
//                                                     Routes
//                                                         .updateMaterialInspectionScreen,
//                                                     arguments: {
//                                                       "screen": "notification",
//                                                       "id": controller
//                                                           .searchNotificationData[
//                                                               index]
//                                                           .redirectId
//                                                     });
//                                               } else {
//                                                 await Get.toNamed(
//                                                   Routes.editActivityScreen,
//                                                   arguments: {
//                                                     "screen": "notification",
//                                                     "activity_type_id": controller
//                                                         .searchNotificationData[
//                                                             index]
//                                                         .redirectId
//                                                   },
//                                                 );
//                                               }
//                                             }
//                                           },
//                                           child: Container(
//                                             padding: EdgeInsets.all(w * 0.02),
//                                             margin: EdgeInsets.only(
//                                                 bottom: w * 0.038),
//                                             decoration: BoxDecoration(
//                                               color: containerColor,
//                                               borderRadius:
//                                                   BorderRadius.circular(10),
//                                               border: Border.all(
//                                                 color: const Color(0xffE6E6E6),
//                                               ),
//                                             ),
//                                             child: Row(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 Center(
//                                                   child: Container(
//                                                     height: h * 0.047,
//                                                     width: h * 0.047,
//                                                     decoration: BoxDecoration(
//                                                       color: appColor,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               10),
//                                                     ),
//                                                     child: const Icon(
//                                                         Icons
//                                                             .notifications_none,
//                                                         color: Colors.white),
//                                                   ),
//                                                 ),
//                                                 (h * 0.01).addWSpace(),
//                                                 Expanded(
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       "${controller.searchNotificationData[index].title}"
//                                                           .regularRobotoTextStyle(
//                                                               textOverflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                               fontSize: 14,
//                                                               maxLine: 5,
//                                                               fontColor: Colors
//                                                                   .grey
//                                                                   .shade700),
//                                                       "Sequence Number : ${controller.searchNotificationData[index].seq_no}"
//                                                           .regularRobotoTextStyle(
//                                                               fontSize: 14,
//                                                               fontColor: Colors
//                                                                   .grey
//                                                                   .shade700)
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 (h * 0.005).addWSpace(),
//                                                 Builder(builder: (context) {
//                                                   String formattedDateTime =
//                                                       DateFormat(
//                                                               'dd MMM, hh:mm a')
//                                                           .format(DateTime.parse(
//                                                                   "${controller.searchNotificationData[index].notificationDt}")
//                                                               .add(
//                                                                   const Duration(
//                                                                       hours: 5,
//                                                                       minutes:
//                                                                           30)));
//
//                                                   return Padding(
//                                                     padding: EdgeInsets.only(
//                                                         bottom: h * 0.025),
//                                                     child: formattedDateTime
//                                                         .toString()
//                                                         .boldRobotoTextStyle(
//                                                             fontSize: 10,
//                                                             fontColor:
//                                                                 appColor),
//                                                   );
//                                                 })
//                                               ],
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                     ),
//                             ),
//                           ],
//                         );
//                       } else if (controller.getNotificationApiResponse.status ==
//                           Status.ERROR) {
//                         return const Center(
//                           child: Text('Server Error'),
//                         );
//                       } else {
//                         return const SizedBox();
//                       }
//                     },
//                   ),
//                 ),
//         ),
//       );
//     });
//   }
// }
