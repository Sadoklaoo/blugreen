import 'package:bluegreen/src/utils/app_theme_colors.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: ThemeColors.primaryColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 150.71.h,
            ),
            Center(child: SvgPicture.asset('assets/icons/bg_icon.svg')),
            SizedBox(
              height: 100.h,
            ),
            Center(
              child: Text(
                "Un seul endroit \npour votre bien-être".toUpperCase(),
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13.sp,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.whiteColor,
                    letterSpacing: 1.6),
              ),
            ),
            SizedBox(
              height: 17.h,
            ),
            Center(
              child: SizedBox(
                width: (width * 70 / 100).w,
                child: Text(
                  "Vivez L’expérience Blugreen",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 30.sp,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      color: ThemeColors.whiteColor,
                      letterSpacing: -1.0),
                ),
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            Center(
              child: ConstrainedBox(
                constraints:
                    BoxConstraints.tightFor(width: 240.w, height: 44.h),
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed("/signup");
                  },
                  child: const Text('S\'inscrire'),
                  style: ElevatedButton.styleFrom(
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: ThemeColors.whiteColor,
                    ),
                    backgroundColor: ThemeColors.primaryAccentColor,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 18.h,
            ),
            Center(
              child: ConstrainedBox(
                constraints:
                    BoxConstraints.tightFor(width: 240.w, height: 44.h),
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed("/login");
                  },
                  child: Text(
                    'Se connecter',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: ThemeColors.primaryColor,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ThemeColors.whiteColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
