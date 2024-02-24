import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:html/parser.dart';
import 'package:intl/intl.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_checklist_by_activity_res_model.dart';
import 'package:vj_developers_app/Controller/activity_details_controller.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/Widgets/back_to_home_button.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class ActivityDetailsScreen extends StatefulWidget {
  const ActivityDetailsScreen({super.key});
  @override
  State<ActivityDetailsScreen> createState() => _ActivityDetailsScreenState();
}

class _ActivityDetailsScreenState extends State<ActivityDetailsScreen> {
  ActivityDetailsController activityDetailsController =
      Get.put(ActivityDetailsController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        Get.back(result: activityDetailsController.networkController.isResult);
        return true;
      },
      child: Container(
        color: backGroundColor,
        child: Scaffold(
          floatingActionButton: const CommonBackToHomeButton(),
          appBar: AppBarWidget(
            title: AppString.activityDetails.boldRobotoTextStyle(fontSize: 20),
            onPressed: () {
              Get.back(
                  result: activityDetailsController.networkController.isResult);
            },
          ),
          backgroundColor: backGroundColor,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.06),
            child: Column(
              children: [
                GetBuilder<ActivityDetailsController>(builder: (controller) {
                  return Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          (h * 0.03).addHSpace(),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: w * 0.05),
                            decoration: BoxDecoration(
                              color: containerColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(vertical: h * 0.02),
                                  child: CircleAvatar(
                                    backgroundColor: greenColor,
                                    radius: 8,
                                  ),
                                ),
                                (w * 0.04).addWSpace(),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(vertical: h * 0.05),
                                  child: SizedBox(
                                    width: w * 0.63,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                            controller.networkController
                                                        .isResult ==
                                                    true
                                                ? (controller
                                                        .offlineActivityDetail
                                                        ?.name ??
                                                    "")
                                                : controller.constData.screen ==
                                                        'flat'
                                                    ? controller
                                                            .flatData?.name ??
                                                        ""
                                                    : controller
                                                            .floorData?.name ??
                                                        "",
                                            style: black15Bold),
                                        (h * 0.005).addHSpace(),
                                        Builder(
                                          builder: (context) {
                                            var document = controller
                                                        .networkController
                                                        .isResult ==
                                                    true
                                                ? parse(controller
                                                        .offlineActivityDetail
                                                        ?.description ??
                                                    "")
                                                : parse(controller
                                                            .constData.screen ==
                                                        'flat'
                                                    ? controller.flatData?.desc
                                                            .toString() ??
                                                        ""
                                                    : controller.floorData?.desc
                                                            .toString() ??
                                                        "");
                                            return Text(
                                                document.body?.text ?? "",
                                                style: black11Bold);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                                top: h * 0.016, bottom: h * 0.017),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  AppString.lastUpdateTime
                                      .semiBoldBarlowTextStyle(fontSize: 11),
                                  DateFormat('dd/MM/yyyy hh:mm')
                                      .format(controller.constData.screen ==
                                              'flat'
                                          ? controller.flatData?.writeDate ??
                                              DateTime.now()
                                          : controller.floorData?.writeDate ??
                                              DateTime.now())
                                      .regularRobotoTextStyle(fontSize: 11),
                                ],
                              ),
                            ),
                          ),
                          (h * 0.015).addHSpace(),
                          Builder(
                            builder: (context) {
                              if (controller
                                      .getActivityChecklistApiResponse.status ==
                                  Status.LOADING) {
                                return SizedBox(
                                  child: showCircular(),
                                  height: h * 0.425,
                                );
                              } else if (controller
                                      .getActivityChecklistApiResponse.status ==
                                  Status.COMPLETE) {
                                ChecklistByActivityResponseModel res =
                                    controller
                                        .getActivityChecklistApiResponse.data;

                                return ListView.builder(
                                  itemCount: res
                                      .checklistData?.listChecklistData?.length,
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return GestureDetector(
                                      onTap: () async {
                                        /// Maker

                                        log('preferences.getString(SharedPreference.userType)---------->>>>>> ${preferences.getString(SharedPreference.userType)}');

                                        log('res.checklistData?.listChecklistData?[index].activityStatus---------->>>>>> ${res.checklistData?.listChecklistData?[index].activityStatus}');

                                        if (preferences.getString(
                                                SharedPreference.userType) ==
                                            "maker") {
                                          if (index + 1 > 1
                                              ? res
                                                      .checklistData
                                                      ?.listChecklistData![
                                                          index - 1]
                                                      .activityStatus ==
                                                  "draft"
                                              : res
                                                          .checklistData
                                                          ?.listChecklistData?[
                                                              index]
                                                          .activityStatus ==
                                                      "draft" &&
                                                  index > 0) {
                                            errorSnackBar("Oops!",
                                                'Please update ${res.checklistData?.listChecklistData![index - 1].name?.toUpperCase()} activity first');

                                            return;
                                          }
                                        }

                                        /// Checker

                                        if (preferences.getString(
                                                SharedPreference.userType) ==
                                            "checker") {
                                          if (res
                                                  .checklistData!
                                                  .listChecklistData![index]
                                                  .activityStatus ==
                                              "draft") {
                                            errorSnackBar("Stay Connected",
                                                'Please wait, until maker submit checklist!');
                                            return;
                                          } else if (index <= 0) {
                                          } else if (index + 1 > 1
                                              ? res
                                                      .checklistData
                                                      ?.listChecklistData![
                                                          index - 1]
                                                      .activityStatus ==
                                                  "submit"
                                              : res
                                                      .checklistData
                                                      ?.listChecklistData?[
                                                          index]
                                                      .activityStatus ==
                                                  "submit") {
                                            errorSnackBar("Oops!",
                                                'Please update ${res.checklistData?.listChecklistData![index - 1].name?.toUpperCase()} activity first');
                                            return;
                                          }
                                        }

                                        /// Approver

                                        if (preferences.getString(
                                                SharedPreference.userType) ==
                                            "approver") {
                                          if (res
                                                      .checklistData!
                                                      .listChecklistData![index]
                                                      .activityStatus ==
                                                  "submit" ||
                                              res
                                                      .checklistData!
                                                      .listChecklistData![index]
                                                      .activityStatus ==
                                                  "draft") {
                                            errorSnackBar("Stay Connected",
                                                'Please wait, until maker and checker submit checklist!');
                                            return;
                                          } else if (res
                                                  .checklistData!
                                                  .listChecklistData![index]
                                                  .activityStatus ==
                                              "submit") {
                                            errorSnackBar("Stay Connected",
                                                'Please wait, until checker submit checklist!');
                                            return;
                                          }
                                          // else if (res
                                          //         .checklistData!.listChecklistData![index].activityStatus ==
                                          //     "checker_reject") {
                                          //   errorSnackBar("Stay Connected",
                                          //       'Please wait, checker rejected this checklist!');
                                          //   return;
                                          // }
                                          else if (index <= 0) {
                                          } else if (index + 1 > 1
                                              ? res
                                                      .checklistData
                                                      ?.listChecklistData![
                                                          index - 1]
                                                      .activityStatus ==
                                                  "checked"
                                              : res
                                                      .checklistData
                                                      ?.listChecklistData?[
                                                          index]
                                                      .activityStatus ==
                                                  "checked") {
                                            errorSnackBar("Oops!",
                                                'Please update ${res.checklistData?.listChecklistData![index - 1].name?.toUpperCase()} activity first');
                                            return;
                                          }
                                        }

                                        final data = ActivityDataConstModel(
                                          towerName:
                                              controller.constData.towerName ??
                                                  "",
                                          flatFloorName: controller
                                                  .constData.flatFloorName ??
                                              "",
                                          activityName: controller
                                                      .constData.screen ==
                                                  'flat'
                                              ? controller.flatData?.name ?? ""
                                              : controller.floorData?.name ??
                                                  "",
                                          activityData: res.checklistData!
                                              .listChecklistData?[index],
                                          floorFlatData:
                                              controller.constData.screen ==
                                                      'flat'
                                                  ? controller.flatData
                                                  : controller.floorData,
                                          activityId:controller
                                              .offlineActivityDetail != null ? controller
                                              .offlineActivityDetail
                                              ?.typeDetails![index]
                                              .first
                                              .id
                                              .toString() :"",
                                          // controller.constData.screen == 'flat'
                                          //     ? controller.flatData?.activityId.toString()
                                          //     : controller.floorData?.activityId.toString(),
                                        );

                                        await Get.toNamed(
                                            Routes.editActivityScreen,
                                            arguments: {
                                              "model": data,
                                              "data": controller
                                                  .offlineActivityDetail,
                                              "screen": "activity",
                                            });
                                        controller.getActivityData();
                                      },
                                      child: Container(
                                        margin:
                                            EdgeInsets.only(bottom: h * 0.028),
                                        decoration: BoxDecoration(
                                          color: containerColor,
                                          border: Border.all(
                                            color: const Color(0xffE6E6E6),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: h * 0.03,
                                                  horizontal: w * 0.06),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: res
                                                        .checklistData!
                                                        .listChecklistData![
                                                            index]
                                                        .name
                                                        .toString()
                                                        .toUpperCase()
                                                        .boldRobotoTextStyle(
                                                            textOverflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            maxLine: 2,
                                                            fontSize: 20),
                                                  ),
                                                  (w * 0.03).addWSpace(),
                                                  "(${res.checklistData!.listChecklistData![index].lineData?.where((element) => element.value.toLowerCase() != "no").length.toString()}/${res.checklistData!.listChecklistData![index].lineData?.length.toString()})"
                                                      .toString()
                                                      .boldRobotoTextStyle(
                                                          fontColor:
                                                              Colors.black,
                                                          fontSize: 18),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              width: w,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: w * 0.06,
                                                  vertical: h * 0.0072),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    const BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(10),
                                                  bottomRight:
                                                      Radius.circular(10),
                                                ),
                                                border: Border.all(
                                                  color: Colors.grey.shade300,
                                                ),
                                              ),
                                              child: (res
                                                              .checklistData!
                                                              .listChecklistData![
                                                                  index]
                                                              .activityStatus ==
                                                          "draft"
                                                      ? "Status : ${res.checklistData!.listChecklistData![index].activityStatus.toString().capitalizeFirst}"
                                                      : "Last updated by ${res.checklistData!.listChecklistData![index].activityStatus == "submit" ? "Maker" : (res.checklistData!.listChecklistData![index].activityStatus == "approve" /*|| res.checklistData!.listChecklistData![index].activityStatus == "approver_reject"*/) ? "Approver" : "Checker"}")
                                                  .toString()
                                                  .boldRobotoTextStyle(
                                                      fontColor: appColor,
                                                      fontSize: 14),
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              } else if (controller
                                      .networkController.isResult ==
                                  true) {
                                return ListView.builder(
                                  itemCount: controller.offlineActivityDetail
                                      ?.typeDetails?.length,
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((timeStamp) {
                                      controller.setStatus(index);
                                    });

                                    return GestureDetector(
                                      onTap: () async {
                                        /// Maker

                                        if (preferences.getString(
                                                SharedPreference.userType) ==
                                            "maker") {
                                          if (index + 1 > 1
                                              ? controller
                                                      .offlineActivityDetail!
                                                      .typeDetails![index - 1]
                                                      .first
                                                      .activityStatus ==
                                                  "draft"
                                              : controller
                                                          .offlineActivityDetail!
                                                          .typeDetails?[index]
                                                          .first
                                                          .activityStatus ==
                                                      "draft" &&
                                                  index > 0) {
                                            errorSnackBar("Oops!",
                                                'Please update ${controller.offlineActivityDetail!.typeDetails?[index - 1].first.name?.toUpperCase()} activity first');

                                            return;
                                          }
                                        }

                                        /// Checker

                                        if (preferences.getString(
                                                SharedPreference.userType) ==
                                            "checker") {
                                          if (controller
                                                  .offlineActivityDetail!
                                                  .typeDetails?[index]
                                                  .first
                                                  .activityStatus ==
                                              "draft") {
                                            errorSnackBar("Stay Connected",
                                                'Please wait, until maker submit checklist!');
                                            return;
                                          } else if (index <= 0) {
                                          } else if (index + 1 > 1
                                              ? controller
                                                      .offlineActivityDetail!
                                                      .typeDetails![index - 1]
                                                      .first
                                                      .activityStatus ==
                                                  "submit"
                                              : controller
                                                      .offlineActivityDetail!
                                                      .typeDetails?[index]
                                                      .first
                                                      .activityStatus ==
                                                  "submit") {
                                            errorSnackBar("Oops!",
                                                'Please update ${controller.offlineActivityDetail?.typeDetails?[index - 1].first.name?.toUpperCase()} activity first');
                                            return;
                                          }
                                        }

                                        /// Approver

                                        if (preferences.getString(
                                                SharedPreference.userType) ==
                                            "approver") {
                                          if (controller
                                                      .offlineActivityDetail
                                                      ?.typeDetails?[index]
                                                      .first
                                                      .activityStatus ==
                                                  "submit" ||
                                              controller
                                                      .offlineActivityDetail
                                                      ?.typeDetails?[index]
                                                      .first
                                                      .activityStatus ==
                                                  "draft") {
                                            errorSnackBar("Stay Connected",
                                                'Please wait, until maker and checker submit checklist!');
                                            return;
                                          } else if (controller
                                                  .offlineActivityDetail
                                                  ?.typeDetails?[index]
                                                  .first
                                                  .activityStatus ==
                                              "submit") {
                                            errorSnackBar("Stay Connected",
                                                'Please wait, until checker submit checklist!');
                                            return;
                                          } else if (index <= 0) {
                                          } else if (index + 1 > 1
                                              ? controller
                                                      .offlineActivityDetail!
                                                      .typeDetails![index - 1]
                                                      .first
                                                      .activityStatus ==
                                                  "checked"
                                              : controller
                                                      .offlineActivityDetail
                                                      ?.typeDetails?[index]
                                                      .first
                                                      .activityStatus ==
                                                  "checked") {
                                            errorSnackBar("Oops!",
                                                'Please update ${controller.offlineActivityDetail?.typeDetails?[index - 1].first.name?.toUpperCase()} activity first');
                                            return;
                                          }
                                        }

                                        final data = ActivityDataConstModel(
                                          towerName:
                                              controller.constData.towerName ??
                                                  "",
                                          flatFloorName: controller
                                                  .constData.flatFloorName ??
                                              "",
                                          activityName: controller
                                                  .offlineActivityDetail
                                                  ?.name ??
                                              "",
                                          // controller.constData.screen == 'flat'
                                          //     ? controller.flatData?.name ?? ""
                                          //     : controller.floorData?.name ?? "",
                                          // activityData: controller.offlineActivityDetail?.typeDetails?[index],
                                          // floorFlatData: controller.constData.screen == 'flat'
                                          //     ? controller.flatData
                                          //     : controller.floorData,
                                          activityId: controller
                                              .offlineActivityDetail!
                                              .typeDetails![index]
                                              .first
                                              .id
                                              .toString(),
                                          // controller.constData.screen == 'flat'
                                          //     ? controller.flatData?.activityId.toString()
                                          //     : controller.floorData?.activityId.toString(),
                                        );

                                        await Get.toNamed(
                                            Routes.editActivityScreen,
                                            arguments: {
                                              "model": data,
                                              "data": controller
                                                  .offlineActivityDetail,
                                              "screen": "activity",
                                            });

                                        controller.getActivityData();
                                      },
                                      child: Container(
                                        margin:
                                            EdgeInsets.only(bottom: h * 0.028),
                                        decoration: BoxDecoration(
                                          color: containerColor,
                                          border: Border.all(
                                            color: const Color(0xffE6E6E6),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: h * 0.03,
                                                  horizontal: w * 0.06),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: controller
                                                        .offlineActivityDetail!
                                                        .typeDetails![index]
                                                        .first
                                                        .name
                                                        .toString()
                                                        .toUpperCase()
                                                        .boldRobotoTextStyle(
                                                            textOverflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            maxLine: 2,
                                                            fontSize: 20),
                                                  ),
                                                  (w * 0.03).addWSpace(),
                                                  "(${controller.offlineActivityDetail!.typeDetails![index].first.checkTemplates.where((element) => element.isPass.toLowerCase() != "no").length.toString()}/${controller.offlineActivityDetail!.typeDetails![index].first.checkTemplates.length.toString()})"
                                                      .toString()
                                                      .boldRobotoTextStyle(
                                                          fontColor:
                                                              Colors.black,
                                                          fontSize: 18),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              width: w,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: w * 0.06,
                                                  vertical: h * 0.0072),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    const BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(10),
                                                  bottomRight:
                                                      Radius.circular(10),
                                                ),
                                                border: Border.all(
                                                  color: Colors.grey.shade300,
                                                ),
                                              ),
                                              child: (controller
                                                              .offlineActivityDetail
                                                              ?.typeDetails?[
                                                                  index]
                                                              .first
                                                              .activityStatus ==
                                                          "draft"
                                                      ? "Status : ${controller.offlineActivityDetail?.typeDetails?[index].first.activityStatus.toString().capitalizeFirst}"
                                                      // : "Last updated by ${controller.offlineActivityDetail?.typeDetails?[index].first.activityStatus == "submit" ? "Maker" : controller.offlineActivityDetail?.typeDetails?[index].first.activityStatus == "approve" ? "Approver" : "Checker"}")
                                                      : "Last updated by ${controller.offlineActivityDetail?.typeDetails?[index].first.activityStatus == "submit" ? "Maker" : controller.offlineActivityDetail?.typeDetails?[index].first.activityStatus == "approve" ? "Approver" : "Checker"}")
                                                  .toString()
                                                  .boldRobotoTextStyle(
                                                      fontColor: appColor,
                                                      fontSize: 14),
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              } else if (controller
                                      .getActivityChecklistApiResponse.status ==
                                  Status.ERROR) {
                                return const Center(
                                  child: Text('Server Error'),
                                );
                              } else {
                                controller.getActivityData();
                                return const Center(
                                  child: Text('Something went wrong'),
                                );
                              }
                            },
                          ),
                          (h * 0.015).addHSpace(),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
