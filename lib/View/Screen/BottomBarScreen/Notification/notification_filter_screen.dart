import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/responsive.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/Notification/notification_controller.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class NotificationFilterScreen extends StatefulWidget {
  const NotificationFilterScreen({super.key});

  @override
  State<NotificationFilterScreen> createState() =>
      _NotificationFilterScreenState();
}

class _NotificationFilterScreenState extends State<NotificationFilterScreen> {
  NotificationController notificationController = Get.find();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Container(
      color: backGroundColor,
      child: Scaffold(
        backgroundColor: backGroundColor,
        appBar: AppBarWidget(
          title: AppString.filter.boldRobotoTextStyle(fontSize: 20),
        ),
        body: SafeArea(
          child: SizedBox(
            width: w,
            child: GetBuilder<NotificationController>(
              builder: (controller) {
                return Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          (h * 0.08).addHSpace(),

                          /// Work - Material Inspection
                          (AppString.selectInspection)
                              .regularRobotoTextStyle(fontSize: 16),
                          (h * 0.02).addHSpace(),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  controller.selectInspections(0);
                                },
                                child: Container(
                                  height: Responsive.isDesktop(context)
                                      ? h * 0.068
                                      : h * 0.048,
                                  width: w * 0.43,
                                  decoration: BoxDecoration(
                                    color: controller.selectInspection == 0
                                        ? appColor
                                        : containerColor,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      bottomLeft: Radius.circular(10),
                                    ),
                                  ),
                                  child: Center(
                                    child: AppString.work.boldRobotoTextStyle(
                                        fontSize: 16,
                                        fontColor:
                                            controller.selectInspection == 0
                                                ? backGroundColor
                                                : Colors.black),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  controller.selectInspections(1);
                                },
                                child: Container(
                                  height: Responsive.isDesktop(context)
                                      ? h * 0.068
                                      : h * 0.048,
                                  width: w * 0.43,
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(10),
                                      bottomRight: Radius.circular(10),
                                    ),
                                    color: controller.selectInspection == 1
                                        ? appColor
                                        : containerColor,
                                  ),
                                  child: Center(
                                    child: AppString.material
                                        .boldRobotoTextStyle(
                                            fontSize: 16,
                                            fontColor:
                                                controller.selectInspection == 1
                                                    ? backGroundColor
                                                    : Colors.black),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          (h * 0.05).addHSpace(),

                          /// Pending - Completed Status
                          (AppString.selectStatus)
                              .regularRobotoTextStyle(fontSize: 16),
                          (h * 0.02).addHSpace(),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  controller.selectInspectionStatus(0);
                                },
                                child: Container(
                                  height: Responsive.isDesktop(context)
                                      ? h * 0.068
                                      : h * 0.048,
                                  width: w * 0.43,
                                  decoration: BoxDecoration(
                                    color: controller.selectStatus == 0
                                        ? appColor
                                        : containerColor,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      bottomLeft: Radius.circular(10),
                                    ),
                                  ),
                                  child: Center(
                                    child: AppString.pending
                                        .boldRobotoTextStyle(
                                            fontSize: 16,
                                            fontColor:
                                                controller.selectStatus == 0
                                                    ? backGroundColor
                                                    : Colors.black),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  controller.selectInspectionStatus(1);
                                },
                                child: Container(
                                  height: Responsive.isDesktop(context)
                                      ? h * 0.068
                                      : h * 0.048,
                                  width: w * 0.43,
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(10),
                                      bottomRight: Radius.circular(10),
                                    ),
                                    color: controller.selectStatus == 1
                                        ? appColor
                                        : containerColor,
                                  ),
                                  child: Center(
                                    child: AppString.completed
                                        .boldRobotoTextStyle(
                                            fontSize: 16,
                                            fontColor:
                                                controller.selectStatus == 1
                                                    ? backGroundColor
                                                    : Colors.black),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              Expanded(
                                child: MaterialButton(
                                  onPressed: () async {
                                    controller.clearFilter();
                                    Get.back();
                                  },
                                  color: Colors.black,
                                  height: Responsive.isDesktop(context)
                                      ? h * 0.078
                                      : h * 0.058,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Center(
                                    child: AppString.clear.boldRobotoTextStyle(
                                        fontSize: 16,
                                        fontColor: backGroundColor),
                                  ),
                                ),
                              ),
                              (w * 0.021).addWSpace(),
                              Expanded(
                                child: MaterialButton(
                                  onPressed: () {
                                    controller.applyFilter();
                                  },
                                  color: appColor,
                                  height: Responsive.isDesktop(context)
                                      ? h * 0.078
                                      : h * 0.058,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Center(
                                    child: AppString.apply.boldRobotoTextStyle(
                                        fontSize: 16,
                                        fontColor: backGroundColor),
                                  ),
                                ),
                              )
                            ],
                          ),
                          (h * 0.032).addHSpace(),
                        ],
                      ),
                    ),

                    /// Show Circular
                    // controller.getTowerNCApiResponse.status == Status.LOADING ||
                    //         controller.getFlatNcApiResponse.status ==
                    //             Status.LOADING ||
                    //         controller.getFloorNCApiResponse.status ==
                    //             Status.LOADING ||
                    //         controller.getFloorAcNCApiResponse.status ==
                    //             Status.LOADING ||
                    //         controller.getFloorAcTypeNCApiResponse.status ==
                    //             Status.LOADING ||
                    //         controller.getFloorChecklistNCApiResponse.status ==
                    //             Status.LOADING ||
                    //         controller.getFlatAcNCApiResponse.status ==
                    //             Status.LOADING ||
                    //         controller.getFlatAcTypeNCApiResponse.status ==
                    //             Status.LOADING ||
                    //         controller.getFlatChecklistNcApiResponse.status ==
                    //             Status.LOADING
                    //     ? Container(
                    //         color: Colors.grey.withOpacity(0.2),
                    //         child: showCircular(),
                    //       )
                    //     : const SizedBox()
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
