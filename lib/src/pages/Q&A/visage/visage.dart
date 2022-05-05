import 'package:bluegreen_app/src/pages/Q&A/visage/visage_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class VisageScreen extends StatelessWidget {
  final controller = Get.find<VisageController>();

  VisageScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          color: ThemeColors.primaryColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 60.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 28.0),
                    child: SvgPicture.asset("assets/icons/long_arrow_left.svg"),
                  ),
                  CustomWidget().buildSkipButton(),
                ],
              ),
              SizedBox(
                height: 29.h,
              ),
              Stack(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 27.w),
                            child: Text(
                              "SOINS VISAGE",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  color: ThemeColors.whiteColor,
                                  fontSize: 13.sp,
                                  fontFamily: "Poppins",
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                          SizedBox(
                            height: 19.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 27.w),
                            child: SizedBox(
                              width: 161.w,
                              child: Text(
                                "Quelles sont vos préoccupations ?",
                                textAlign: TextAlign.left,
                                maxLines: 2,
                                style: TextStyle(
                                    color: ThemeColors.whiteColor,
                                    fontSize: 18.sp,
                                    letterSpacing: -0.5,
                                    fontFamily: "Poppins",
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 27.w),
                        child: SvgPicture.asset("assets/icons/face_icon.svg"),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 159.0.h),
                    child: buildListRadio(),
                  ),
                ],
              ),
              //  buildListRadio(),
              SizedBox(
                height: 47.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.0.w),
                child: Center(
                  child: Text(
                    "Répondez à notre séries de question pour qu’on optimise votre expérience utilisateur !",
                    style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontSize: 14.sp,
                      letterSpacing: -0.5,
                      fontFamily: "Source Serif Pro",
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(
                height: 43.h,
              ),
              CustomWidget().buildDots(7.0),
              SizedBox(
                height: 16.h,
              ),
              CustomWidget().buildButton("/besoin", "Suivant"),
              SizedBox(
                height: 29.h,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Build List Radio
  Widget buildListRadio() {
    return Center(
      child: Column(
        children: [
          CustomWidget().buildListTileCheckbox('assets/icons/blue_icon.svg',
              "Visage", controller.visageChecked, controller),
          CustomWidget().buildListTileCheckbox('assets/icons/blue_icon.svg',
              "Cheveux", controller.cheveuxChecked, controller),
          CustomWidget().buildListTileCheckbox('assets/icons/blue_icon.svg',
              "Corps", controller.corpsChecked, controller),
          CustomWidget().buildListTileCheckbox('assets/icons/blue_icon.svg',
              "Bébé", controller.bebeChecked, controller),
          CustomWidget().buildListTileCheckbox('assets/icons/blue_icon.svg',
              "Complément Alimentaire", controller.compChecked, controller),
        ],
      ),
    );
  }
}
