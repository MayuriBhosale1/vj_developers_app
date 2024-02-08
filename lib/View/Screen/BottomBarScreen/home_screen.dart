import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_data_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/success_data_res_model.dart';
import 'package:vj_developers_app/Controller/offline_data_controller.dart';
import 'package:vj_developers_app/Controller/project_screen_controller.dart';
import 'package:vj_developers_app/View/Constant/app_assets.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/responsive.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/Widgets/search_filter_row.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ProjectScreenController projectScreenController =
      Get.put(ProjectScreenController());
  OfflineDatController offlineDatController = Get.put(OfflineDatController());
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return GetBuilder<ProjectScreenController>(
      builder: (controller) {
        return Stack(
          children: [
            Container(
              color: backGroundColor,
              child: Scaffold(
                appBar: AppBarWidget(
                  leading: false,
                  centerTitle: false,
                  title: AppString.projects.boldRobotoTextStyle(fontSize: 20),
                  action: [
                    preferences
                            .getString(SharedPreference.checkPointData)
                            .toString()
                            .isNotEmpty
                        ? MaterialButton(
                            onPressed: () async {
                              projectScreenController.networkController
                                  .checkConnectivity()
                                  .then((value) async {
                                if (projectScreenController
                                        .networkController.isResult ==
                                    false) {
                                  String rowData = preferences
                                      .getString(
                                          SharedPreference.checkPointData)
                                      .toString();
                                  if (rowData.isNotEmpty) {
                                    DataModelOffline dataModelOffline =
                                        DataModelOffline.fromJson(
                                            jsonDecode(rowData));
                                    controller.updateSync(true);
                                    for (var element
                                        in dataModelOffline.storeData) {
                                      if (element.isRejected == false) {
                                        List<Map<String, dynamic>>
                                            checkListData = [];
                                        List imageData = [];

                                        element.checkListData
                                            ?.forEach((element) {
                                          imageData = [];
                                          for (var element1
                                              in element.imageList) {
                                            if (!element1.contains('http')) {
                                              String base64String = '';
                                              File path = File(element1);
                                              if (path.existsSync()) {
                                                List<int> fileBytes =
                                                    path.readAsBytesSync();
                                                base64String =
                                                    base64Encode(fileBytes);
                                              }
                                              imageData.add(base64String);
                                            }
                                          }

                                          checkListData.add(
                                            {
                                              "line_id": element.lineId,
                                              "is_pass": element.value ==
                                                          "Yes" ||
                                                      element.value == "yes"
                                                  ? 'yes'
                                                  : element.value == "No" ||
                                                          element.value == "no"
                                                      ? 'no'
                                                      : 'nop',
                                              if (element.value == "No" ||
                                                  element.value == "no")
                                                "reason":
                                                    element.controller.text,
                                              if (element.value == "No" ||
                                                  element.value == "no")
                                                "image_data": imageData,
                                            },
                                          );
                                        });

                                        Map<String, dynamic> body1 = {
                                          "user_id": element.userId,
                                          "activity_type_id":
                                              element.activityTypeId,
                                          "checklist_line": checkListData,
                                        };

                                        SuccessDataResponseModel response =
                                            await ProjectRepo()
                                                .updateChecklistRepo(
                                                    body: body1);

                                        log('response---------->>>>>> $response');
                                      } else {
                                        SuccessDataResponseModel response =
                                            await ProjectRepo()
                                                .rejectChecklistRepo(body: {
                                          "user_id": element.userId,
                                          "activity_type_id":
                                              element.activityTypeId,
                                        });
                                        log('response-------REJECT--->>>>>> $response');
                                      }
                                    }
                                    controller.updateSync(false);

                                    preferences.removeCheckPointData();

                                    await offlineDatController.getData();
                                    await controller.getData();
                                  }
                                } else {
                                  showDialog<String>(
                                    context: context,
                                    builder: (BuildContext context) =>
                                        AlertDialog(
                                      title:
                                          "No internet!".boldRobotoTextStyle(),
                                      content: const Text(
                                          "Please connect your internet connection and save the data that you edit while not connected with internet."),
                                      actions: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            TextButton(
                                              child: "Close"
                                                  .semiBoldBarlowTextStyle(
                                                      fontColor: appColor),
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  );
                                }
                              });
                            },
                            color: appColor,
                            height: h * 0.058,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppString.syncData.boldRobotoTextStyle(
                                    fontSize: 16, fontColor: backGroundColor),
                                (w * 0.02).addWSpace(),
                                const Icon(Icons.sync, color: Colors.white),
                              ],
                            ),
                          ).paddingSymmetric(
                            vertical: h * 0.005, horizontal: w * 0.015)
                        : const SizedBox()
                  ],
                ),
                backgroundColor: scaffoldColor,
                body: KeyboardVisibilityBuilder(
                  builder: (p0, isKeyboardVisible) {
                    return Column(
                      children: [
                        (h * 0.03).addHSpace(),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                          child: SearchAndFilterRow(
                            onChanged: (p0) {
                              projectScreenController.searchData();
                            },
                            controller:
                                projectScreenController.searchController,
                            hintText: AppString.searchProject,
                          ),
                        ),
                        Expanded(
                          child: Builder(
                            builder: (c) {
                              if (controller
                                      .getAssignedProjectResponse.status ==
                                  Status.LOADING) {
                                return showCircular();
                              } else if (controller
                                      .getAssignedProjectResponse.status ==
                                  Status.COMPLETE) {
                                if (controller.searchDataListOnline.isEmpty) {
                                  return const Center(
                                    child: Text('No Projects'),
                                  );
                                }

                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: w * 0.06),
                                  child: SingleChildScrollView(
                                    physics: const BouncingScrollPhysics(),
                                    child: MasonryGridView.count(
                                      crossAxisSpacing:  Responsive.isDesktop(context) ? w * 0.03 : w * 0.05,
                                      mainAxisSpacing: Responsive.isDesktop(context) ? w * 0.03 : w * 0.05,
                                      crossAxisCount:Responsive.isDesktop(context)  ?3: 2,
                                      padding: EdgeInsets.only(top: h * 0.02),
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: controller
                                          .searchDataListOnline.length,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        return GestureDetector(
                                          onTap: () {
                                            Get.toNamed(
                                                Routes.projectChecklistScreen,
                                                arguments: controller
                                                    .searchDataListOnline[index]
                                                    .projectId
                                                    .toString());
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(w * 0.026),
                                            decoration: BoxDecoration(
                                              color: containerColor,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: const Color(0xffE6E6E6),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Stack(
                                                  children: [
                                                    Center(
                                                      child: Container(
                                                        height:Responsive.isDesktop(context)  ? h*0.2: h * 0.12,
                                                        width: w * 0.35,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        child: networkImageShimmer(
                                                            url: controller
                                                                .searchDataListOnline[
                                                                    index]
                                                                .image
                                                                .toString(),
                                                            w: w * 0.35,
                                                            h: h * 0.12),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(7),
                                                        child: Align(
                                                          alignment:
                                                              Alignment.topLeft,
                                                          child: CircleAvatar(
                                                            backgroundColor:
                                                                greenColor,
                                                            radius: 8,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: h * 0.011),
                                                  child: StepProgressIndicator(
                                                    totalSteps: 5,
                                                    roundedEdges:
                                                        const Radius.circular(
                                                            10),
                                                    currentStep: 2,
                                                    unselectedSize: h * 0.007,
                                                    size: h * 0.007,
                                                    selectedColor: greenColor,
                                                    unselectedColor:
                                                        lightGreyColor,
                                                  ),
                                                ),
                                                controller
                                                    .searchDataListOnline[index]
                                                    .name
                                                    .toString()
                                                    .boldRobotoTextStyle(
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        fontSize: 14),
                                                AppString.locationName
                                                    .regularRobotoTextStyle(
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        fontSize: 13,
                                                        fontColor:
                                                            greyTextColor)
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              } else if (controller
                                      .networkController.isResult ==
                                  true) {
                                if (controller.searchDataList.isEmpty) {
                                  return const Center(
                                    child: Text('No Projects'),
                                  );
                                }

                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: w * 0.06),
                                  child: SingleChildScrollView(
                                    physics: const BouncingScrollPhysics(),
                                    child: MasonryGridView.count(
                                      crossAxisSpacing:  Responsive.isDesktop(context) ? w * 0.03 : w * 0.05,
                                      mainAxisSpacing: Responsive.isDesktop(context) ? w * 0.03 : w * 0.05,
                                      crossAxisCount:Responsive.isDesktop(context)  ?3: 2,
                                      padding: EdgeInsets.only(top: h * 0.02),
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount:
                                          controller.searchDataList.length,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        return GestureDetector(
                                          onTap: () {
                                            Get.toNamed(
                                                Routes.projectChecklistScreen,
                                                arguments: controller
                                                    .searchDataList[index]
                                                    .projectId
                                                    .toString());
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(w * 0.026),
                                            decoration: BoxDecoration(
                                              color: containerColor,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: const Color(0xffE6E6E6),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Stack(
                                                  children: [
                                                    Center(
                                                      child: Container(
                                                        height:Responsive.isDesktop(context)  ? h*0.2: h * 0.12,

                                                        width: w * 0.35,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        child: networkImageShimmer(
                                                            url: controller
                                                                .searchDataList[
                                                                    index]
                                                                .image
                                                                .toString(),
                                                            w: w * 0.35,
                                                            h: h * 0.12),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(7),
                                                        child: Align(
                                                          alignment:
                                                              Alignment.topLeft,
                                                          child: CircleAvatar(
                                                            backgroundColor:
                                                                greenColor,
                                                            radius: 8,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: h * 0.011),
                                                  child: StepProgressIndicator(
                                                    totalSteps: 5,
                                                    roundedEdges:
                                                        const Radius.circular(
                                                            10),
                                                    currentStep: 2,
                                                    unselectedSize: h * 0.007,
                                                    size: h * 0.007,
                                                    selectedColor: greenColor,
                                                    unselectedColor:
                                                        lightGreyColor,
                                                  ),
                                                ),
                                                controller
                                                    .searchDataList[index].name
                                                    .toString()
                                                    .boldRobotoTextStyle(
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        fontSize: 14),
                                                AppString.locationName
                                                    .regularRobotoTextStyle(
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        fontSize: 13,
                                                        fontColor:
                                                            greyTextColor)
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              } else if (controller
                                      .getAssignedProjectResponse.status ==
                                  Status.ERROR) {
                                return const Center(
                                  child: Text('Server Error'),
                                );
                              } else {
                                controller.getData();
                                return const Center(
                                  child: Text('Something went wrong'),
                                );
                              }
                            },
                          ),
                        ),
                        isKeyboardVisible
                            ? const SizedBox()
                            : (h * 0.1).addHSpace(),
                      ],
                    );
                  },
                ),
              ),
            ),
            GetBuilder<OfflineDatController>(
              builder: (ctlr) {
                return ctlr.getOfflineProjectDataApiResponse.status ==
                            Status.LOADING ||
                        ctlr.getOfflineProjectTowerChecklistDataApiResponse
                                .status ==
                            Status.LOADING ||
                        ctlr.getOfflineProjectFlatFloorDataApiResponse.status ==
                            Status.LOADING ||
                        controller.sync
                    ? Center(
                        child: Container(
                          color: Colors.black.withOpacity(0.6),
                          height: h,
                          width: w,
                          child: Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: w * 0.05, horizontal: w * 0.06),
                              width: w * 0.8,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const CircularProgressIndicator(
                                    color: appColor,
                                  ),
                                  (w * 0.06).addWSpace(),
                                  Expanded(
                                    child: (controller.sync
                                            ? AppString.waitWhileSyncingData
                                            : AppString.waitWhileGettingData)
                                        .regularRobotoTextStyle(fontSize: 15),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    : const SizedBox();
              },
            )
          ],
        );
      },
    );
  }
}
