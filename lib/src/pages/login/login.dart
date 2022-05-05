import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    bool save = false;
    return Scaffold(
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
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
                      "Connectez-vous".toUpperCase(),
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
                height: height - 115.h,
                child: Column(
                  children: [
                    SizedBox(
                      height: 50.h,
                    ),
                    Text('Bienvenue sur Blugreen',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 20.sp,
                            fontFamily: "DMSerifDisplay",
                            fontWeight: FontWeight.w500)),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text('Vous revoilà, vous nous avez manqué !',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 14.sp,
                            fontFamily: "Source Serif Pro",
                            fontWeight: FontWeight.w500)),
                    SizedBox(
                      height: 40.h,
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
                        keyboardType: TextInputType.text,
                        obscureText: true,
                      ),
                    ),
                    SizedBox(
                      height: 33.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15.0.w, right: 30.0.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Checkbox(
                                value: save,
                                onChanged: (bool? value) {
                                  save = value!;
                                },
                              ),
                              Text('Se souvenir de moi',
                                  style: TextStyle(
                                      color: ThemeColors.textColor,
                                      fontSize: 14.sp,
                                      fontFamily: "Source Serif Pro",
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                          SizedBox(
                            height: 53.w,
                          ),
                          Text('Mot de passe oublié',
                              style: TextStyle(
                                  color: ThemeColors.textColor,
                                  fontSize: 14.sp,
                                  fontFamily: "Source Serif Pro",
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 190.h,
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints.tightFor(width: 240.w, height: 44.h),
                        child: ElevatedButton(
                          onPressed: () {
                            Get.toNamed("/dashboard");
                          },
                          child: Text(
                            'Se connecter',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              color: ThemeColors.text2Color,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            primary: ThemeColors.primaryAccentColor,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    Center(
                      child: Text.rich(TextSpan(
                          text: 'Vous n\'avez pas de compte ? ',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            color: ThemeColors.text2Color,
                          ),
                          children: <InlineSpan>[
                            TextSpan(
                              text: 'Créer un compte !',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold,
                                color: ThemeColors.primaryColor,
                              ),
                            )
                          ])),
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
