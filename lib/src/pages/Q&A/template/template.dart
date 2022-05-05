import 'package:bluegreen_app/src/pages/Q&A/template/template_controller.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GeneralTemplateScreen extends StatelessWidget {
  final controller = Get.find<TemplateController>();

  GeneralTemplateScreen({
    Key? key,
    required this.title,
    this.prevRoute,
    this.nextRoute,
    required this.bottomText,
    required this.values,
    required this.textColor,
    required this.bgColor,
    this.isRadioGroup,
    this.isCheckboxGroup,
    this.isSwitchGroup,
    this.isDate,
    this.isCustom,
    this.image,
    this.hasBottomText,
  }) : super(key: key);

  final String title;
  final String? prevRoute;
  final String? nextRoute;
  final String bottomText;
  final List<String> values;
  final Color textColor;
  final Color bgColor;

  final bool? isRadioGroup;
  final bool? isCheckboxGroup;
  final bool? isSwitchGroup;
  final bool? isDate;
  final bool? isCustom;
  final bool? hasBottomText;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: bgColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 60.h,
              ),
              CustomWidget().buildSkipButtonTemplate(textColor),
              SizedBox(
                height: 63.h,
              ),
              Center(
                child: Text(
                  title,
                  style: TextStyle(
                      color: textColor,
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
                    bottomText,
                    style: TextStyle(
                      color: textColor,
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
                height: 59.h,
              ),
              CustomWidget().buildButton("/smell", "Suivant")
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
              controller, 'assets/icons/blue_icon.svg', "Blu", 0),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25.0),
            child: CustomWidget().buildListTileRadio(
                controller, 'assets/icons/green_icon.svg', "Green", 1),
          ),
          CustomWidget().buildListTileRadio(
              controller, 'assets/icons/blue_green_icon.svg', "Blugreen", 2),
        ],
      ),
    );
  }
}
