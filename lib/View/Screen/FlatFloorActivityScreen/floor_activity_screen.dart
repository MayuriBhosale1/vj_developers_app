import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:html/parser.dart';
import 'package:intl/intl.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_floor_data_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Controller/flat_floor_activity_controller.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/responsive.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/Widgets/search_filter_row.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

import '../../Widgets/back_to_home_button.dart';

class FloorActivityScreen extends StatefulWidget {
  const FloorActivityScreen({super.key});

  @override
  State<FloorActivityScreen> createState() => _FlatActivityScreenState();
}

class _FlatActivityScreenState extends State<FloorActivityScreen> {
  FlatFloorActivityController flatFloorActivityController = Get.put(FlatFloorActivityController());
  NetworkController networkController = Get.put(NetworkController());
  TowerIdDataModal constData = Get.arguments['model'];
  OfflineBuildingInfo data = Get.arguments['data'];
  OfflineFoorDetail? offlineFoorDetail;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getFloorData();
    });
    super.initState();
  }

  getFloorData() async {
    if (networkController.isResult == false) {
      String floorId = constData.id ?? "";
      await flatFloorActivityController.getFloorController(body: {"floor_id": floorId});
    }

    data.foorDetails?.forEach((element) {
      if (element.id.toString() == constData.id) {
        offlineFoorDetail = element;
      }
    });

    offlineFoorDetail = data.foorDetails?.where((element) => element.id.toString() == constData.id).first;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Container(
      color: backGroundColor,
      child: Scaffold(
        backgroundColor: backGroundColor,
        appBar: AppBarWidget(
          title: AppString.floorActivity.boldRobotoTextStyle(fontSize: 20),
        ),
        floatingActionButton: const CommonBackToHomeButton(),
        body: SafeArea(
          child: GetBuilder<FlatFloorActivityController>(
            builder: (controller) {
              if (controller.getFloorApiResponse.status == Status.LOADING) {
                return showCircular();
              } else if (controller.getFloorApiResponse.status == Status.COMPLETE) {
                GetFloorDataResponseModel res = controller.getFloorApiResponse.data;

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            (h * 0.03).addHSpace(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: h * 0.03),
                              decoration: BoxDecoration(
                                color: containerColor,
                                border: Border.all(
                                  color: const Color(0xffE6E6E6),
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      '${res.activityData?.floorName}'.boldRobotoTextStyle(fontSize: 26),
                                      '${constData.towerName}'.regularBarlowTextStyle(fontSize: 12),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      '70%'.boldRobotoTextStyle(fontSize: 30),
                                      5.0.addHSpace(),
                                      StepProgressIndicator(
                                        totalSteps: 5,
                                        roundedEdges: const Radius.circular(10),
                                        currentStep: 2,
                                        unselectedSize: h * 0.007,
                                        size: h * 0.007,
                                        selectedColor: greenColor,
                                        unselectedColor: lightGreyColor,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Responsive.isDesktop(context) ? h * 0.028 : h * 0.016),
                              child: SearchAndFilterRow(
                                onChanged: (p0) {
                                  setState(() {});
                                },
                                controller: controller.searchController,
                                hintText: AppString.searchActivity,
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(child: 1.0.appDivider(color: Colors.black)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  child: AppString.activities.boldRobotoTextStyle(fontSize: 16),
                                ),
                                Expanded(child: 1.0.appDivider(color: Colors.black)),
                              ],
                            ),
                            Builder(builder: (context) {
                              int index = res.activityData!.listFloorData!.indexWhere((element) => element
                                  .name
                                  .toString()
                                  .toLowerCase()
                                  .contains(controller.searchController.text.toString().toLowerCase()));

                              return res.activityData!.listFloorData!.isNotEmpty || index > 0
                                  ? ListView.builder(
                                      padding: EdgeInsets.symmetric(
                                          vertical: Responsive.isDesktop(context) ? h * 0.03 : h * 0.017),
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: res.activityData?.listFloorData?.length ?? 0,
                                      itemBuilder: (context, index) {
                                        var document =
                                            parse(res.activityData!.listFloorData![index].desc!.toString());

                                        if (res.activityData!.listFloorData![index].name!
                                            .toString()
                                            .toLowerCase()
                                            .contains(
                                                controller.searchController.text.toString().toLowerCase())) {
                                          return GestureDetector(
                                            onTap: () async {
                                              final data = ConstDataModel(
                                                  towerName: constData.towerName ?? "",
                                                  flatFloorName: "${res.activityData?.floorName}",
                                                  data: res.activityData!.listFloorData![index],
                                                  screen: 'floor');
                                              final result = await Get.toNamed(
                                                Routes.activityDetailsScreen,
                                                arguments: {
                                                  "model": data,
                                                  "data": offlineFoorDetail,
                                                  "id":
                                                      offlineFoorDetail?.activityDetails?[index].id.toString()
                                                },
                                              );
                                              log('result---------->>>>>> ${result}');
                                            },
                                            child: Column(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: Responsive.isDesktop(context)
                                                          ? h * 0.025
                                                          : h * 0.015,
                                                      horizontal: w * 0.035),
                                                  decoration: BoxDecoration(
                                                    color: containerColor,
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Center(
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: CircleAvatar(
                                                            backgroundColor: greenColor,
                                                            radius: 12,
                                                          ),
                                                        ),
                                                        (w * 0.03).addWSpace(),
                                                        Expanded(
                                                          flex: 20,
                                                          child: Row(
                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                            children: [
                                                              SizedBox(
                                                                width: w * 0.62,
                                                                child: Column(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment.start,
                                                                  children: [
                                                                    res.activityData!.listFloorData![index]
                                                                        .name!
                                                                        .toString()
                                                                        .boldRobotoTextStyle(
                                                                            maxLine: 2,
                                                                            textOverflow:
                                                                                TextOverflow.ellipsis,
                                                                            fontSize: 15),
                                                                    (h * 0.005).addHSpace(),
                                                                    document.body!.text
                                                                        .toString()
                                                                        .regularBarlowTextStyle(
                                                                            maxLine: 3,
                                                                            textOverflow:
                                                                                TextOverflow.ellipsis,
                                                                            fontSize: 11),
                                                                  ],
                                                                ),
                                                              ),
                                                              const Spacer(),
                                                              SizedBox(
                                                                width: w * 0.075,
                                                                child: PopupMenuButton(
                                                                  icon: const Icon(Icons.more_vert_rounded),
                                                                  itemBuilder: (context) {
                                                                    return [
                                                                      PopupMenuItem(
                                                                        onTap: () {
                                                                          Get.toNamed(Routes.viewPdf,
                                                                              arguments: res.activityData!
                                                                                  .listFloorData![index].name!
                                                                                  .toString());
                                                                        },
                                                                        child: Row(
                                                                          children: [
                                                                            const Icon(Icons.download,
                                                                                color: appColor),
                                                                            (w * 0.02).addWSpace(),
                                                                            AppString.downloadPdf
                                                                                .regularRobotoTextStyle(
                                                                                    fontSize: 16),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      PopupMenuItem(
                                                                        child: Row(
                                                                          children: [
                                                                            Icon(Icons.cancel_outlined,
                                                                                color: redColor),
                                                                            (w * 0.02).addWSpace(),
                                                                            AppString.close
                                                                                .regularRobotoTextStyle(
                                                                                    fontSize: 16),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ];
                                                                  },
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(top: h * 0.008, bottom: h * 0.017),
                                                  child: Align(
                                                    alignment: Alignment.centerRight,
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                      children: [
                                                        AppString.lastUpdateTime
                                                            .semiBoldBarlowTextStyle(fontSize: 11),
                                                        DateFormat('dd/MM/yyyy hh:mm')
                                                            .format(res.activityData!.listFloorData![index]
                                                                .writeDate!)
                                                            .regularRobotoTextStyle(fontSize: 11),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        } else {
                                          return const SizedBox();
                                        }
                                      },
                                    )
                                  : SizedBox(
                                      height: h * 0.45,
                                      child: const Center(
                                        child: Text('No activity data available!'),
                                      ),
                                    );
                            })
                          ],
                        ),
                      )
                    ],
                  ),
                );
              } else if (networkController.isResult == true) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            (h * 0.03).addHSpace(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: h * 0.03),
                              decoration: BoxDecoration(
                                color: containerColor,
                                border: Border.all(
                                  color: const Color(0xffE6E6E6),
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      (offlineFoorDetail?.name ?? "").boldRobotoTextStyle(fontSize: 26),
                                      '${constData.towerName}'.regularBarlowTextStyle(fontSize: 12),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      '70%'.boldRobotoTextStyle(fontSize: 30),
                                      5.0.addHSpace(),
                                      StepProgressIndicator(
                                        totalSteps: 5,
                                        roundedEdges: const Radius.circular(10),
                                        currentStep: 2,
                                        unselectedSize: h * 0.007,
                                        size: h * 0.007,
                                        selectedColor: greenColor,
                                        unselectedColor: lightGreyColor,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Responsive.isDesktop(context) ? h * 0.028 : h * 0.016),
                              child: SearchAndFilterRow(
                                onChanged: (p0) {
                                  setState(() {});
                                },
                                controller: controller.searchController,
                                hintText: AppString.searchActivity,
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(child: 1.0.appDivider(color: Colors.black)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  child: AppString.activities.boldRobotoTextStyle(fontSize: 16),
                                ),
                                Expanded(child: 1.0.appDivider(color: Colors.black)),
                              ],
                            ),
                            Builder(builder: (context) {
                              int? index = offlineFoorDetail?.activityDetails?.indexWhere((element) => element
                                  .name
                                  .toString()
                                  .toLowerCase()
                                  .contains(controller.searchController.text.toString().toLowerCase()));

                              return ((offlineFoorDetail?.activityDetails?.isNotEmpty ?? true) &&
                                          (offlineFoorDetail?.activityDetails?.isNotEmpty ?? true)) ||
                                      index! > 0
                                  ? ListView.builder(
                                      padding: EdgeInsets.symmetric(
                                          vertical: Responsive.isDesktop(context) ? h * 0.03 : h * 0.017),
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: offlineFoorDetail?.activityDetails?.length ?? 0,
                                      itemBuilder: (context, index) {
                                        var document = parse(offlineFoorDetail
                                            ?.activityDetails?[index].description
                                            .toString());

                                        if ((offlineFoorDetail?.activityDetails?[index].name ?? "")
                                            .toString()
                                            .toLowerCase()
                                            .contains(
                                                controller.searchController.text.toString().toLowerCase())) {
                                          return GestureDetector(
                                            onTap: () async {
                                              final data = ConstDataModel(
                                                  towerName: constData.towerName ?? "",
                                                  flatFloorName: offlineFoorDetail?.name ?? "",
                                                  data: offlineFoorDetail,
                                                  screen: 'floor');

                                              final result = await Get.toNamed(
                                                Routes.activityDetailsScreen,
                                                arguments: {
                                                  "model": data,
                                                  "data": offlineFoorDetail,
                                                  "id":
                                                      offlineFoorDetail?.activityDetails?[index].id.toString()
                                                },
                                              );

                                              if (!result) {
                                                getFloorData();
                                              }
                                            },
                                            child: Column(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: Responsive.isDesktop(context)
                                                          ? h * 0.025
                                                          : h * 0.015,
                                                      horizontal: w * 0.035),
                                                  decoration: BoxDecoration(
                                                    color: containerColor,
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Center(
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: CircleAvatar(
                                                            backgroundColor: greenColor,
                                                            radius: 12,
                                                          ),
                                                        ),
                                                        (w * 0.03).addWSpace(),
                                                        Expanded(
                                                          flex: 20,
                                                          child: Row(
                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                            children: [
                                                              SizedBox(
                                                                width: w * 0.62,
                                                                child: Column(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment.start,
                                                                  children: [
                                                                    Builder(builder: (context) {
                                                                      return (offlineFoorDetail
                                                                                  ?.activityDetails?[index]
                                                                                  .name ??
                                                                              "")
                                                                          .toString()
                                                                          .boldRobotoTextStyle(
                                                                              maxLine: 2,
                                                                              textOverflow:
                                                                                  TextOverflow.ellipsis,
                                                                              fontSize: 15);
                                                                    }),
                                                                    (h * 0.005).addHSpace(),
                                                                    document.body!.text
                                                                        .toString()
                                                                        .regularBarlowTextStyle(
                                                                            maxLine: 3,
                                                                            textOverflow:
                                                                                TextOverflow.ellipsis,
                                                                            fontSize: 11),
                                                                  ],
                                                                ),
                                                              ),
                                                              const Spacer(),
                                                              SizedBox(
                                                                width: w * 0.075,
                                                                child: PopupMenuButton(
                                                                  icon: const Icon(Icons.more_vert_rounded),
                                                                  itemBuilder: (context) {
                                                                    return [
                                                                      PopupMenuItem(
                                                                        onTap: () {
                                                                          Get.toNamed(Routes.viewPdf,
                                                                              arguments: offlineFoorDetail
                                                                                  ?.activityDetails?[index]
                                                                                  .name!
                                                                                  .toString());
                                                                        },
                                                                        child: Row(
                                                                          children: [
                                                                            const Icon(Icons.download,
                                                                                color: appColor),
                                                                            (w * 0.02).addWSpace(),
                                                                            AppString.downloadPdf
                                                                                .regularRobotoTextStyle(
                                                                                    fontSize: 16),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      PopupMenuItem(
                                                                        child: Row(
                                                                          children: [
                                                                            Icon(Icons.cancel_outlined,
                                                                                color: redColor),
                                                                            (w * 0.02).addWSpace(),
                                                                            AppString.close
                                                                                .regularRobotoTextStyle(
                                                                                    fontSize: 16),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ];
                                                                  },
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(top: h * 0.008, bottom: h * 0.017),
                                                  child: Align(
                                                    alignment: Alignment.centerRight,
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                      children: [
                                                        AppString.lastUpdateTime
                                                            .semiBoldBarlowTextStyle(fontSize: 11),
                                                        DateFormat('dd/MM/yyyy hh:mm')
                                                            .format(
                                                              offlineFoorDetail!.activityDetails?[index]
                                                                          .writeDate ==
                                                                      "null"
                                                                  ? DateTime.now()
                                                                  : DateTime.parse(offlineFoorDetail!
                                                                          .activityDetails?[index]
                                                                          .writeDate ??
                                                                      ""),
                                                            )
                                                            .regularRobotoTextStyle(fontSize: 11),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        } else {
                                          return const SizedBox();
                                        }
                                      },
                                    )
                                  : SizedBox(
                                      height: h * 0.45,
                                      child: const Center(
                                        child: Text('No activity data available!'),
                                      ),
                                    );
                            })
                          ],
                        ),
                      )
                    ],
                  ),
                );
              } else if (controller.getFloorApiResponse.status == Status.ERROR) {
                return const Center(child: Text('Server Error'));
              } else {
                getFloorData();
                return const Center(child: Text('Something went wrong'));
              }
            },
          ),
        ),
      ),
    );
  }
}
