import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/ResponseModel/project_screen_res_model.dart';
import 'package:vj_developers_app/Controller/project_screen_controller.dart';
import 'package:vj_developers_app/View/Constant/app_assets.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Theme/app_layout.dart';
import 'package:vj_developers_app/View/Utils/app_routes.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/Widgets/bottom_bar.dart';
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

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Container(
      color: backGroundColor,
      child: SafeArea(
        child: Scaffold(
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.black,
            child: const Icon(Icons.exit_to_app, color: Colors.white),
            onPressed: () {
              preferences.logOut();
            },
          ),
          appBar: AppBarWidget(
            leading: false,
            centerTitle: false,
            title: AppString.projects.boldRobotoTextStyle(fontSize: 20),
            action: [
              Padding(
                padding: EdgeInsets.only(right: w * 0.06),
                child: Row(
                  children: [
                    const Icon(Icons.my_location, color: appColor),
                    (w * 0.022).addWSpace(),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: AppString.userCurrentLocation
                          .boldRobotoTextStyle(fontSize: 15),
                    ),
                  ],
                ),
              )
            ],
          ),
          backgroundColor: scaffoldColor,
          body: Column(
            children: [
              (h * 0.03).addHSpace(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                child: SearchAndFilterRow(
                  onChanged: (p0) {
                    setState(() {});
                  },
                  controller: projectScreenController.searchController,
                  hintText: AppString.searchProject,
                ),
              ),
              Expanded(
                child: GetBuilder<ProjectScreenController>(
                  builder: (controller) {
                    if (controller.getAssignedProjectResponse.status ==
                        Status.LOADING) {
                      return showCircular();
                    } else if (controller.getAssignedProjectResponse.status ==
                        Status.COMPLETE) {
                      AssignedProjectResponseModel res =
                          controller.getAssignedProjectResponse.data;

                      int index = res.projectData!.indexWhere((element) =>
                          element.name.toString().toLowerCase().contains(
                              projectScreenController.searchController.text
                                  .toString()
                                  .toLowerCase()));

                      if (res.projectData!.isEmpty ||
                          res.projectData == null ||
                          index < 0) {
                        return const Center(
                          child: Text('No Projects'),
                        );
                      }

                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: GridView.builder(
                            padding: EdgeInsets.symmetric(vertical: h * 0.02),
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: res.projectData?.length ?? 0,
                            shrinkWrap: true,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: h * 0.022,
                              crossAxisSpacing: w * 0.055,
                              childAspectRatio: 0.86,
                            ),
                            itemBuilder: (context, index) {
                              if (res.projectData![index].name!
                                  .toString()
                                  .toLowerCase()
                                  .contains(projectScreenController
                                      .searchController.text
                                      .toString()
                                      .toLowerCase())) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(Routes.projectChecklistScreen,
                                        arguments: res
                                            .projectData?[index].projectId
                                            .toString());
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(w * 0.026),
                                    decoration: BoxDecoration(
                                      color: containerColor,
                                      borderRadius: BorderRadius.circular(10),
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
                                                height: h * 0.12,
                                                width: w * 0.35,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: networkImageShimmer(
                                                    url: res.projectData![index]
                                                        .image
                                                        .toString(),
                                                    w: w * 0.35,
                                                    h: h * 0.12),
                                              ),
                                            ),
                                            Positioned(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(7),
                                                child: Align(
                                                  alignment: Alignment.topLeft,
                                                  child: CircleAvatar(
                                                    backgroundColor: greenColor,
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
                                                const Radius.circular(10),
                                            currentStep: 2,
                                            unselectedSize: h * 0.007,
                                            size: h * 0.007,
                                            selectedColor: greenColor,
                                            unselectedColor: lightGreyColor,
                                          ),
                                        ),
                                        Expanded(
                                          child: res.projectData![index].name
                                              .toString()
                                              .boldRobotoTextStyle(
                                                  textOverflow:
                                                      TextOverflow.ellipsis,
                                                  fontSize: 14),
                                        ),
                                        AppString.locationName
                                            .regularRobotoTextStyle(
                                                textOverflow:
                                                    TextOverflow.ellipsis,
                                                fontSize: 13,
                                                fontColor: greyTextColor)
                                      ],
                                    ),
                                  ),
                                );
                              } else {
                                return const SizedBox();
                              }
                            },
                          ),
                        ),
                      );
                    } else if (controller.getAssignedProjectResponse.status ==
                        Status.ERROR) {
                      return const Center(child: Text('Server Error'));
                    } else {
                      return const Center(child: Text('Something went wrong'));
                    }
                  },
                ),
              ),
            ],
          ),
          bottomNavigationBar: const AppBottomBar(),
        ),
      ),
    );
  }
}
