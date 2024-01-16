import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/dashboard_screen.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/home_screen.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/notification_screen.dart';
import 'package:vj_developers_app/View/Screen/BottomBarScreen/profile_screen.dart';
import '../Constant/app_assets.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({Key? key}) : super(key: key);

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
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
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.exit_to_app, color: Colors.white),
        onPressed: () {
          preferences.logOut();
        },
      ),
      resizeToAvoidBottomInset: false,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(
            bottomBarPages.length, (index) => bottomBarPages[index]),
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
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
          ),
          BottomBarItem(
            inActiveItem: SvgPicture.asset(
              AppAssets.bottom3,
              colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
            ),
            activeItem: SvgPicture.asset(
              AppAssets.bottom3,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
          ),
          BottomBarItem(
            inActiveItem: SvgPicture.asset(
              AppAssets.bottom4,
              colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
            ),
            activeItem: SvgPicture.asset(
              AppAssets.bottom4,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
          ),
        ],
        onTap: (index) {
          _pageController.jumpToPage(index);
        },
      ),
    );
  }
}
