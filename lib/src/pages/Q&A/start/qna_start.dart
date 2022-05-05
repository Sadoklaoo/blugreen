import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QnAStartScreen extends StatelessWidget {
  const QnAStartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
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
                height: 370.h,
              ),
              Center(
                child: Text(
                  "AVANT DE COMMENCER !",
                  style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontSize: 13.sp,
                      letterSpacing: 0.5,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: 18.h,
              ),
              Center(
                child: Text(
                  "Faisons",
                  style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontSize: 30.sp,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w500),
                ),
              ),
              Center(
                child: Text(
                  "Connaissance",
                  style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontSize: 30.sp,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: 37.h,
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
                height: 59.h,
              ),
              CustomWidget().buildButtonGeneralTemplate(
                  "Suivant",
                  "Blue",
                  "Green",
                  ["blu", "green", "bluegreen"],
                  ThemeColors.whiteColor,
                  ThemeColors.primaryColor),
            ],
          ),
        ),
      ),
    );
  }
}
