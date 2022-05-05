import 'package:bluegreen_app/src/pages/Q&A/spec_allergy/spec_allergy_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SpecAllergyScreen extends StatelessWidget {
  final controller = Get.find<SpecAllergyController>();

  SpecAllergyScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: ThemeColors.primaryAccentColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 60.h,
              ),
              CustomWidget().buildSkipButtonReverse(),
              SizedBox(
                height: 63.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0.w),
                child: Center(
                  child: Text(
                    "Avez-vous des allergies spécifiques ?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: ThemeColors.blackColor,
                        fontSize: 20.sp,
                        letterSpacing: -0.5,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              SizedBox(
                height: 25.h,
              ),
              buildListRadio(),
              SizedBox(
                height: 204.h,
              ),
              CustomWidget().buildDotsReverseColors(4),
              SizedBox(
                height: 16.h,
              ),
              CustomWidget().buildReverseButton("/select_allergy", 'Suivant')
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
              controller, 'assets/icons/blue_icon.svg', "Oui", 0),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 25.0.h),
            child: CustomWidget().buildListTileRadio(
                controller, 'assets/icons/green_icon.svg', "Non", 1),
          ),
          CustomWidget().buildListTileRadio(controller,
              'assets/icons/blue_green_icon.svg', "Je ne sais pas !", 2),
        ],
      ),
    );
  }
}
