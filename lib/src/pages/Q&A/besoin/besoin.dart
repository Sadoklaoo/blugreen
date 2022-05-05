import 'package:bluegreen_app/src/pages/Q&A/besoin/besoin_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BesoinScreen extends StatelessWidget {
  final controller = Get.find<BesoinController>();

  BesoinScreen({Key? key}) : super(key: key);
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
              CustomWidget().buildSkipButton(),
              SizedBox(
                height: 63.h,
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 100.w),
                  child: Text(
                    "Quels sont vos Besoins précis ?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: ThemeColors.whiteColor,
                        fontSize: 20.sp,
                        letterSpacing: -0.5,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              SizedBox(
                height: 42.h,
              ),
              buildListRadio(),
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
              CustomWidget().buildButton("/visage", "Suivant"),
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
