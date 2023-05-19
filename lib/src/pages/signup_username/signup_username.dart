import 'package:bluegreen/src/utils/app_theme_colors.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SignUpUsernameScreen extends StatelessWidget {
  const SignUpUsernameScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
              Stack(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      Get.back();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: 20.0.w),
                      child:
                          SvgPicture.asset('assets/icons/long_arrow_left.svg'),
                    ),
                  ),
                  Center(
                    child: Text(
                      "Inscrivez-vous".toUpperCase(),
                      style: TextStyle(
                          color: ThemeColors.whiteColor,
                          fontSize: 13.sp,
                          fontFamily: "Source Serif Pro",
                          letterSpacing: 1.6,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 33.h,
              ),
              Container(
                decoration: const BoxDecoration(
                    color: ThemeColors.whiteColor,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30)),
                    boxShadow: [
                      BoxShadow(
                          color: ThemeColors.blackColor,
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: Offset(0, 5))
                    ]),
                width: width,
                height: height - 114.h,
                child: Column(
                  children: [
                    SizedBox(
                      height: 50.h,
                    ),
                    Text('Information personnelles',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 20.sp,
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w400)),
                    SizedBox(
                      height: 10.h,
                    ),
                    SizedBox(
                      width: 244.w,
                      height: 57.h,
                      child: Text(
                        'Inscrivez-vous pour découvrir les routines beauté & bien-être les plus adaptés à vos besoins uniques',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 14.sp,
                            fontFamily: "Source Serif Pro",
                            fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Nom & Prénom",
                        ),
                        keyboardType: TextInputType.text,
                        obscureText: false,
                      ),
                    ),
                    SizedBox(
                      height: 19.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Email",
                        ),
                        keyboardType: TextInputType.emailAddress,
                        obscureText: false,
                      ),
                    ),
                    SizedBox(
                      height: 19.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Mot de passe",
                        ),
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: true,
                      ),
                    ),
                    SizedBox(
                      height: 19.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Confirmer le mot de passe",
                        ),
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: true,
                      ),
                    ),
                    SizedBox(
                      height: 27.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: Container(
                        //margin: const EdgeInsets.all(10),
                        padding: EdgeInsets.symmetric(horizontal: 13.w),
                        decoration: BoxDecoration(
                            color: ThemeColors.whiteGreyColor,
                            border: Border.all(
                              color:
                                  ThemeColors.borderGreyColor.withOpacity(0.1),
                              width: 1.0.w,
                            ),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(3.0))),
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Vous avez un code Parrainage ?",
                            hintStyle: TextStyle(
                                color: ThemeColors.textGreyColor,
                                fontSize: 14.sp),
                          ),
                          keyboardType: TextInputType.number,
                          obscureText: false,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 60.h,
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints.tightFor(width: 240.w, height: 44.h),
                        child: ElevatedButton(
                          onPressed: () {
                            Get.toNamed("/startQ&A");
                          },
                          child: Text(
                            'Commencer',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              color: ThemeColors.text2Color,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ThemeColors.primaryAccentColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
