import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'HomeScreen/home_screen.dart';

class BottomBarScreen extends StatefulWidget {
  const BottomBarScreen({
    super.key,
  });

  @override
  State<BottomBarScreen> createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomBarScreen> {
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
  ];

  int selector = 0;

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[100]!,
      body: Center(child: _widgetOptions.elementAt(selector)),
      bottomNavigationBar: Container(
        padding:
            EdgeInsets.symmetric(horizontal: w * 0.042, vertical: h * 0.009),
        decoration: const BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
        child: GNav(
          backgroundColor: Colors.black,
          gap: w * 0.025,
          activeColor: appColor,
          iconSize: h * 0.034,
          padding:
              EdgeInsets.symmetric(horizontal: w * 0.038, vertical: h * 0.0145),
          duration: const Duration(milliseconds: 400),
          tabBackgroundColor: const Color(0xffE5EEF5),
          color: Colors.white,
          tabs: const [
            GButton(
              borderRadius: BorderRadius.all(Radius.circular(50)),
              icon: CupertinoIcons.home,
              text: "Home",
            ),
            GButton(
              borderRadius: BorderRadius.all(Radius.circular(50)),
              icon: Icons.dashboard_customize_rounded,
              text: "Dashboard",
            ),
            GButton(
              borderRadius: BorderRadius.all(Radius.circular(50)),
              icon: Icons.notifications_none_sharp,
              text: 'Notification',
            ),
            GButton(
              borderRadius: BorderRadius.all(Radius.circular(50)),
              icon: CupertinoIcons.person_circle,
              text: 'Profile',
            ),
          ],
          selectedIndex: selector,
          onTabChange: (index) {
            setState(
              () {
                selector == index;
              },
            );
          },
        ),
      ),
    );
  }
}
