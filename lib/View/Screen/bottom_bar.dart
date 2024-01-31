import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Controller/network_controller.dart';
import 'package:vj_developers_app/Controller/offline_data_controller.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/dashboard_screen.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/home_screen.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/notification_screen.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/profile_screen.dart';
import 'package:vj_developers_app/View/Utils/extension.dart';

import '../Constant/app_assets.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({Key? key}) : super(key: key);

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  OfflineDatController offlineDatController = Get.put(OfflineDatController());

  final _pageController = PageController(initialPage: 0);
  final _controller = NotchBottomBarController(index: 0);

  int maxCount = 5;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  final List<Widget> bottomBarPages = [
    const HomeScreen(),
    const DashboardScreen(),
    const NotificationScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: false,
          body: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(bottomBarPages.length, (index) => bottomBarPages[index]),
          ),
          extendBody: true,
          bottomNavigationBar: AnimatedNotchBottomBar(
            notchBottomBarController: _controller,
            color: Colors.white,
            showLabel: false,
            notchColor: Colors.black87,
            removeMargins: false,
            bottomBarWidth: MediaQuery.of(context).size.width,
            durationInMilliSeconds: 300,
            bottomBarItems: [
              const BottomBarItem(
                inActiveItem: Icon(
                  CupertinoIcons.home,
                  color: Colors.black,
                ),
                activeItem: Icon(
                  CupertinoIcons.home,
                  color: Colors.white,
                ),
              ),
              BottomBarItem(
                inActiveItem: SvgPicture.asset(
                  AppAssets.bottom2,
                  colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
                ),
                activeItem: SvgPicture.asset(
                  AppAssets.bottom2,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              BottomBarItem(
                inActiveItem: SvgPicture.asset(
                  AppAssets.bottom3,
                  colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
                ),
                activeItem: SvgPicture.asset(
                  AppAssets.bottom3,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              BottomBarItem(
                inActiveItem: SvgPicture.asset(
                  AppAssets.bottom4,
                  colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
                ),
                activeItem: SvgPicture.asset(
                  AppAssets.bottom4,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
            ],
            onTap: (index) {
              _pageController.jumpToPage(index);
            },
          ),
        ),
        GetBuilder<OfflineDatController>(
          builder: (controller) {
            return controller.getOfflineProjectDataApiResponse.status == Status.LOADING ||
                    controller.getOfflineProjectTowerChecklistDataApiResponse.status == Status.LOADING ||
                    controller.getOfflineProjectFlatFloorDataApiResponse.status == Status.LOADING
                ? Center(
                    child: Container(
                      color: Colors.black.withOpacity(0.6),
                      height: h,
                      width: w,
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: w * 0.05, horizontal: w * 0.06),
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
                                child: AppString.waitWhileGettingData.regularRobotoTextStyle(fontSize: 15),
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
  }
}
