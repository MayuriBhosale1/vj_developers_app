import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Controller/project_screen_controller.dart';
import 'package:vj_developers_app/View/Constant/app_assets.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Theme/app_layout.dart';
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
  ProjectScreenController projectScreenController = Get.put(ProjectScreenController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Container(
      color: backGroundColor,
      child: Scaffold(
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
                    child: AppString.userCurrentLocation.boldRobotoTextStyle(fontSize: 15),
                  ),
                ],
              ),
            )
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
                    controller: projectScreenController.searchController,
                    hintText: AppString.searchProject,
                  ),
                ),
                Expanded(
                  child: GetBuilder<ProjectScreenController>(
                    builder: (controller) {
                      if (controller.getAssignedProjectResponse.status == Status.LOADING) {
                        return showCircular();
                      } else if (controller.getAssignedProjectResponse.status == Status.COMPLETE) {
                        if (controller.searchDataListOnline.isEmpty) {
                          return const Center(
                            child: Text('No Projects'),
                          );
                        }

                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: MasonryGridView.count(
                              crossAxisSpacing: w * 0.05,
                              mainAxisSpacing: w * 0.05,
                              crossAxisCount: 2,
                              padding: EdgeInsets.only(top: h * 0.02),
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.searchDataListOnline.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(Routes.projectChecklistScreen,
                                        arguments:
                                            controller.searchDataListOnline[index].projectId.toString());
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
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Stack(
                                          children: [
                                            Center(
                                              child: Container(
                                                height: h * 0.12,
                                                width: w * 0.35,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: networkImageShimmer(
                                                    url: controller.searchDataListOnline[index].image
                                                        .toString(),
                                                    w: w * 0.35,
                                                    h: h * 0.12),
                                              ),
                                            ),
                                            Positioned(
                                              child: Padding(
                                                padding: const EdgeInsets.all(7),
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
                                          padding: EdgeInsets.symmetric(vertical: h * 0.011),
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
                                        controller.searchDataListOnline[index].name
                                            .toString()
                                            .boldRobotoTextStyle(
                                                textOverflow: TextOverflow.ellipsis, fontSize: 14),
                                        AppString.locationName.regularRobotoTextStyle(
                                            textOverflow: TextOverflow.ellipsis,
                                            fontSize: 13,
                                            fontColor: greyTextColor)
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      } else if (controller.networkController.isResult == true) {
                        if (controller.searchDataList.isEmpty) {
                          return const Center(
                            child: Text('No Projects'),
                          );
                        }

                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: MasonryGridView.count(
                              crossAxisSpacing: w * 0.05,
                              mainAxisSpacing: w * 0.05,
                              crossAxisCount: 2,
                              padding: EdgeInsets.only(top: h * 0.02),
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.searchDataList.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(Routes.projectChecklistScreen,
                                        arguments: controller.searchDataList[index].projectId.toString());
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
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Stack(
                                          children: [
                                            Center(
                                              child: Container(
                                                height: h * 0.12,
                                                width: w * 0.35,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: networkImageShimmer(
                                                    url: controller.searchDataList[index].image.toString(),
                                                    w: w * 0.35,
                                                    h: h * 0.12),
                                              ),
                                            ),
                                            Positioned(
                                              child: Padding(
                                                padding: const EdgeInsets.all(7),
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
                                          padding: EdgeInsets.symmetric(vertical: h * 0.011),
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
                                        controller.searchDataList[index].name.toString().boldRobotoTextStyle(
                                            textOverflow: TextOverflow.ellipsis, fontSize: 14),
                                        AppString.locationName.regularRobotoTextStyle(
                                            textOverflow: TextOverflow.ellipsis,
                                            fontSize: 13,
                                            fontColor: greyTextColor)
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      } else if (controller.getAssignedProjectResponse.status == Status.ERROR) {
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
                isKeyboardVisible ? const SizedBox() : (h * 0.1).addHSpace(),
              ],
            );
          },
        ),
      ),
    );
  }
}
