import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Controller/edit_activity_controller.dart';
import 'package:vj_developers_app/View/Constant/app_assets.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class EditActivityScreen extends StatefulWidget {
  const EditActivityScreen({super.key});

  @override
  State<EditActivityScreen> createState() => _EditActivityScreenState();
}

class _EditActivityScreenState extends State<EditActivityScreen> {
  EditActivityController editActivityController =
      Get.put(EditActivityController());

  @override
  void initState() {
    if (editActivityController.screen == "activity") {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        editActivityController.changeStatus();
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    log('isEdit---------->>>>>> ${editActivityController.isEdit}');

    return Container(
      color: backGroundColor,
      child: GetBuilder<EditActivityController>(
        builder: (controller) {
          if (controller.isNotification == true) {
            return showCircular();
          } else {
            double per = controller.networkController.isResult == true
                ? double.parse(
                    controller.offlineTypeDetail.activityProcess ?? "0.00")
                : double.parse(
                    controller.activityData?.activityTypeProgress ?? "0.00");
            return Scaffold(
              backgroundColor: backGroundColor,
              appBar: AppBarWidget(
                title: (controller.constData?.activityName?.isNotEmpty ?? false
                        ? controller.constData?.activityName
                        : controller.activityData?.name)
                    .toString()
                    .capitalizeFirst
                    ?.boldRobotoTextStyle(fontSize: 20),
              ),
              body: Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      (h * 0.03).addHSpace(),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: w * 0.06, vertical: w * 0.026),
                        decoration: BoxDecoration(
                            color: containerColor,
                            border: Border.all(color: const Color(0xffE6E6E6)),
                            borderRadius: BorderRadius.circular(16)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                (controller.constData?.flatFloorName?.isNotEmpty ??
                                            false
                                        ? controller.constData?.flatFloorName ??
                                            ""
                                        : controller.activityData?.flooName)
                                    .toString()
                                    .boldRobotoTextStyle(fontSize: 25),
                                (controller.constData?.towerName?.isNotEmpty ??
                                            false
                                        ? controller.constData?.towerName ?? ""
                                        : controller.activityData?.towerName)
                                    .toString()
                                    .regularBarlowTextStyle(fontSize: 14)
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                "${per.toStringAsFixed(1)}%"
                                    .boldRobotoTextStyle(fontSize: 25),
                                5.0.addHSpace(),
                                StepProgressIndicator(
                                  totalSteps: 5,
                                  roundedEdges: const Radius.circular(10),
                                  currentStep: per < 20
                                      ? 0
                                      : per < 40
                                          ? 1
                                          : per < 60
                                              ? 2
                                              : per < 80
                                                  ? 3
                                                  : per == 100
                                                      ? 5
                                                      : 4,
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

                      /// offline

                      if (controller.networkController.isResult == true) ...[
                        controller.offlineTypeDetail.checkTemplates.isNotEmpty
                            ? ListView.separated(
                                separatorBuilder: (context, index) {
                                  return 1.0.appDivider(color: Colors.grey);
                                },
                                padding: EdgeInsets.symmetric(
                                    vertical: h * 0.02, horizontal: w * 0.02),
                                physics: const BouncingScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: controller
                                    .offlineTypeDetail.checkTemplates.length,
                                itemBuilder: (context, index) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: h * 0.012),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child:
                                                  "${controller.offlineTypeDetail.checkTemplates[index].checklistTemplateName}"
                                                      .capitalizeFirst
                                                      .toString()
                                                      .regularBarlowTextStyle(
                                                          fontSize: 16,
                                                          maxLine: 10,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis),
                                            ),
                                            (w * 0.02).addWSpace(),
                                            DropdownButton(
                                              hint: controller.offlineTypeDetail
                                                  .checkTemplates[index].isPass
                                                  .toString()
                                                  .capitalizeFirst
                                                  ?.regularBarlowTextStyle(
                                                      fontSize: 16),
                                              icon: const Icon(
                                                  Icons.keyboard_arrow_down),
                                              items: [
                                                "Yes",
                                                "No",
                                                "Not Applicable"
                                              ].map((String items) {
                                                return DropdownMenuItem(
                                                  value: items,
                                                  child: Text(items),
                                                );
                                              }).toList(),
                                              onChanged: !controller.isEdit
                                                  ? null
                                                  : (newValue) {
                                                      controller
                                                          .changeOfflineDropDownValue(
                                                        index,
                                                        newValue.toString(),
                                                      );
                                                    },
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (controller.offlineTypeDetail
                                              .checkTemplates[index].isPass
                                              .toString()
                                              .toLowerCase() ==
                                          "no") ...[
                                        AppString.cmtAndRemark
                                            .boldRobotoTextStyle(fontSize: 16),
                                        (h * 0.015).addHSpace(),
                                        TextFormField(
                                          readOnly: !controller.isEdit,
                                          controller: controller
                                              .offlineTypeDetail
                                              .checkTemplates[index]
                                              .controller,
                                          style: textFieldTextStyle,
                                          cursorWidth: 2,
                                          minLines: 5,
                                          maxLines: 5,
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: containerColor,
                                            hintText: AppString.writeHere,
                                            hintStyle: textFieldHintTextStyle,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                        horizontal: w * 0.045)
                                                    .copyWith(top: h * 0.03),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: const BorderSide(
                                                color: Color(0xffE6E6E6),
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: const BorderSide(
                                                color: Color(0xffE6E6E6),
                                              ),
                                            ),
                                          ),
                                        ),
                                        if (controller
                                            .offlineTypeDetail
                                            .checkTemplates[index]
                                            .imageList
                                            .isNotEmpty) ...[
                                          (h * 0.03).addHSpace(),
                                          GridView.builder(
                                            itemCount: controller
                                                .offlineTypeDetail
                                                .checkTemplates[index]
                                                .imageList
                                                .length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount: 3,
                                                    crossAxisSpacing: w * 0.04,
                                                    mainAxisSpacing: h * 0.018,
                                                    childAspectRatio: 1.2),
                                            itemBuilder: (context, index1) {
                                              return Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                          color: blackColor,
                                                          width: 1.2),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      image: DecorationImage(
                                                          image: controller
                                                                  .offlineTypeDetail
                                                                  .checkTemplates[
                                                                      index]
                                                                  .imageList[
                                                                      index1]
                                                                  .contains(
                                                                      'http')
                                                              ? NetworkImage(controller
                                                                      .offlineTypeDetail
                                                                      .checkTemplates[
                                                                          index]
                                                                      .imageList[
                                                                  index1])
                                                              : !controller
                                                                      .offlineTypeDetail
                                                                      .checkTemplates[
                                                                          index]
                                                                      .imageList[
                                                                          index1]
                                                                      .toString()
                                                                      .contains(
                                                                          ".jpg")
                                                                  ? MemoryImage(
                                                                      const Base64Decoder().convert(controller.offlineTypeDetail.checkTemplates[index].imageList[index1] ?? ""))
                                                                  : FileImage(
                                                                      File(controller
                                                                              .offlineTypeDetail
                                                                              .checkTemplates[index]
                                                                              .imageList[index1] ??
                                                                          ""),
                                                                    ) as ImageProvider,
                                                          fit: BoxFit.fill),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    bottom: 1,
                                                    left: 1.1,
                                                    right: 1.1,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) {
                                                            return Dialog(
                                                              shape:
                                                                  const RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .all(
                                                                  Radius
                                                                      .circular(
                                                                          15.0),
                                                                ),
                                                              ),
                                                              backgroundColor:
                                                                  Colors.white,
                                                              child: Container(
                                                                height:
                                                                    h * 0.52,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  border: Border.all(
                                                                      color:
                                                                          blackColor,
                                                                      width:
                                                                          1.2),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              15),
                                                                  image: DecorationImage(
                                                                      image: controller.offlineTypeDetail.checkTemplates[index].imageList[index1].contains('http')
                                                                          ? NetworkImage(controller.offlineTypeDetail.checkTemplates[index].imageList[index1])
                                                                          : !controller.offlineTypeDetail.checkTemplates[index].imageList[index1].toString().contains(".jpg")
                                                                              ? MemoryImage(const Base64Decoder().convert(controller.offlineTypeDetail.checkTemplates[index].imageList[index1] ?? ""))
                                                                              : FileImage(
                                                                                  File(controller.offlineTypeDetail.checkTemplates[index].imageList[index1] ?? ""),
                                                                                ) as ImageProvider,
                                                                      fit: BoxFit.fill),
                                                                ),
                                                                child: Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .topRight,
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      Get.back();
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      height: h *
                                                                          0.052,
                                                                      width: h *
                                                                          0.052,
                                                                      margin: const EdgeInsets
                                                                          .all(
                                                                          10),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        shape: BoxShape
                                                                            .circle,
                                                                        border: Border.all(
                                                                            color:
                                                                                blackColor),
                                                                      ),
                                                                      child:
                                                                          Center(
                                                                        child: const Icon(Icons.close,
                                                                                color: Colors.black)
                                                                            .paddingAll(10),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        );
                                                      },
                                                      child: Container(
                                                        decoration:
                                                            const BoxDecoration(
                                                          color: appColor,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomRight:
                                                                Radius.circular(
                                                                    10),
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    10),
                                                          ),
                                                        ),
                                                        child: Icon(
                                                            Icons
                                                                .remove_red_eye,
                                                            size: h * 0.025,
                                                            color:
                                                                Colors.white),
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: -w * 0.015,
                                                    top: -h * 0.008,
                                                    child: !controller.isEdit
                                                        ? const SizedBox()
                                                        : GestureDetector(
                                                            onTap: () {
                                                              controller
                                                                  .removeOfflineImage(
                                                                      index1,
                                                                      index);
                                                            },
                                                            child: assetImage(
                                                                AppAssets
                                                                    .closeIcon,
                                                                height:
                                                                    h * 0.025),
                                                          ),
                                                  ),
                                                ],
                                              );
                                            },
                                          )
                                        ],
                                        if (controller.isEdit) ...[
                                          (h * 0.03).addHSpace(),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: w * 0.18),
                                            child: MaterialButton(
                                              onPressed: () {
                                                controller.capturePhoto(
                                                    index: index,
                                                    context: context);
                                              },
                                              color: Colors.black,
                                              height: h * 0.058,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        right: w * 0.04),
                                                    child: assetImage(
                                                        AppAssets.cameraIcon,
                                                        scale: 2),
                                                  ),
                                                  AppString.capturePhoto
                                                      .boldRobotoTextStyle(
                                                          fontSize: 16,
                                                          fontColor:
                                                              backGroundColor),
                                                ],
                                              ),
                                            ),
                                          ),
                                          (h * 0.018).addHSpace()
                                        ],
                                      ]
                                    ],
                                  );
                                },
                              )
                            : SizedBox(
                                height: h * 0.65,
                                child: const Center(
                                  child: Text(AppString.noChecklistData),
                                ),
                              ),
                        controller.isEdit == false
                            ? Container(
                                padding:
                                    EdgeInsets.symmetric(vertical: h * 0.02),
                                margin: EdgeInsets.symmetric(
                                    horizontal: w * 0.02, vertical: h * 0.035),
                                decoration: const BoxDecoration(
                                  color: /*controller.offlineTypeDetail?.activityStatus == "approver_reject" ||
                                          controller.offlineTypeDetail?.activityStatus == "checker_reject"
                                      ? redColor
                                      :*/
                                      appColor,
                                ),
                                child: Center(
                                  child:
                                      (/*controller.offlineTypeDetail?.activityStatus == "approver_reject" ||
                                              controller.offlineTypeDetail?.activityStatus == "checker_reject"
                                          ? AppString.rejected
                                          :*/
                                              AppString.submitted)
                                          .boldRobotoTextStyle(
                                              fontSize: 15,
                                              fontColor: backGroundColor),
                                ),
                              )
                            : Row(
                                children: [
                                  if (preferences.getString(
                                          SharedPreference.userType) !=
                                      "maker") ...[
                                    Expanded(
                                      child: controller.offlineTypeDetail
                                              .checkTemplates.isNotEmpty
                                          ? controller.rejectDataApiResponse
                                                      .status ==
                                                  Status.LOADING
                                              ? Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: h * 0.03),
                                                  child: showCircular())
                                              : Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: h * 0.025),
                                                  child: MaterialButton(
                                                    onPressed: () async {
                                                      await controller
                                                          .networkController
                                                          .checkConnectivity();
                                                      if (controller
                                                              .networkController
                                                              .isResult ==
                                                          true) {
                                                        // errorSnackBar("Check connection",
                                                        //     "Please turn on your internet connection !");
                                                        controller
                                                            .rejectOfflineData();
                                                      } else {
                                                        await controller
                                                            .rejectCheckListController();
                                                      }
                                                    },
                                                    color: redColor,
                                                    height: h * 0.058,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10)),
                                                    child: Center(
                                                      child: AppString.reject
                                                          .boldRobotoTextStyle(
                                                              fontSize: 16,
                                                              fontColor:
                                                                  backGroundColor),
                                                    ),
                                                  ),
                                                )
                                          : const SizedBox(),
                                    ),
                                    (w * 0.03).addWSpace(),
                                  ],
                                  Expanded(
                                    child: controller.offlineTypeDetail
                                            .checkTemplates.isNotEmpty
                                        ? controller.uploadDataApiResponse
                                                    .status ==
                                                Status.LOADING
                                            ? Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: h * 0.03),
                                                child: showCircular())
                                            : Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: h * 0.025),
                                                child: MaterialButton(
                                                  onPressed: () async {
                                                    if (controller
                                                            .networkController
                                                            .isResult ==
                                                        true) {
                                                      await controller
                                                          .networkController
                                                          .checkConnectivity();

                                                      // errorSnackBar("No internet!",
                                                      //     "Please turn on your internet connection !");
                                                      controller
                                                          .addOfflineData();
                                                    } else {
                                                      await controller
                                                          .uploadCheckListController();
                                                    }
                                                  },
                                                  color: Colors.black,
                                                  height: h * 0.058,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Center(
                                                    child: AppString.submit
                                                        .boldRobotoTextStyle(
                                                            fontSize: 16,
                                                            fontColor:
                                                                backGroundColor),
                                                  ),
                                                ),
                                              )
                                        : const SizedBox(),
                                  ),
                                ],
                              ),
                        (h * 0.02).addHSpace(),
                      ],

                      /// online

                      if (controller.networkController.isResult == false) ...[
                        controller.activityData?.lineData?.isNotEmpty ?? false
                            ? ListView.separated(
                                separatorBuilder: (context, index) {
                                  return 1.0.appDivider(color: Colors.grey);
                                },
                                padding: EdgeInsets.symmetric(
                                    vertical: h * 0.02, horizontal: w * 0.02),
                                physics: const BouncingScrollPhysics(),
                                shrinkWrap: true,
                                itemCount:
                                    controller.activityData?.lineData?.length ??
                                        0,
                                itemBuilder: (context, index) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: h * 0.012),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child:
                                                  "${controller.activityData?.lineData?[index].name}"
                                                      .capitalizeFirst
                                                      .toString()
                                                      .regularBarlowTextStyle(
                                                          fontSize: 16,
                                                          maxLine: 10,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis),
                                            ),
                                            (w * 0.02).addWSpace(),
                                            DropdownButton(
                                              hint: controller.activityData
                                                  ?.lineData?[index].value
                                                  .toString()
                                                  .capitalizeFirst
                                                  ?.regularBarlowTextStyle(
                                                      fontSize: 16),
                                              icon: const Icon(
                                                  Icons.keyboard_arrow_down),
                                              items: [
                                                "Yes",
                                                "No",
                                                "Not Applicable"
                                              ].map((String items) {
                                                return DropdownMenuItem(
                                                  value: items,
                                                  child: Text(items),
                                                );
                                              }).toList(),
                                              onChanged: !controller.isEdit
                                                  ? null
                                                  : (newValue) {
                                                      controller
                                                          .changeDropDownValue(
                                                        index,
                                                        controller
                                                            .activityData!,
                                                        newValue.toString(),
                                                      );
                                                    },
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (controller.activityData
                                              ?.lineData?[index].value
                                              .toString()
                                              .toLowerCase() ==
                                          "no") ...[
                                        AppString.cmtAndRemark
                                            .boldRobotoTextStyle(fontSize: 16),
                                        (h * 0.015).addHSpace(),
                                        TextFormField(
                                          readOnly: !controller.isEdit,
                                          controller: controller.activityData!
                                              .lineData?[index].controller,
                                          style: textFieldTextStyle,
                                          cursorWidth: 2,
                                          minLines: 5,
                                          maxLines: 5,
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: containerColor,
                                            hintText: AppString.writeHere,
                                            hintStyle: textFieldHintTextStyle,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                        horizontal: w * 0.045)
                                                    .copyWith(top: h * 0.03),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: const BorderSide(
                                                color: Color(0xffE6E6E6),
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: const BorderSide(
                                                color: Color(0xffE6E6E6),
                                              ),
                                            ),
                                          ),
                                        ),
                                        if (controller
                                            .activityData!
                                            .lineData![index]
                                            .imageList
                                            .isNotEmpty) ...[
                                          (h * 0.03).addHSpace(),
                                          GridView.builder(
                                            itemCount: controller
                                                .activityData
                                                ?.lineData?[index]
                                                .imageList
                                                .length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount: 3,
                                                    crossAxisSpacing: w * 0.04,
                                                    mainAxisSpacing: h * 0.018,
                                                    childAspectRatio: 1.2),
                                            itemBuilder: (context, index1) {
                                              return Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                          color: blackColor,
                                                          width: 1.2),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      image: DecorationImage(
                                                          image: controller
                                                                  .activityData
                                                                  ?.lineData?[
                                                                      index]
                                                                  .imageList[
                                                                      index1]
                                                                  .contains(
                                                                      'http')
                                                              ? NetworkImage(controller
                                                                  .activityData
                                                                  ?.lineData?[
                                                                      index]
                                                                  .imageList[index1])
                                                              : FileImage(
                                                                  File(controller
                                                                          .activityData
                                                                          ?.lineData?[
                                                                              index]
                                                                          .imageList[index1] ??
                                                                      ""),
                                                                ) as ImageProvider,
                                                          fit: BoxFit.fill),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    bottom: 1,
                                                    left: 1.1,
                                                    right: 1.1,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) {
                                                            return Dialog(
                                                              shape:
                                                                  const RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .all(
                                                                  Radius
                                                                      .circular(
                                                                          15.0),
                                                                ),
                                                              ),
                                                              backgroundColor:
                                                                  Colors.white,
                                                              child: Container(
                                                                height:
                                                                    h * 0.52,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  border: Border.all(
                                                                      color:
                                                                          blackColor,
                                                                      width:
                                                                          1.2),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              15),
                                                                  image: DecorationImage(
                                                                      image: controller.activityData?.lineData?[index].imageList[index1].contains('http')
                                                                          ? NetworkImage(controller.activityData?.lineData?[index].imageList[index1])
                                                                          : FileImage(
                                                                              File(controller.activityData?.lineData?[index].imageList[index1] ?? ""),
                                                                            ) as ImageProvider,
                                                                      fit: BoxFit.fill),
                                                                ),
                                                                child: Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .topRight,
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      Get.back();
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      height: h *
                                                                          0.052,
                                                                      width: h *
                                                                          0.052,
                                                                      margin: const EdgeInsets
                                                                          .all(
                                                                          10),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        shape: BoxShape
                                                                            .circle,
                                                                        border: Border.all(
                                                                            color:
                                                                                blackColor),
                                                                      ),
                                                                      child:
                                                                          Center(
                                                                        child: const Icon(Icons.close,
                                                                                color: Colors.black)
                                                                            .paddingAll(10),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        );
                                                      },
                                                      child: Container(
                                                        decoration:
                                                            const BoxDecoration(
                                                          color: appColor,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomRight:
                                                                Radius.circular(
                                                                    10),
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    10),
                                                          ),
                                                        ),
                                                        child: Icon(
                                                            Icons
                                                                .remove_red_eye,
                                                            size: h * 0.025,
                                                            color:
                                                                Colors.white),
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: -w * 0.015,
                                                    top: -h * 0.008,
                                                    child: !controller.isEdit
                                                        ? const SizedBox()
                                                        : GestureDetector(
                                                            onTap: () {
                                                              controller
                                                                  .removeImage(
                                                                      index1,
                                                                      index);
                                                            },
                                                            child: assetImage(
                                                                AppAssets
                                                                    .closeIcon,
                                                                height:
                                                                    h * 0.025),
                                                          ),
                                                  ),
                                                ],
                                              );
                                            },
                                          )
                                        ],
                                        if (controller.isEdit) ...[
                                          (h * 0.03).addHSpace(),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: w * 0.18),
                                            child: MaterialButton(
                                              onPressed: () {
                                                controller.capturePhoto(
                                                    index: index,
                                                    context: context);
                                              },
                                              color: Colors.black,
                                              height: h * 0.058,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        right: w * 0.04),
                                                    child: assetImage(
                                                        AppAssets.cameraIcon,
                                                        scale: 2),
                                                  ),
                                                  AppString.capturePhoto
                                                      .boldRobotoTextStyle(
                                                          fontSize: 16,
                                                          fontColor:
                                                              backGroundColor),
                                                ],
                                              ),
                                            ),
                                          ),
                                          (h * 0.018).addHSpace()
                                        ],
                                      ]
                                    ],
                                  );
                                },
                              )
                            : SizedBox(
                                height: h * 0.65,
                                child: const Center(
                                  child: Text(AppString.noChecklistData),
                                ),
                              ),
                        !controller.isEdit
                            ? Container(
                                padding:
                                    EdgeInsets.symmetric(vertical: h * 0.02),
                                margin: EdgeInsets.symmetric(
                                    horizontal: w * 0.02, vertical: h * 0.035),
                                decoration: const BoxDecoration(
                                  color: appColor,
                                ),
                                child: Center(
                                  child: AppString.submitted
                                      .boldRobotoTextStyle(
                                          fontSize: 15,
                                          fontColor: backGroundColor),
                                ),
                              )
                            : Row(
                                children: [
                                  if (preferences.getString(
                                          SharedPreference.userType) !=
                                      "maker") ...[
                                    Expanded(
                                      child: controller.activityData?.lineData
                                                  ?.isNotEmpty ??
                                              false
                                          ? controller.rejectDataApiResponse
                                                      .status ==
                                                  Status.LOADING
                                              ? Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: h * 0.03),
                                                  child: showCircular())
                                              : Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: h * 0.025),
                                                  child: MaterialButton(
                                                    onPressed: () async {
                                                      await controller
                                                          .rejectCheckListController();
                                                    },
                                                    color: redColor,
                                                    height: h * 0.058,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10)),
                                                    child: Center(
                                                      child: AppString.reject
                                                          .boldRobotoTextStyle(
                                                              fontSize: 16,
                                                              fontColor:
                                                                  backGroundColor),
                                                    ),
                                                  ),
                                                )
                                          : const SizedBox(),
                                    ),
                                    (w * 0.03).addWSpace(),
                                  ],
                                  Expanded(
                                    child: controller.activityData?.lineData
                                                ?.isNotEmpty ??
                                            false
                                        ? controller.uploadDataApiResponse
                                                    .status ==
                                                Status.LOADING
                                            ? Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: h * 0.03),
                                                child: showCircular())
                                            : Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: h * 0.025),
                                                child: MaterialButton(
                                                  onPressed: () async {
                                                    await controller
                                                        .uploadCheckListController();
                                                  },
                                                  color: Colors.black,
                                                  height: h * 0.058,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Center(
                                                    child: AppString.submit
                                                        .boldRobotoTextStyle(
                                                            fontSize: 16,
                                                            fontColor:
                                                                backGroundColor),
                                                  ),
                                                ),
                                              )
                                        : const SizedBox(),
                                  ),
                                ],
                              ),
                        (h * 0.02).addHSpace(),
                      ]
                    ],
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
