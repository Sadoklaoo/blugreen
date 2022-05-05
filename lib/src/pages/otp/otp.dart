import 'package:animate_do/animate_do.dart';
import 'package:bluegreen_app/src/pages/otp/otp_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_verification_code/flutter_verification_code.dart';
import 'package:get/get.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({Key? key}) : super(key: key);
  final otp = Get.find<OtpController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: ThemeColors.whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 60.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      Get.back();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(right: 20.0.w),
                      child: SvgPicture.asset('assets/icons/close_icon.svg'),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 62.25.h,
              ),
              Column(
                children: [
                  FadeIn(
                    duration: const Duration(milliseconds: 500),
                    child: Text('Entrer les 4 chiffres envoyés',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 20.sp,
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.normal)),
                  ),
                  SizedBox(
                    height: 17.h,
                  ),
                  FadeIn(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 500),
                    child: Text('+216 22 534 007',
                        style: TextStyle(
                            color: ThemeColors.primaryAccentColor,
                            fontSize: 25.sp,
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w500)),
                  ),
                  SizedBox(
                    height: 17.h,
                  ),
                  FadeIn(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 600),
                    child: SizedBox(
                      width: 244.w,
                      height: 57.h,
                      child: Text(
                        'Nous avons envoyé un code à 4 chiffres à votre numéro de téléphone. Entrez le code de vérification S’il vous plait.',
                        style: TextStyle(
                            color: ThemeColors.textColor,
                            fontSize: 12.sp,
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 42.h,
                  ),
                  FadeIn(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 700),
                    child: VerificationCode(
                        length: 4,
                        textStyle:
                            TextStyle(fontSize: 20.sp, color: Colors.black),
                        underlineColor: ThemeColors.thirdColor,
                        keyboardType: TextInputType.number,
                        underlineUnfocusedColor: ThemeColors.thirdColor,
                        isSecure: true,
                        itemSize: 70,
                        onCompleted: (value) {
                          otp.code = value;
                          Get.toNamed("/verified");
                        },
                        onEditing: (value) {}),
                  ),
                  SizedBox(
                    height: 250.h,
                  ),
                  FadeIn(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 800),
                    child: Text(
                      'Vous n\'avez pas reçu le SMS ? ',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        color: ThemeColors.text2Color,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  FadeIn(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 900),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          if (otp.isResendAgain) return;
                          otp.resend();
                        },
                        child: Text.rich(TextSpan(
                            text: 'Demander un nouveau code ',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              color: ThemeColors.primaryColor,
                            ),
                            children: <InlineSpan>[
                              TextSpan(
                                text: otp.start.toString(),
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.bold,
                                  color: ThemeColors.primaryAccentColor,
                                ),
                              )
                            ])),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 31.h,
                  ),
                  FadeIn(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 1000),
                    child: Center(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints.tightFor(width: 240.w, height: 44.h),
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text(
                            'Request New Code',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: 'Source Serif Pro',
                              fontWeight: FontWeight.w600,
                              color: ThemeColors.primaryColor,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            primary: ThemeColors.primaryThirdColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  /*FadeIn(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 1000),
                    child: Center(
                        child: MaterialButton(
                      onPressed: () {},
                      color: ThemeColors.primaryThirdColor,
                      minWidth: 240,
                      height: 44,
                      child: Text(
                        'Request New Code',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontFamily: 'Source Serif Pro',
                          fontWeight: FontWeight.w600,
                          color: ThemeColors.primaryColor,
                        ),
                      ),
                    )),
                  ),*/
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
