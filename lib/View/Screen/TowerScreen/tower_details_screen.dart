import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/ResponseModel/constructor_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/get_flat_floor_res_model.dart';
import 'package:vj_developers_app/Api/ResponseModel/offline_get_all_project_flat_floor_data_model.dart';
import 'package:vj_developers_app/Controller/tower_controller.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/responsive.dart';
import 'package:vj_developers_app/View/Utils/app_layout.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/Widgets/back_to_home_button.dart';
import 'package:vj_developers_app/View/Widgets/search_filter_row.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class TowerDetailsScreen extends StatefulWidget {
  const TowerDetailsScreen({super.key});

  @override
  State<TowerDetailsScreen> createState() => _TowerDetailsScreenState();
}

class _TowerDetailsScreenState extends State<TowerDetailsScreen> {
  TowerController towerController = Get.put(TowerController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Container(
      color: backGroundColor,
      child: Scaffold(        floatingActionButton: const CommonBackToHomeButton(),
        backgroundColor: backGroundColor,
        appBar: AppBarWidget(title: AppString.towerDetails.boldRobotoTextStyle(fontSize: 20)),
        body: SafeArea(
          child: GetBuilder<TowerController>(
            builder: (controller) {
              if (controller.getFlatFlorApiResponse.status == Status.LOADING) {
                return showCircular();
              }
              else if (controller.getFlatFlorApiResponse.status == Status.COMPLETE) {
                GetFlatFloorDataResponseModel res = controller.getFlatFlorApiResponse.data;

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        (h * 0.03).addHSpace(),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: h * 0.015, horizontal: w * 0.06),
                          decoration: BoxDecoration(
                            color: containerColor,
                            border: Border.all(
                              color: const Color(0xffE6E6E6),
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    res.towerData!.towerName.toString().boldRobotoTextStyle(fontSize: 24),
                                    (h * 0.005).addHSpace(),
                                    SizedBox(
                                      width: w * 0.42,
                                      child: AppString.projectAddress.regularBarlowTextStyle(fontSize: 12),
                                    )
                                  ],
                                ),
                                CircularStepProgressIndicator(
                                  totalSteps: 10,
                                  stepSize: 10,
                                  currentStep: 9,
                                  padding: 0.05,
                                   height:Responsive.isDesktop(context) ?  h * 0.13: h * 0.1,
                                  width: Responsive.isDesktop(context) ?  h * 0.13: h * 0.1,
                                  selectedColor: greenColor,
                                  unselectedColor: const Color(0xffBCCCBF),
                                  child: Center(
                                    child: '90%'.boldRobotoTextStyle(fontSize: 20),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: Responsive.isDesktop(context) ?  h * 0.028: h * 0.014),
                          child: SearchAndFilterRow(
                            onChanged: (p0) {
                              setState(() {});
                            },
                            controller: controller.searchController,
                            hintText: AppString.searchTower,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                controller.searchController.clear();
                                controller.selectFlatFloor(0);
                              },
                              child: Container(
                                height: Responsive.isDesktop(context) ?  h * 0.068: h * 0.048,
                                width: w * 0.23,
                                decoration: BoxDecoration(
                                  color: controller.select == 0 ? appColor : containerColor,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                  ),
                                ),
                                child: Center(
                                  child: AppString.flat.boldRobotoTextStyle(
                                      fontSize: 16,
                                      fontColor: controller.select == 0 ? backGroundColor : Colors.black),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                controller.searchController.clear();
                                controller.selectFlatFloor(1);
                              },
                              child: Container(
                                height: Responsive.isDesktop(context) ?  h * 0.068: h * 0.048,
                                width: w * 0.23,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                  color: controller.select == 1 ? appColor : containerColor,
                                ),
                                child: Center(
                                  child: AppString.floor.boldRobotoTextStyle(
                                      fontSize: 16,
                                      fontColor: controller.select == 1 ? backGroundColor : Colors.black),
                                ),
                              ),
                            ),
                          ],
                        ),
                        ///
                        Builder(builder: (context) {
                          int flatIndex = res.towerData!.listFlatData!.indexWhere((element) => element.name
                              .toString()
                              .toLowerCase()
                              .contains(controller.searchController.text.toString().toLowerCase()));
                          int floorIndex = res.towerData!.listFloorData!.indexWhere((element) => element.name
                              .toString()
                              .toLowerCase()
                              .contains(controller.searchController.text.toString().toLowerCase()));

                          return (res.towerData!.listFlatData!.isNotEmpty ||
                                  res.towerData!.listFloorData!.isNotEmpty)
                              ? controller.select == 0 && flatIndex < 0
                                  ? SizedBox(
                                      height: h * 0.4,
                                      child: const Center(
                                        child: Text('No flat data available!'),
                                      ),
                                    )
                                  : controller.select == 1 && floorIndex < 0
                                      ? SizedBox(
                                          height: h * 0.4,
                                          child: const Center(
                                            child: Text('No floor data available!'),
                                          ),
                                        )
                                      : GridView.builder(
                                          padding: EdgeInsets.symmetric(vertical: Responsive.isDesktop(context) ?  h * 0.03: h * 0.017),
                                          physics: const NeverScrollableScrollPhysics(),
                                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            childAspectRatio: Responsive.isTablet(context) ? w * 0.00322: w * 0.00512,
                                            crossAxisSpacing: w * 0.045,
                                            mainAxisSpacing: h * 0.02,
                                          ),
                                          shrinkWrap: true,
                                          itemCount: controller.select == 0
                                              ? res.towerData!.listFlatData!.length
                                              : res.towerData!.listFloorData!.length,
                                          itemBuilder: (context, index) {
                                            ListFloor responseData = controller.select == 0
                                                ? res.towerData!.listFlatData![index]
                                                : res.towerData!.listFloorData![index];

                                            if (controller.select == 0
                                                ? res.towerData!.listFlatData![index].name
                                                    .toString()
                                                    .toLowerCase()
                                                    .contains(controller.searchController.text
                                                        .toString()
                                                        .toLowerCase())
                                                : res.towerData!.listFloorData![index].name
                                                    .toString()
                                                    .toLowerCase()
                                                    .contains(controller.searchController.text
                                                        .toString()
                                                        .toLowerCase())) {
                                              return GestureDetector(
                                                onTap: () {
                                                  final data = TowerIdDataModal(
                                                      id: responseData.floorId.toString(),
                                                      towerName: res.towerData!.towerName);

                                                  Get.toNamed(
                                                      controller.select == 0
                                                          ? Routes.flatActivityScreen
                                                          : Routes.floorActivityScreen,
                                                      arguments: {
                                                        "model": data,
                                                        "data": controller.offlineBuildingInfo,
                                                      });
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: const Color(0xffE6E6E6),
                                                    ),
                                                    color: containerColor,
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Center(
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        (h * 0.015).addHSpace(),
                                                        const Spacer(),
                                                        '${responseData.name}'
                                                            .toString()
                                                            .boldRobotoTextStyle(fontSize: 16),
                                                        const Spacer(),
                                                        Padding(
                                                          padding: EdgeInsets.symmetric(horizontal: h * 0.012)
                                                              .copyWith(bottom: h * 0.015),
                                                          child: StepProgressIndicator(
                                                            totalSteps: 5,
                                                            roundedEdges: const Radius.circular(10),
                                                            currentStep: 2,
                                                            unselectedSize: h * 0.007,
                                                            size: h * 0.007,
                                                            selectedColor: greenColor,
                                                            unselectedColor: lightGreyColor,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } else {
                                              return const SizedBox();
                                            }
                                          },
                                        )
                              : (res.towerData!.listFlatData!.isEmpty && controller.select == 0)
                                  ? SizedBox(
                                      height: h * 0.4,
                                      child: const Center(
                                        child: Text('No flat data available!'),
                                      ),
                                    )
                                  : SizedBox(
                                      height: h * 0.4,
                                      child: const Center(
                                        child: Text('No floor data available!'),
                                      ),
                                    );
                        }),
                      ],
                    ),
                  ),
                );
              }
              else if (controller.networkController.isResult == true) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        (h * 0.03).addHSpace(),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: h * 0.015, horizontal: w * 0.06),
                          decoration: BoxDecoration(
                            color: containerColor,
                            border: Border.all(
                              color: const Color(0xffE6E6E6),
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    (controller.offlineBuildingInfo?.name ?? "")
                                        .toString()
                                        .boldRobotoTextStyle(fontSize: 24),
                                    (h * 0.005).addHSpace(),
                                    SizedBox(
                                      width: w * 0.42,
                                      child: AppString.projectAddress.regularBarlowTextStyle(fontSize: 12),
                                    )
                                  ],
                                ),
                                CircularStepProgressIndicator(
                                  totalSteps: 10,
                                  stepSize: 10,
                                  currentStep: 9,
                                  padding: 0.05,
                                   height:Responsive.isDesktop(context) ?  h * 0.13: h * 0.1,
                                  width: Responsive.isDesktop(context) ?  h * 0.13: h * 0.1,
                                  selectedColor: greenColor,
                                  unselectedColor: const Color(0xffBCCCBF),
                                  child: Center(
                                    child: '90%'.boldRobotoTextStyle(fontSize: 20),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: Responsive.isDesktop(context) ?  h * 0.028: h * 0.014),
                          child: SearchAndFilterRow(
                            onChanged: (p0) {
                              setState(() {});
                            },
                            controller: controller.searchController,
                            hintText: AppString.searchTower,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                controller.searchController.clear();
                                controller.selectFlatFloor(0);
                              },
                              child: Container(
                                height: Responsive.isDesktop(context) ?  h * 0.068: h * 0.048,
                                width: w * 0.23,
                                decoration: BoxDecoration(
                                  color: controller.select == 0 ? appColor : containerColor,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                  ),
                                ),
                                child: Center(
                                  child: AppString.flat.boldRobotoTextStyle(
                                      fontSize: 16,
                                      fontColor: controller.select == 0 ? backGroundColor : Colors.black),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                controller.searchController.clear();
                                controller.selectFlatFloor(1);
                              },
                              child: Container(
                                height: Responsive.isDesktop(context) ?  h * 0.068: h * 0.048,
                                width: w * 0.23,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                  color: controller.select == 1 ? appColor : containerColor,
                                ),
                                child: Center(
                                  child: AppString.floor.boldRobotoTextStyle(
                                      fontSize: 16,
                                      fontColor: controller.select == 1 ? backGroundColor : Colors.black),
                                ),
                              ),
                            ),
                          ],
                        ),
                        ///
                        Builder(builder: (context) {
                          int? flatIndex = controller.offlineBuildingInfo?.flatDetails!.indexWhere(
                              (element) => element.first.name
                                  .toString()
                                  .toLowerCase()
                                  .contains(controller.searchController.text.toString().toLowerCase()));
                          int? floorIndex = controller.offlineBuildingInfo?.foorDetails!.indexWhere(
                              (element) => element.first.name
                                  .toString()
                                  .toLowerCase()
                                  .contains(controller.searchController.text.toString().toLowerCase()));

                          return ((controller.offlineBuildingInfo!.flatDetails!.isNotEmpty) ||
                                  (controller.offlineBuildingInfo!.foorDetails!.isNotEmpty))
                              ? controller.select == 0 && (flatIndex ?? 0) < 0
                                  ? SizedBox(
                                      height: h * 0.4,
                                      child: const Center(
                                        child: Text('No flat data available!'),
                                      ),
                                    )
                                  : controller.select == 1 && floorIndex! < 0
                                      ? SizedBox(
                                          height: h * 0.4,
                                          child: const Center(
                                            child: Text('No floor data available!'),
                                          ),
                                        )
                                      : GridView.builder(
                            padding: EdgeInsets.symmetric(vertical: Responsive.isDesktop(context) ?  h * 0.03: h * 0.017),
                                          physics: const NeverScrollableScrollPhysics(),
                                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            childAspectRatio: Responsive.isTablet(context) ? w * 0.00322: w * 0.00512,
                                            crossAxisSpacing: w * 0.045,
                                            mainAxisSpacing: h * 0.02,
                                          ),
                                          shrinkWrap: true,
                                          itemCount: controller.select == 0
                                              ? controller.offlineBuildingInfo?.flatDetails?.length
                                              : controller.offlineBuildingInfo?.foorDetails?.length,
                                          itemBuilder: (context, index) {
                                            OfflineFoorDetail? resFloor;
                                            OfflineFlatDetail? resFlat;

                                            if (controller.offlineBuildingInfo!.foorDetails!.isNotEmpty) {
                                              resFloor =
                                                  controller.offlineBuildingInfo?.foorDetails![index].first;
                                            }

                                            if (controller.offlineBuildingInfo!.flatDetails!.isNotEmpty) {
                                              resFlat =
                                                  controller.offlineBuildingInfo?.flatDetails?[index].first;
                                            }

                                            if (controller.select == 0
                                                ? controller
                                                    .offlineBuildingInfo!.flatDetails![index].first.name
                                                    .toString()
                                                    .toLowerCase()
                                                    .contains(controller.searchController.text
                                                        .toString()
                                                        .toLowerCase())
                                                : controller
                                                    .offlineBuildingInfo!.foorDetails![index].first.name
                                                    .toString()
                                                    .toLowerCase()
                                                    .contains(controller.searchController.text
                                                        .toString()
                                                        .toLowerCase())) {
                                              return GestureDetector(
                                                onTap: () {
                                                  final data = TowerIdDataModal(
                                                      id: controller.select == 0
                                                          ? resFlat?.id.toString()
                                                          : resFloor?.id.toString(),
                                                      towerName: controller.offlineBuildingInfo?.name);

                                                  Get.toNamed(
                                                      controller.select == 0
                                                          ? Routes.flatActivityScreen
                                                          : Routes.floorActivityScreen,
                                                      arguments: {
                                                        "model": data,
                                                        "data": controller.offlineBuildingInfo,
                                                      });
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: const Color(0xffE6E6E6),
                                                    ),
                                                    color: containerColor,
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Center(
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        (h * 0.015).addHSpace(),
                                                        const Spacer(),
                                                        '${controller.select == 0 ? resFlat?.name : resFloor?.name}'
                                                            .toString()
                                                            .boldRobotoTextStyle(fontSize: 16),
                                                        const Spacer(),
                                                        Padding(
                                                          padding: EdgeInsets.symmetric(horizontal: h * 0.012)
                                                              .copyWith(bottom: h * 0.015),
                                                          child: StepProgressIndicator(
                                                            totalSteps: 5,
                                                            roundedEdges: const Radius.circular(10),
                                                            currentStep: 2,
                                                            unselectedSize: h * 0.007,
                                                            size: h * 0.007,
                                                            selectedColor: greenColor,
                                                            unselectedColor: lightGreyColor,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } else {
                                              return const SizedBox();
                                            }
                                          },
                                        )
                              : ((controller.offlineBuildingInfo!.flatDetails!.isEmpty) &&
                                      controller.select == 0)
                                  ? SizedBox(
                                      height: h * 0.4,
                                      child: const Center(
                                        child: Text('No flat data available!'),
                                      ),
                                    )
                                  : SizedBox(
                                      height: h * 0.4,
                                      child: const Center(
                                        child: Text('No floor data available!'),
                                      ),
                                    );
                        }),
                      ],
                    ),
                  ),
                );
              }
              else if (controller.getFlatFlorApiResponse.status == Status.ERROR) {
                return const Center(child: Text('Server Error'));
              }
              else {
                controller.getData();
                return const Center(child: Text('Something went wrong'));
              }
            },
          ),
        ),
      ),
    );
  }
}
