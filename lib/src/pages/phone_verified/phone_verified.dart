import 'package:bluegreen_app/src/pages/otp/otp_controller.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/ripple_animation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class PhoneVerifiedScreen extends StatelessWidget {
  PhoneVerifiedScreen({Key? key}) : super(key: key);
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
                height: 164.25.h,
              ),
              RipplesAnimation(
                  rectWidth: 4,
                  iconSize: 44.sp,
                  size: 100,
                  onPressed: () {},
                  child: const Text('')),
              SizedBox(
                height: 40.h,
              ),
              Center(
                child: Text('Téléphone',
                    style: TextStyle(
                        color: ThemeColors.pulseColor,
                        fontSize: 30.sp,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w500)),
              ),
              Center(
                child: Text('Vérifié',
                    style: TextStyle(
                        color: ThemeColors.pulseColor,
                        fontSize: 30.sp,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w500)),
              ),
              SizedBox(
                height: 24.h,
              ),
              Padding(
                padding: EdgeInsets.only(left: 20.0.w, right: 20.0.w),
                child: Center(
                  child: Text(
                    'Félicitations, votre numéro de téléphone a été vérifié. Vous pouvez maintenant commencer à utiliser l’application.',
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
                height: 135.h,
              ),
              Center(
                child: ConstrainedBox(
                  constraints:
                      BoxConstraints.tightFor(width: 240.w, height: 44.h),
                  child: ElevatedButton(
                    onPressed: () {
                      Get.toNamed("/signup_username");
                    },
                    child: Text(
                      'Continuer',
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
              /*Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(100)),
                      color: ThemeColors.pulseColor),
                ),
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}
