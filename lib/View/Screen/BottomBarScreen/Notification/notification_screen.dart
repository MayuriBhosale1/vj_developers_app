import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/HomeInspection/site_visits_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/HomeInspection/offline_hqi_flate_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/HomeInspection/offline_save_site_visit_res_model.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/no_internet.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/Notification/notification_controller.dart';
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
                                          child: ListView.builder(
                                            padding: EdgeInsets.zero
                                                .copyWith(bottom: h * 0.12),
                                            physics:
                                                const AlwaysScrollableScrollPhysics(),
                                            itemCount:
                                                uniqueNotifications.length,
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              var notification =
                                                  uniqueNotifications[index];
                                              return GestureDetector(
                                                onTap: () async {
                                                  // if (notification
                                                  //     .redirectId!.isNotEmpty) {
                                                  //   if (notification.detailLine
                                                  //           ?.toLowerCase() ==
                                                  //       "mi") {
                                                  //     Get.toNamed(
                                                  //         Routes
                                                  //             .updateMaterialInspectionScreen,
                                                  //         arguments: {
                                                  //           "screen":
                                                  //               "notification",
                                                  //           "id": notification
                                                  //               .redirectId
                                                  //         });
                                                  //   } else {
                                                  //     await Get.toNamed(
                                                  //       Routes
                                                  //           .editActivityScreen,
                                                  //       arguments: {
                                                  //         "screen":
                                                  //             "notification",
                                                  //         "activity_type_id":
                                                  //             notification
                                                  //                 .redirectId
                                                  //       },
                                                  //     );
                                                  //   }
                                                  // }

                                                  if (notification.redirectId !=
                                                      null) {
                                                    final detail = notification
                                                            .detailLine
                                                            ?.toLowerCase() ??
                                                        "";

                                                    if (detail == "mi") {
                                                      Get.toNamed(
                                                        Routes
                                                            .updateMaterialInspectionScreen,
                                                        arguments: {
                                                          "screen":
                                                              "notification",
                                                          "id": notification
                                                              .redirectId,
                                                        },
                                                      );
                                                    }
// else if (detail == "hqi") {
//   Get.toNamed(
//     Routes.attachmentScreen,
//     arguments: {
//       "screen": "notification",
//       "observation_id": notification.redirectId is int
//           ? notification.redirectId
//           : int.tryParse(notification.redirectId?.toString() ?? '0') ?? 0,
//       "location_id": notification.locationId ?? 0,
//     },
//   );

                                                    else if (detail == "hqi") {
                                                      final locationId =
                                                          notification
                                                                  .locationId ??
                                                              0;
                                                      final observationId = notification
                                                              .redirectId is int
                                                          ? notification
                                                              .redirectId
                                                          : int.tryParse(notification
                                                                      .redirectId
                                                                      ?.toString() ??
                                                                  '0') ??
                                                              0;

                                                      // Use flatId directly from notification data
                                                      final flatId =
                                                          notification.flatId;

                                                      log('🔹 HQI Notification Details:');
                                                      log('  - locationId: $locationId');
                                                      log('  - observationId: $observationId');
                                                      log('  - flatId: $flatId');
                                                      log('  - notification data: ${notification.toJson()}');

                                                      if (flatId == null) {
                                                        log('❌ Flat ID not found in notification');
                                                        errorSnackBar("Error",
                                                            "Flat ID not found in notification");
                                                        return;
                                                      }

                                                      if (locationId == 0) {
                                                        log('❌ Location ID not found in notification');
                                                        errorSnackBar("Error",
                                                            "Location ID not found in notification");
                                                        return;
                                                      }

                                                      if (observationId == 0) {
                                                        log('❌ Observation ID not found in notification');
                                                        errorSnackBar("Error",
                                                            "Observation ID not found in notification");
                                                        return;
                                                      }

                                                      // try {
                                                      log('🔹 Calling getHQIFlatsOfflineRepo API...');
                                                      final request = {
                                                        // "flat_id": "16380",
                                                        "flat_id": flatId,
                                                        "user_id": int.parse(
                                                            preferences.getString(
                                                                    SharedPreference
                                                                        .userId) ??
                                                                "0"),
                                                      };
                                                      log('🔹 API Request: $request');

                                                      // 🔹 REPLACED: Using new API for Home Inspection
                                                      final response =
                                                          await ProjectRepo()
                                                              .getHQIFlatsOfflineRepo(
                                                                  body:
                                                                      request);

                                                      log('🔹 API Response Status: ${response.status}');
                                                      log('🔹 API Response Data Count: ${response.data?.length ?? 0}');

                                                      if (response.status ==
                                                              "SUCCESS" &&
                                                          response.data !=
                                                              null &&
                                                          response.data!
                                                              .isNotEmpty) {
                                                        log('✅ API call successful, processing data...');

                                                        // 🔹 Find the location data for the specific locationId
                                                        OfflineObservationData?
                                                            firstObs;
                                                        OfflineHQIData?
                                                            selectedFlat;

                                                        for (var flatData
                                                            in response.data!) {
                                                          log('🔹 Processing flat: ${flatData.flatId} - ${flatData.flatName}');
                                                          log('🔹 Flat has ${flatData.locationData?.length ?? 0} locations');

                                                          for (var location
                                                              in flatData
                                                                      .locationData ??
                                                                  []) {
                                                            log('🔹 Checking location: ${location.locationId} vs target: $locationId');
                                                            if (location
                                                                    .locationId ==
                                                                locationId) {
                                                              log('✅ Found matching location: ${location.locationId}');
                                                              selectedFlat =
                                                                  flatData;

                                                              if (location.observations !=
                                                                      null &&
                                                                  location
                                                                      .observations!
                                                                      .isNotEmpty) {
                                                                firstObs = location
                                                                    .observations!
                                                                    .first;
                                                                log('✅ Found observation: ${firstObs?.observationId}');
                                                              } else {
                                                                log('⚠️ Location has no observations');
                                                              }
                                                              break;
                                                            }
                                                          }
                                                          if (firstObs != null)
                                                            break;
                                                        }

                                                        if (firstObs != null &&
                                                            selectedFlat !=
                                                                null) {
                                                          log('✅ Creating LocationData for navigation...');

                                                          final locationData =
                                                              LocationData(
                                                            locationId: firstObs
                                                                .locationId,
                                                            locationName:
                                                                firstObs.name ??
                                                                    "Location",
                                                            unitType: firstObs
                                                                    .userType ??
                                                                "",
                                                            desc: firstObs
                                                                    .description ??
                                                                "",
                                                            locationobservationCount: response
                                                                .data!
                                                                .expand((flat) =>
                                                                    flat.locationData ??
                                                                    [])
                                                                .expand((loc) =>
                                                                    loc.observations ??
                                                                    [])
                                                                .length,
                                                            locationcompletedObservationCount: response
                                                                .data!
                                                                .expand((flat) =>
                                                                    flat.locationData ??
                                                                    [])
                                                                .expand((loc) =>
                                                                    loc.observations ??
                                                                    [])
                                                                .where((e) =>
                                                                    e.state ==
                                                                    "completed")
                                                                .length,
                                                            locationpendingObservationCount: response
                                                                .data!
                                                                .expand((flat) =>
                                                                    flat.locationData ??
                                                                    [])
                                                                .expand((loc) =>
                                                                    loc.observations ??
                                                                    [])
                                                                .where((e) =>
                                                                    e.state !=
                                                                    "completed")
                                                                .length,
                                                          );

                                                          log('🔹 Navigation Arguments:');
                                                          log('  - location_id: ${locationData.locationId}');
                                                          log('  - location_name: ${locationData.locationName}');
                                                          log('  - project_id: ${selectedFlat.projectId}');
                                                          log('  - tower_id: ${selectedFlat.towerId}');
                                                          log('  - flat_id: ${selectedFlat.flatId}');
                                                          log('  - tower_name: ${selectedFlat.towerName}');
                                                          log('  - flat_name: ${selectedFlat.flatName}');
                                                          log('  - name/category: ${firstObs.issueCategoryName}');

                                                          // Validate required fields
                                                          if (locationData.locationId == null ||
                                                              selectedFlat
                                                                      .projectId ==
                                                                  null ||
                                                              selectedFlat
                                                                      .towerId ==
                                                                  null ||
                                                              selectedFlat
                                                                      .flatId ==
                                                                  null) {
                                                            log('❌ Missing required fields for navigation');
                                                            log('  - locationId: ${locationData.locationId}');
                                                            log('  - projectId: ${selectedFlat.projectId}');
                                                            log('  - towerId: ${selectedFlat.towerId}');
                                                            log('  - flatId: ${selectedFlat.flatId}');
                                                            errorSnackBar(
                                                                "Error",
                                                                "Missing required data for navigation");
                                                            return;
                                                          }

                                                          log('🔹 About to navigate to flatSubLocationScreen...');
                                                          log('🔹 Route: ${Routes.flatSubLocationScreen}');

                                                          try {
                                                            final navigationArgs =
                                                                {
                                                              "location_id":
                                                                  locationData
                                                                      .locationId,
                                                              "location_name":
                                                                  locationData
                                                                          .locationName ??
                                                                      "Location",
                                                              "project_id":
                                                                  selectedFlat
                                                                      .projectId
                                                                      .toString(),
                                                              "tower_id":
                                                                  selectedFlat
                                                                      .towerId
                                                                      .toString(),
                                                              "flat_id":
                                                                  selectedFlat
                                                                      .flatId
                                                                      .toString(),
                                                              "tower_name":
                                                                  selectedFlat
                                                                          .towerName ??
                                                                      "Tower",
                                                              "flat_name":
                                                                  selectedFlat
                                                                          .flatName ??
                                                                      "Flat",
                                                              "name": firstObs
                                                                      .issueCategoryName ??
                                                                  "HQI",
                                                              "unit_type":
                                                                  locationData
                                                                          .unitType ??
                                                                      "",
                                                              "desc":
                                                                  locationData
                                                                      .desc,
                                                              "data":
                                                                  locationData,
                                                              "open_observation_id":
                                                                  observationId,
                                                              "offline": false,
                                                              "count": 0,
                                                              "progress": "0",
                                                            };

                                                            log('🔹 Navigation arguments prepared: $navigationArgs');

                                                            log('🔹 Calling Get.toNamed...');
                                                            log('🔹 Current route: ${Get.currentRoute}');

                                                            // Test navigation first
                                                            log('🔹 Testing simple navigation...');
                                                            try {
                                                              Get.snackbar(
                                                                'Test',
                                                                'Navigation test',
                                                                duration:
                                                                    Duration(
                                                                        seconds:
                                                                            2),
                                                              );
                                                              log('✅ Snackbar test successful');
                                                            } catch (e) {
                                                              log('❌ Snackbar test failed: $e');
                                                            }

                                                            try {
                                                              await Get.toNamed(
                                                                Routes
                                                                    .flatSubLocationScreen,
                                                                arguments:
                                                                    navigationArgs,
                                                              );

                                                              log('🔹 Get.toNamed completed');
                                                              log('🔹 New route: ${Get.currentRoute}');
                                                              log('✅ Navigation successful to flatSubLocationScreen');
                                                              log('🔹 Summary: Successfully processed HQI notification');
                                                              log('  - Flat: ${selectedFlat.flatName} (ID: ${selectedFlat.flatId})');
                                                              log('  - Tower: ${selectedFlat.towerName} (ID: ${selectedFlat.towerId})');
                                                              log('  - Project: ${selectedFlat.projectName} (ID: ${selectedFlat.projectId})');
                                                              log('  - Location: ${locationData.locationName} (ID: ${locationData.locationId})');
                                                              log('  - Observation: ${firstObs.observationId}');
                                                            } catch (navError) {
                                                              log('❌ Navigation error: $navError');
                                                              log('🔹 Trying fallback navigation...');

                                                              try {
                                                                Get.offNamed(
                                                                  Routes
                                                                      .flatSubLocationScreen,
                                                                  arguments:
                                                                      navigationArgs,
                                                                );
                                                                log('✅ Fallback navigation successful');
                                                              } catch (fallbackError) {
                                                                log('❌ Fallback navigation also failed: $fallbackError');
                                                                errorSnackBar(
                                                                    "Navigation Error",
                                                                    "Failed to navigate: $fallbackError");
                                                              }
                                                            }
                                                          } catch (navError) {
                                                            log('❌ Error in HQI notification handling: $navError');
                                                            errorSnackBar(
                                                                "Error",
                                                                navError
                                                                    .toString());
                                                          }
                                                        } else {
                                                          log('❌ No observation data found for locationId: $locationId');
                                                          errorSnackBar("Error",
                                                              "No observation data found");
                                                        }
                                                      } else {
                                                        log('❌ API call failed or no data returned');
                                                        log('  - Status: ${response.status}');
                                                        log('  - Message: ${response.message}');
                                                        log('  - Data: ${response.data}');
                                                        errorSnackBar("Error",
                                                            "No observation data found");
                                                      }
                                                      // } catch (e) {
                                                      //   log('❌ Error in HQI notification handling: $e');
                                                      //   errorSnackBar("Error",
                                                      //       e.toString());
                                                      // }
                                                    } else {
                                                      await Get.toNamed(
                                                        Routes
                                                            .editActivityScreen,
                                                        arguments: {
                                                          "screen":
                                                              "notification",
                                                          "activity_type_id":
                                                              notification
                                                                  .redirectId,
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
