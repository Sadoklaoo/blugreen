// ignore_for_file: avoid_print

import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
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
                    Text('Bienvenue sur Blugreen',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 20.sp,
                            fontFamily: "DMSerifDisplay",
                            fontWeight: FontWeight.w500)),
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
                            fontSize: 12.sp,
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      height: 45.h,
                    ),
                    Text('S’inscrire avec votre numéro',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 14.sp,
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w500)),
                    SizedBox(
                      height: 16.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 5.h),
                        decoration: BoxDecoration(
                            color: ThemeColors.whiteGreyColor,
                            boxShadow: const [
                              BoxShadow(
                                  color: Color(0xffeeeeee),
                                  blurRadius: 10,
                                  offset: Offset(0, 4))
                            ],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: Colors.black.withOpacity(0.13))),
                        child: Stack(
                          children: [
                            InternationalPhoneNumberInput(
                              onInputChanged: (PhoneNumber number) {
                                print(number.phoneNumber);
                              },
                              onInputValidated: (bool value) {
                                print(value);
                              },
                              selectorConfig: const SelectorConfig(
                                selectorType:
                                    PhoneInputSelectorType.BOTTOM_SHEET,
                              ),
                              ignoreBlank: false,
                              autoValidateMode: AutovalidateMode.disabled,
                              countrySelectorScrollControlled: false,
                              // countries: ["Tunisia"],
                              //textFieldController: controller,
                              formatInput: true,
                              maxLength: 10,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      signed: true, decimal: true),

                              inputDecoration: InputDecoration(
                                contentPadding:
                                    EdgeInsets.only(bottom: 15.h, left: 0.w),
                                border: InputBorder.none,
                                hintText: 'Phone Number',
                                hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 16.sp),
                              ),
                              onSaved: (PhoneNumber number) {
                                print('On Saved: $number');
                              },
                            ),
                            Positioned(
                              left: 90,
                              top: 8,
                              bottom: 8,
                              child: Container(
                                height: 40,
                                width: 1,
                                color: Colors.black.withOpacity(0.13),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 46.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Divider(),
                          ),
                          SizedBox(width: 23.5.w),
                          Text('Ou',
                              style: TextStyle(
                                  color: ThemeColors.textColor,
                                  fontSize: 14.sp,
                                  fontFamily: "Poppins",
                                  fontWeight: FontWeight.w500)),
                          SizedBox(width: 23.5.w),
                          const Expanded(
                            child: Divider(),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 46.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/send_icon.svg',
                                color: ThemeColors.textColor,
                              ),
                              SizedBox(
                                width: 13.w,
                              ),
                              Text('S\'inscrire par email',
                                  style: TextStyle(
                                      color: ThemeColors.textColor,
                                      fontSize: 14.sp,
                                      fontFamily: "Poppins",
                                      fontWeight: FontWeight.w200)),
                            ],
                          ),
                          const Row(
                            children: [
                              Expanded(child: Divider()),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 46.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/google_icon.svg',
                                color: ThemeColors.textColor,
                              ),
                              SizedBox(
                                width: 13.w,
                              ),
                              Text('S\'inscrire avec google',
                                  style: TextStyle(
                                      color: ThemeColors.textColor,
                                      fontSize: 14.sp,
                                      fontFamily: "Poppins",
                                      fontWeight: FontWeight.w200)),
                            ],
                          ),
                          const Row(
                            children: [
                              Expanded(child: Divider()),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 66.h,
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints.tightFor(width: 240.w, height: 44.h),
                        child: ElevatedButton(
                          onPressed: () {
                            Get.toNamed("/otp");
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
                    SizedBox(
                      height: 16.h,
                    ),
                    Center(
                      child: Text.rich(TextSpan(
                          text: 'Vous avez déjà un compte ? ',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            color: ThemeColors.text2Color,
                          ),
                          children: <InlineSpan>[
                            TextSpan(
                              text: 'Connectez-vous !',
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
