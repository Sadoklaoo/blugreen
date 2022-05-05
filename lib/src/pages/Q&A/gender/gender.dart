import 'package:bluegreen_app/src/pages/Q&A/gender/gender_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GenderScreen extends StatelessWidget {
  final controller = Get.find<GenderController>();

  GenderScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Container(
          height: MediaQuery.of(context).size.height,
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
                child: Text(
                  "Vous êtes ?",
                  style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontSize: 20.sp,
                      letterSpacing: -0.5,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: 53.h,
              ),
              buildListRadio(),
              SizedBox(
                height: 130.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.0.w),
                child: Center(
                  child: Text(
                    "Répondez à notre séries de question pour découvrir des produits adaptés à vos besoins, allergies et préoccupations",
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
                height: 23.h,
              ),
              CustomWidget().buildDots(3),
              SizedBox(
                height: 16.h,
              ),
              CustomWidget().buildButton("/spec_allergy", 'Suivant')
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
          CustomWidget().buildListTileRadio(
              controller, 'assets/icons/blue_icon.svg', "Un Homme", 0),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 25.0.h),
            child: CustomWidget().buildListTileRadio(
                controller, 'assets/icons/green_icon.svg', "Une Femme", 1),
          ),
          CustomWidget().buildListTileRadio(controller,
              'assets/icons/blue_green_icon.svg', "Ne veux pas préciser", 2),
        ],
      ),
    );
  }
}
