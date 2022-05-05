import 'package:bluegreen_app/src/pages/Q&A/select_allergy/select_allergy_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

class SelectAllergyScreen extends StatelessWidget {
  final controller = Get.find<SelectAllergyController>();

  SelectAllergyScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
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
                height: 54.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0.w),
                child: Text(
                  "Veuillez sélectionner vos allergénes de contact",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      color: ThemeColors.blackColor,
                      fontSize: 14.sp,
                      letterSpacing: -0.5,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(
                height: 29.h,
              ),
              CustomWidget()
                  .buildSwitch("Huiles essentielles", controller.huile),
              CustomWidget().buildSwitch("Parfum", controller.parfum),
              CustomWidget().buildSwitch("Teinture", controller.teinture),
              CustomWidget()
                  .buildSwitch("Crèmes solaires", controller.creme_solaire),
              CustomWidget().buildSwitch("Température", controller.temperature),
              CustomWidget()
                  .buildSwitch("Exofoliants / gommage", controller.gommage),
              CustomWidget().buildSwitch("Déodorant", controller.deodorant),
              Obx(() => Padding(
                    padding: EdgeInsets.only(left: 40.w, right: 40.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Au maquillage",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            color: ThemeColors.blackColor,
                          ),
                        ),
                        FlutterSwitch(
                            value: controller.maquillage.value,
                            width: 50.w,
                            height: 30.h,
                            toggleSize: 25.0.sp,
                            activeColor: ThemeColors.primaryColor,
                            inactiveColor: ThemeColors.switchOffColor,
                            onToggle: (val) {
                              controller.maquillage.value = val;
                            }),
                      ],
                    ),
                  )),
              SizedBox(
                height: 29.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0.w),
                child: Text(
                  "Veuillez sélectionner vos allergénes alimentaires",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      color: ThemeColors.blackColor,
                      fontSize: 14.sp,
                      letterSpacing: -0.5,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(
                height: 29.h,
              ),
              CustomWidget().buildSwitch("Gluten", controller.gluten),
              CustomWidget().buildSwitch("Sèsame", controller.sesame),
              CustomWidget().buildSwitch(
                  "Les crustacés/ mollusques", controller.mollusques),
              CustomWidget().buildSwitch("Lait", controller.lait),
              CustomWidget().buildSwitch("Lupin", controller.lupin),
              CustomWidget().buildSwitch(
                  "Les fruits à coque [amandes, noisettes…]",
                  controller.fruits),
              Obx(() => Padding(
                    padding: EdgeInsets.only(left: 40.w, right: 40.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Aux épices",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            color: ThemeColors.blackColor,
                          ),
                        ),
                        FlutterSwitch(
                            value: controller.epices.value,
                            width: 50.w,
                            height: 30.h,
                            toggleSize: 25.0.sp,
                            activeColor: ThemeColors.primaryColor,
                            inactiveColor: ThemeColors.switchOffColor,
                            onToggle: (val) {
                              controller.epices.value = val;
                            }),
                      ],
                    ),
                  )),
              SizedBox(
                height: 29.h,
              ),
              CustomWidget().buildDotsReverseColors(5),
              SizedBox(
                height: 16.h,
              ),
              CustomWidget().buildReverseButton("/age", 'Suivant'),
              SizedBox(
                height: 29.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
