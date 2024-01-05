import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_painter/image_painter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vj_developers_app/Controller/edit_activity_controller.dart';
import 'package:vj_developers_app/View/Constant/app_assets.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class ImageCaptureScreen extends StatefulWidget {
  final File image;
  final String title;
  const ImageCaptureScreen(
      {super.key, required this.image, required this.title});

  @override
  State<ImageCaptureScreen> createState() => _ImageCaptureScreenState();
}

class _ImageCaptureScreenState extends State<ImageCaptureScreen> {
  EditActivityController editActivityController = Get.find();
  final _imageKey = GlobalKey<ImagePainterState>();
  bool isEdit = false;

  // void saveImage() async {
  //   // final image = await _imageKey.currentState?.exportImage();
  //
  //   final directory = (await getApplicationDocumentsDirectory()).path;
  //   await Directory('$directory/sample').create(recursive: true);
  //   editActivityController.imgFile =
  //       '$directory/sample/${DateTime.now().millisecondsSinceEpoch}.png';
  //   // final imgFile = File(editActivityController.imgFile.toString());
  //   // Navigator.pop(context);
  // }

  void saveImage() async {
    final image = await _imageKey.currentState?.exportImage();
    final directory = (await getApplicationDocumentsDirectory()).path;
    await Directory(directory).create(recursive: true);
    final fullPath = '$directory${DateTime.now().millisecondsSinceEpoch}.png';
    final imgFile = File(fullPath);
    if (image != null) {
      imgFile.writeAsBytesSync(image);
      editActivityController.imgFile = fullPath;
      if (!mounted) return;
    } else {
      editActivityController.imgFile = widget.image.path;
      if (!mounted) return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Container(
      color: backGroundColor,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: backGroundColor,
          appBar: AppBarWidget(
            leadingIcon: IconButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              icon: Padding(
                padding: EdgeInsets.only(left: w * 0.03),
                child: const Icon(Icons.arrow_back_ios,
                    size: 22, color: Colors.black),
              ),
            ),
            centerTitle: true,
            title: Padding(
              padding: EdgeInsets.only(top: h * 0.012),
              child: widget.title.boldRobotoTextStyle(fontSize: 20),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: h * 0.65,
                margin: EdgeInsets.symmetric(
                    vertical: h * 0.03, horizontal: w * 0.04),
                decoration: BoxDecoration(
                  color: containerColor,
                ),
                child: isEdit
                    ? ImagePainter.file(
                        widget.image,
                        key: _imageKey,
                        initialPaintMode: PaintMode.freeStyle,
                        scalable: true,
                        initialStrokeWidth: 2,
                        textDelegate: TextDelegate(),
                      )
                    : Image.file(widget.image),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      saveImage();
                    },
                    child: Column(
                      children: [
                        Container(
                          height: h * 0.075,
                          width: h * 0.075,
                          decoration: const BoxDecoration(
                              color: appColor, shape: BoxShape.circle),
                          child: Center(
                            child: assetImage(AppAssets.cameraIcon, scale: 2),
                          ),
                        ),
                        8.0.addHSpace(),
                        AppString.sameImage.regularBarlowTextStyle(
                          fontSize: 13,
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
                  ),
                  (w * 0.2).addWSpace(),
                  GestureDetector(
                    onTap: () {
                      isEdit = !isEdit;
                      setState(() {});
                    },
                    child: Column(
                      children: [
                        Container(
                          height: h * 0.075,
                          width: h * 0.075,
                          decoration: const BoxDecoration(
                              color: appColor, shape: BoxShape.circle),
                          child: Center(
                            child: !isEdit
                                ? assetImage(AppAssets.editIcon, scale: 2)
                                : const Icon(Icons.cancel_outlined,
                                    color: Colors.white),
                          ),
                        ),
                        8.0.addHSpace(),
                        !isEdit
                            ? AppString.penRemark.regularBarlowTextStyle(
                                fontSize: 13,
                                textAlign: TextAlign.center,
                              )
                            : AppString.cancel.regularBarlowTextStyle(
                                fontSize: 13,
                                textAlign: TextAlign.center,
                              )
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
