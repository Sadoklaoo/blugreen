import 'package:bluegreen_app/src/pages/Q&A/template/template.dart';
import 'package:bluegreen_app/src/pages/Q&A/template/template_binding.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/checkbox/gf_checkbox.dart';
import 'package:getwidget/components/radio/gf_radio.dart';
import 'package:getwidget/types/gf_radio_type.dart';

import '../utils/app_design.dart';

class CustomWidget {
  Widget buildListTileRadio(
      var controller, String svgName, String text, int val) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: SizedBox(
        width: 320.w,
        height: 64.h,
        child: Obx(
          () => ListTile(
            onTap: () {
              controller.groupValue.value = val;
            },
            contentPadding: EdgeInsets.only(
                left: 10.0.w, top: 8.h, bottom: 2.h, right: 30.w),
            leading: SvgPicture.asset(svgName),
            //leading: SvgPicture.asset('assets/icons/blue_icon.svg'),
            title: Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Source Serif Pro',
                fontWeight: FontWeight.w700,
                color: ThemeColors.textColor,
              ),
            ),
            trailing: GFRadio(
              value: val,
              groupValue: controller.groupValue.value,
              onChanged: (vale) {
                controller.groupValue.value = vale;
              },
              size: 20.sp,
              inactiveBorderColor: ThemeColors.borderGreyColor,
              activeBorderColor: ThemeColors.primaryColor,
              radioColor: ThemeColors.primaryColor,
              type: GFRadioType.basic,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildListTileCheckbox(
      String svgName, String text, RxBool rxBool, var controller) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: SizedBox(
        width: 320.w,
        height: 64.h,
        child: Obx(
          () => ListTile(
            onTap: () {
              if (controller.counter.value < 3) {
                if (rxBool.isFalse) {
                  controller.counter++;
                } else {
                  controller.counter--;
                }
                rxBool.value = !rxBool.value;
              } else {
                if (rxBool.isTrue) {
                  rxBool.value = !rxBool.value;
                  controller.counter--;
                }
              }
            },
            contentPadding: EdgeInsets.only(
                left: 10.0.w, top: 8.h, bottom: 2.h, right: 30.w),
            leading: SvgPicture.asset(svgName),
            //leading: SvgPicture.asset('assets/icons/blue_icon.svg'),
            title: Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Source Serif Pro',
                fontWeight: FontWeight.w700,
                color: ThemeColors.textColor,
              ),
            ),
            trailing: GFCheckbox(
              size: 20.sp,
              activeBgColor: ThemeColors.primaryAccentColor,
              onChanged: (value) {
                if (controller.counter.value < 3) {
                  rxBool.value = !rxBool.value;
                  if (rxBool.isFalse) {
                    controller.counter++;
                  } else {
                    controller.counter--;
                  }
                } else {
                  if (rxBool.isTrue) {
                    rxBool.value = !rxBool.value;
                    controller.counter--;
                  }
                }
              },
              value: rxBool.value,
              activeBorderColor: ThemeColors.borderGreyColor,
              inactiveBorderColor: ThemeColors.borderGreyColor,
              inactiveIcon: null,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildButtonWithBottomPadding(String route, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 50.0.h),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints.tightFor(width: 240.w, height: 44.h),
          child: ElevatedButton(
            onPressed: () {
              Get.toNamed(route);
            },
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                color: ThemeColors.primaryColor,
              ),
            ),
            style: ElevatedButton.styleFrom(
              primary: ThemeColors.primaryAccentColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildButton(String route, String text) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints.tightFor(width: 240.w, height: 44.h),
        child: ElevatedButton(
          onPressed: () {
            Get.toNamed(route);
          },
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: ThemeColors.primaryColor,
            ),
          ),
          style: ElevatedButton.styleFrom(
            primary: ThemeColors.primaryAccentColor,
          ),
        ),
      ),
    );
  }

  Widget buildButtonGeneralTemplate(
    String text,
    String title,
    String bottomText,
    List<String> values,
    Color textColor,
    Color bgColor,
  ) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints.tightFor(width: 240.w, height: 44.h),
        child: ElevatedButton(
          onPressed: () {
            Get.off(
                () => GeneralTemplateScreen(
                    title: title,
                    bottomText: bottomText,
                    values: values,
                    textColor: textColor,
                    bgColor: bgColor),
                binding: TemplateBinding());
          },
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: ThemeColors.primaryColor,
            ),
          ),
          style: ElevatedButton.styleFrom(
            primary: ThemeColors.primaryAccentColor,
          ),
        ),
      ),
    );
  }

  Widget buildReverseButton(String route, String text) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints.tightFor(width: 240.w, height: 44.h),
        child: ElevatedButton(
          onPressed: () {
            Get.toNamed(route);
          },
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: ThemeColors.primaryAccentColor,
            ),
          ),
          style: ElevatedButton.styleFrom(
            primary: ThemeColors.primaryColor,
          ),
        ),
      ),
    );
  }

  Widget buildDots(double pos) {
    return Center(
        child: DotsIndicator(
      dotsCount: 10,
      position: pos,
      decorator: const DotsDecorator(
        color: ThemeColors.dotColor,
        activeColor: ThemeColors.primaryAccentColor,
        size: Size.fromRadius(2.5),
        activeSize: Size.fromRadius(4),
      ),
    ));
  }

  Widget buildDotsTemplate(double pos, Color mainColor, Color activeColor) {
    return Center(
        child: DotsIndicator(
      dotsCount: 10,
      position: pos,
      decorator: DotsDecorator(
        color: mainColor,
        activeColor: activeColor,
        size: Size.fromRadius(2.5.r),
        activeSize: Size.fromRadius(4.r),
      ),
    ));
  }

  Widget buildDotsReverseColors(double pos) {
    return Center(
        child: DotsIndicator(
      dotsCount: 10,
      position: pos,
      decorator: const DotsDecorator(
        color: ThemeColors.dotReverseColor,
        activeColor: ThemeColors.primaryColor,
        size: Size.fromRadius(2.5),
        activeSize: Size.fromRadius(4),
      ),
    ));
  }

  Widget buildSkipButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            // Get.back();
          },
          child: Padding(
            padding: EdgeInsets.only(right: 20.0.w),
            child: Text(
              "PASSER",
              style: TextStyle(
                  color: ThemeColors.whiteColor,
                  fontSize: 12.sp,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildSkipButtonTemplate(Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            // Get.back();
          },
          child: Padding(
            padding: EdgeInsets.only(right: 20.0.w),
            child: Text(
              "PASSER",
              style: TextStyle(
                  color: color,
                  fontSize: 12.sp,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildSkipButtonReverse() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            // Get.back();
          },
          child: Padding(
            padding: EdgeInsets.only(right: 20.0.w),
            child: Text(
              "PASSER",
              style: TextStyle(
                  color: ThemeColors.blackColor,
                  fontSize: 12.sp,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildSwitch(String name, RxBool rxBool) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.only(bottom: 18.0.h, left: 40.w, right: 40.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 240.w,
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  color: ThemeColors.blackColor,
                ),
              ),
            ),
            FlutterSwitch(
                value: rxBool.value,
                width: 50.w,
                height: 30.h,
                toggleSize: 25.0.sp,
                activeColor: ThemeColors.primaryColor,
                inactiveColor: ThemeColors.switchOffColor,
                onToggle: (val) {
                  rxBool.value = val;
                }),
          ],
        ),
      ),
    );
  }

  Widget buildCupertinoSwitch(RxBool rxBool) {
    return Obx(
      () => CupertinoSwitch(
        value: rxBool.value,
        activeColor: ThemeColors.primaryColor,
        onChanged: (bool value) {
          rxBool.value = value;
        },
      ),
    );
  }

  buildSearchButton(Color btnColor, Color textColor, String text, action) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints.tightFor(width: 260.w, height: 44.h),
        child: ElevatedButton(
          onPressed: () {
            //Get.toNamed("/dashboard");
          },
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: 'Source Serif Pro',
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          style: ElevatedButton.styleFrom(
              primary: btnColor,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(3.r),
              )),
        ),
      ),
    );
  }

  Widget buildFidBanner() {
    return Stack(
      // ignore: deprecated_member_use
      overflow: Overflow.visible,
      children: [
        Container(
          width: 300.w,
          decoration: BoxDecoration(
              color: ThemeColors.primaryThirdColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ],
              borderRadius: BorderRadius.circular(12.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Vos points de fidélité',
                  style: fidTitle,
                ),
                SizedBox(
                  height: 7.h,
                ),
                RichText(
                    text: TextSpan(
                        text: 'Vous avez collecté ',
                        style: fidText,
                        children: [
                      TextSpan(text: '50 points', style: fidPoints)
                    ])),
              ],
            ),
          ),
        ),
        Positioned(
            right: 15.w,
            top: -20.h,
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ]),
              child: CircleAvatar(
                radius: 27.r,
                backgroundColor: ThemeColors.blueColor,
                child: SvgPicture.asset("assets/icons/badge.svg"),
              ),
            )),
      ],
    );
  }

  Widget buildFidelityBottomSheet(
      int pointsCollected, int ptsBlu, int ptsGreen, int ptsBluegreen) {
    return Container(
        decoration: BoxDecoration(
            color: ThemeColors.whiteColor,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r))),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 20.h,
                ),
                buildFidBanner(),
                SizedBox(
                  height: 30.h,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                  child: Row(
                    children: [
                      CircleAvatar(
                          radius: 15.r,
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 15.h,
                          ),
                          backgroundColor: ThemeColors.text2Color),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.h),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Le programme « Blu »",
                              style: stepperSelected,
                            ),
                            SizedBox(
                              width: 230.w,
                              child: RichText(
                                  text: TextSpan(
                                      text:
                                          "Pour arriver au palier Blu il vous\nsuffit de rajouter un achat de ",
                                      style: subTextStyle,
                                      children: [
                                    TextSpan(
                                        text: ptsBlu.toString() + " dt",
                                        style: bluDescTextStyle)
                                  ])),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                  child: Row(
                    children: [
                      CircleAvatar(
                          radius: 15.r,
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 15.h,
                          ),
                          backgroundColor: ThemeColors.softGreyColor),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.h),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Le programme « Green »",
                              style: greenTextStyle,
                            ),
                            SizedBox(
                              width: 230.w,
                              child: RichText(
                                  text: TextSpan(
                                      text:
                                          "Pour le palier Green,\nil vous reste ",
                                      style: subTextStyle,
                                      children: [
                                    TextSpan(
                                        text: ptsGreen.toString() + " dt",
                                        style: greenDescTextStyle)
                                  ])),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                  child: Row(
                    children: [
                      CircleAvatar(
                          radius: 15.r,
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 15.h,
                          ),
                          backgroundColor: ThemeColors.softGreyColor),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.h),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Le programme « Blugreener »",
                              style: bluegreener,
                            ),
                            SizedBox(
                              width: 230.w,
                              child: RichText(
                                  text: TextSpan(
                                      text:
                                          "Pour devenir un Blugreener,\nil vous reste ",
                                      style: subTextStyle,
                                      children: [
                                    TextSpan(
                                        text: ptsBluegreen.toString() + " dt",
                                        style: bluegreenerDescTextStyle)
                                  ])),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                buildBanner(),
                SizedBox(
                  height: 40.h,
                ),
                buildSearchButton(
                    ThemeColors.primaryThirdColor,
                    ThemeColors.primaryColor,
                    "Valider votre panier",
                    "function"),
                SizedBox(
                  height: 20.h,
                ),
                buildSearchButton(
                    ThemeColors.primaryColor,
                    ThemeColors.whiteColor,
                    "Modifier mes informations",
                    "function"),
              ],
            ),
          ),
        ));
  }

  Widget buildBanner() {
    return Stack(
      // ignore: deprecated_member_use
      overflow: Overflow.visible,
      children: [
        Container(
          width: 288.w,
          height: 85.h,
          decoration: BoxDecoration(
              color: ThemeColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ],
              borderRadius: BorderRadius.circular(12.r)),
          child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 40.w,
              ),
              child: Center(
                child: Text(
                  'En savoir plus sur le \nprogramme de fidélité Blugreen',
                  style: bannerDesc,
                ),
              )),
        ),
        Positioned(
            left: -20.w,
            top: 12.5.h,
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ]),
              child: CircleAvatar(
                radius: 27.r,
                backgroundColor: ThemeColors.blueColor,
                child: SvgPicture.asset("assets/icons/badge.svg"),
              ),
            )),
        Positioned(
            right: -10.w,
            child: Container(
              height: 85.h,
              decoration: BoxDecoration(
                  color: ThemeColors.blueColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10.r),
                    bottomRight: Radius.circular(10.r),
                  )),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: SvgPicture.asset("assets/icons/accordion.svg",
                      width: 10.w),
                ),
              ),
            )),
      ],
    );
  }
}
