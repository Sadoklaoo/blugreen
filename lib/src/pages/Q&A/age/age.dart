// ignore_for_file: must_be_immutable

import 'package:bluegreen_app/src/pages/Q&A/age/age_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/dropdown/gf_dropdown.dart';

class AgeScreen extends StatelessWidget {
  final controller = Get.find<AgeController>();

  late String dropdownmonthValue = '1';
  late String dropdownyearValue = '1990';

  AgeScreen({Key? key}) : super(key: key);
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
                height: 194.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0.w),
                child: Center(
                  child: Text(
                    "Quel est votre âge ?",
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
              //   controller.dropdownDatePicker,
              SizedBox(
                height: 39.h,
              ),
              buildDropDown(),
              SizedBox(
                height: 167.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.0.w),
                child: Center(
                  child: Text(
                    "Répondez à notre séries de question pour découvrir des produits adaptés à vos besoins, allergies et préoccupations",
                    style: TextStyle(
                      color: ThemeColors.blueYellowBgColor,
                      fontSize: 14.sp,
                      letterSpacing: -0.5,
                      fontFamily: "Source Serif Pro",
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(
                height: 23.h,
              ),
              CustomWidget().buildDotsReverseColors(6),
              SizedBox(
                height: 16.h,
              ),
              CustomWidget().buildReverseButton("/besoin", 'Suivant')
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDropDown() {
    return Obx(
      () => Center(
        child: Container(
          height: 64.h,
          width: 320.w,
          margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: ThemeColors.whiteColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              DropdownButtonHideUnderline(
                child: GFDropdown(
                  padding: EdgeInsets.only(
                      top: 15.h, bottom: 15.h, left: 15.w, right: 15.w),
                  itemHeight: 64.h,
                  dropdownColor: ThemeColors.whiteColor,
                  icon: Padding(
                    padding: EdgeInsets.only(left: 24.5.w),
                    child: SvgPicture.asset(
                      "assets/icons/dropdown_icon.svg",
                      color: ThemeColors.blackColor,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(10),
                  dropdownButtonColor: Colors.white,
                  value: controller.dropdowndayValue.value,
                  onChanged: (newValue) {
                    controller.dropdowndayValue.value = newValue.toString();
                  },
                  items: controller.days
                      .map((value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ))
                      .toList(),
                ),
              ),
              Container(
                height: 20.h,
                width: 1.w,
                color: ThemeColors.borderGreyColor,
              ),
              DropdownButtonHideUnderline(
                child: GFDropdown(
                  padding: EdgeInsets.only(
                      top: 15.h, bottom: 15.h, left: 15.w, right: 15.w),
                  itemHeight: 64.h,
                  dropdownColor: ThemeColors.whiteColor,
                  icon: Padding(
                    padding: EdgeInsets.only(left: 24.5.w),
                    child: SvgPicture.asset(
                      "assets/icons/dropdown_icon.svg",
                      color: ThemeColors.blackColor,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(10),
                  dropdownButtonColor: Colors.white,
                  value: controller.dropdownMonthValue.value,
                  onChanged: (newValue) {
                    controller.monthListener(newValue);
                  },
                  items: controller.months
                      .map((value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ))
                      .toList(),
                ),
              ),
              Container(
                height: 20.h,
                width: 1.w,
                color: ThemeColors.borderGreyColor,
              ),
              DropdownButtonHideUnderline(
                child: GFDropdown(
                  padding: EdgeInsets.only(
                      top: 15.h, bottom: 15.h, left: 15.w, right: 15.w),
                  itemHeight: 64.h,
                  dropdownColor: ThemeColors.whiteColor,
                  icon: Padding(
                    padding: EdgeInsets.only(left: 24.5.w),
                    child: SvgPicture.asset(
                      "assets/icons/dropdown_icon.svg",
                      color: ThemeColors.blackColor,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(10),
                  dropdownButtonColor: Colors.white,
                  value: controller.dropdownYearValue.value,
                  onChanged: (newValue) {
                    controller.yearListener(newValue);
                  },
                  items: controller.years
                      .map((value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
