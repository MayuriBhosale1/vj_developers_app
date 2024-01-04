import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_painter/image_painter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vj_developers_app/View/Constant/app_assets.dart';
import 'package:vj_developers_app/View/Constant/app_color.dart';
import 'package:vj_developers_app/View/Constant/app_string.dart';
import 'package:vj_developers_app/View/Widgets/app_bar.dart';
import 'package:vj_developers_app/View/utils/extension.dart';

class ImageCaptureScreen extends StatefulWidget {
  const ImageCaptureScreen({super.key});

  @override
  State<ImageCaptureScreen> createState() => _ImageCaptureScreenState();
}

class _ImageCaptureScreenState extends State<ImageCaptureScreen> {
  final _imageKey = GlobalKey<ImagePainterState>();
  bool isEdit = false;

  void saveImage() async {
    final image = await _imageKey.currentState?.exportImage();
    final directory = (await getApplicationDocumentsDirectory()).path;
    await Directory('$directory/sample').create(recursive: true);
    final fullPath =
        '$directory/sample/${DateTime.now().millisecondsSinceEpoch}.png';
    final imgFile = File(fullPath);
    log('fullPath---------->>>>>>>>$fullPath');

    if (image != null) {
      imgFile.writeAsBytesSync(image);

      log('imgFile---------->>>>>>>>$imgFile');
    }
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
            centerTitle: true,
            title: Padding(
              padding: EdgeInsets.only(top: h * 0.012),
              child: 'Flat 103'.boldRobotoTextStyle(fontSize: 20),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              '6:45 PM'.boldRobotoTextStyle(fontSize: 17),
              Container(
                height: h * 0.65,
                margin: EdgeInsets.symmetric(
                    vertical: h * 0.03, horizontal: w * 0.04),
                decoration: BoxDecoration(
                  // borderRadius: BorderRadius.circular(16),
                  color: containerColor,
                ),
                child: isEdit
                    ? ImagePainter.file(
                        File(Get.arguments),
                        key: _imageKey,
                        initialPaintMode: PaintMode.line,
                        scalable: true,
                        initialStrokeWidth: 2,
                        textDelegate: TextDelegate(),
                      )
                    : Image.file(
                        File(Get.arguments),
                      ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          saveImage();
                        },
                        child: Container(
                          height: h * 0.075,
                          width: h * 0.075,
                          decoration: const BoxDecoration(
                              color: appColor, shape: BoxShape.circle),
                          child: Center(
                            child: assetImage(AppAssets.cameraIcon, scale: 2),
                            // Image.asset(AppAssets.cameraIcon, scale: 2),
                          ),
                        ),
                      ),
                      8.0.addHSpace(),
                      AppString.capturePhotos.regularBarlowTextStyle(
                        fontSize: 13,
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                  (w * 0.2).addWSpace(),
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          isEdit = true;
                          setState(() {});
                        },
                        child: Container(
                          height: h * 0.075,
                          width: h * 0.075,
                          decoration: const BoxDecoration(
                              color: appColor, shape: BoxShape.circle),
                          child: Center(
                            child: assetImage(AppAssets.editIcon, scale: 2),
                            // Image.asset(AppAssets.editIcon, scale: 2),
                          ),
                        ),
                      ),
                      8.0.addHSpace(),
                      AppString.penRemark.regularBarlowTextStyle(
                        fontSize: 13,
                        textAlign: TextAlign.center,
                      )
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
