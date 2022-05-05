import 'dart:async';

import 'package:bluegreen_app/src/utils/app_strings.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 1), () => Get.offNamed("/login"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Expanded(
                flex: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Image.asset(
                      AppStrings.app_icon,
                      width: 250.w,
                      height: 250.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 10.0.h),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                            ThemeColors.primaryColor)),
                    Padding(
                      padding: EdgeInsets.only(top: 20.0.h),
                    ),
                    const Text(
                      AppStrings.slogon,
                      softWrap: true,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.0,
                          color: ThemeColors.primaryColor),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
