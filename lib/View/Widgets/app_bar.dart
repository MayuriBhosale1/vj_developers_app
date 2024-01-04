import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? action;
  final bool centerTitle;
  final Widget? title;
  final bool? leading;

  const AppBarWidget({
    super.key,
    this.action,
    this.centerTitle = true,
    this.leading,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return AppBar(
      actions: action,
      backgroundColor: backGroundColor,
      elevation: 3,
      centerTitle: centerTitle,
      title: title,
      titleSpacing: 0,
      leadingWidth: leading == false ? w * 0.06 : w * 0.15,
      leading: leading == false
          ? Container()
          : IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Padding(
                padding: EdgeInsets.only(left: w * 0.03),
                child: const Icon(Icons.arrow_back_ios,
                    size: 22, color: Colors.black),
              ),
            ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(Get.height * 0.065);
}
