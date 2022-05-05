// ignore_for_file: avoid_print

import 'package:bluegreen_app/src/pages/intro/intro_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';

class IntroScreen extends StatelessWidget {
  final controller = Get.find<IntroController>();

  IntroScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: ThemeColors.primaryColor,
        child: IntroductionScreen(
            pages: buildPages(),
            globalHeader: Padding(
              padding: EdgeInsets.only(top: 50.0.h),
              child: CustomWidget().buildSkipButton(),
            ),
            done: CustomWidget().buildButton("/smell", "Je commence"),
            onDone: () {
              print('done');
            },
            nextFlex: 100,
            next: Center(
              child: ConstrainedBox(
                constraints:
                    BoxConstraints.tightFor(width: 240.w, height: 44.h),
                child: Material(
                  elevation: 2,
                  borderRadius: BorderRadius.circular(5.r),
                  child: Container(
                    decoration: BoxDecoration(
                      color: ThemeColors.primaryAccentColor,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Center(
                      child: Text(
                        "Suivant",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          color: ThemeColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            //  overrideNext: Container(child: Text('bz'), color: Colors.white),
            globalBackgroundColor: ThemeColors.primaryColor,
            isProgress: false,
            controlsPadding: EdgeInsets.only(bottom: 50.h)),
      ),
    );
  }

  buildPages() {
    return [
      PageViewModel(
        // title: "",
        titleWidget: Container(),
        decoration: const PageDecoration(
            titlePadding: EdgeInsets.all(0),
            bodyFlex: 3,
            imageFlex: 6),
        bodyWidget: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Text(
            "Faites-nous part de vos besoins, allergies et principales préoccupations.",
            softWrap: true,
            style: introDescription,
          ),
        ),
        image: Center(
            child: Text(
          "1",
          style: TextStyle(
              fontFamily: 'AbrilFatface',
              fontSize: 335.sp,
              color: ThemeColors.primaryShadeColor),
        )),
      ),
      PageViewModel(
        titleWidget: Container(),
        decoration: const PageDecoration(
            titlePadding: EdgeInsets.all(0),
            bodyFlex: 3,
            imageFlex: 6),
        bodyWidget: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Text(
            "Consultez en un clic les recommandations adaptées à vos besoins uniques.",
            softWrap: true,
            style: introDescription,
          ),
        ),
        image: Center(
            child: Text(
          "2",
          style: TextStyle(
              fontFamily: 'AbrilFatface',
              fontSize: 335.sp,
              color: ThemeColors.primaryShadeColor),
        )),
      ),
      PageViewModel(
        titleWidget: Container(),
        decoration: const PageDecoration(
            titlePadding: EdgeInsets.all(0),
            bodyFlex: 3,
            imageFlex: 6),
        bodyWidget: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Text(
            "Découvrez des produits et boxes clean & green personnalisés pour vous et par vous.",
            softWrap: true,
            style: introDescription,
          ),
        ),
        image: Center(
            child: Text(
          "3",
          style: TextStyle(
              fontFamily: 'AbrilFatface',
              fontSize: 335.sp,
              color: ThemeColors.primaryShadeColor),
        )),
      ),
      PageViewModel(
        titleWidget: Container(),
        decoration: const PageDecoration(
            titlePadding: EdgeInsets.all(0),
            bodyFlex: 3,
            imageFlex: 6),
        bodyWidget: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Text.rich(TextSpan(children: <InlineSpan>[
            TextSpan(
              text:
                  "Déchiffrez les ingrédients des produits proposés en cliquant sur ",
              style: introDescription,
            ),
            WidgetSpan(child: buildIngredientsCount()),
            TextSpan(
              text: ".",
              style: introDescription,
            ),
          ])),
        ),
        image: Center(
            child: Text(
          "4",
          style: TextStyle(
              fontFamily: 'AbrilFatface',
              fontSize: 335.sp,
              color: ThemeColors.primaryShadeColor),
        )),
      ),
      PageViewModel(
        titleWidget: Container(),
        decoration: const PageDecoration(
            titlePadding: EdgeInsets.all(0),
            bodyFlex: 3,
            imageFlex: 6),
        bodyWidget: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            children: [
              Text(
                "Choisissez vos routines en toute sécurité.",
                softWrap: true,
                style: introDescription,
              ),
              Text.rich(TextSpan(children: <InlineSpan>[
                TextSpan(
                  text: "Le  Symbole ",
                  style: introDescription,
                ),
                WidgetSpan(child: buildAllergyTolerence()),
                TextSpan(
                  text:
                      " vous permet de sélectionner  les produits adaptés à vos allergies.",
                  style: introDescription,
                ),
              ])),
            ],
          ),
        ),
        image: Center(
            child: Text(
          "5",
          style: TextStyle(
              fontFamily: 'AbrilFatface',
              fontSize: 335.sp,
              color: ThemeColors.primaryShadeColor),
        )),
      ),
    ];
  }

  buildIngredientsCount() {
    int greenCount = 9;
    int yellowCount = 8;
    int redCount = 7;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 1.w),
          child: Container(
            width: 18.w,
            height: 18.h,
            decoration: const BoxDecoration(
                color: ThemeColors.greenIngrColor, shape: BoxShape.circle),
            child: Center(
                child: Text(
              '$greenCount',
              style: ingredientTextStyle,
            )),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 1.w),
          child: Container(
            width: 18.w,
            height: 18.h,
            decoration: const BoxDecoration(
                color: ThemeColors.yellowIngrColor, shape: BoxShape.circle),
            child: Center(
                child: Text(
              '$yellowCount',
              style: ingredientTextStyle,
            )),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 1.0.w),
          child: Container(
            width: 18.w,
            height: 18.h,
            decoration: const BoxDecoration(
                color: ThemeColors.redIngrColor, shape: BoxShape.circle),
            child: Center(
              child: Text(
                '$redCount',
                style: ingredientTextStyle,
              ),
            ),
          ),
        ),
        SizedBox(
          width: 5.w,
        )
      ],
    );
  }

  buildAllergyTolerence() {
    return Container(
      width: 30.w,
      height: 30.h,
      decoration: const BoxDecoration(
          color: ThemeColors.pulseColor, shape: BoxShape.circle),
      child: SvgPicture.asset(
        "assets/icons/flame.svg",
        fit: BoxFit.scaleDown,
      ),
    );
  }
}
