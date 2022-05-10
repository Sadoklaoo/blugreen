import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/ripple_animation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class OrderPendingScreen extends StatelessWidget {
  const OrderPendingScreen(
      {Key? key, required this.isPaid, required this.isShippment})
      : super(key: key);

  final bool isPaid;
  final bool isShippment;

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
              isPaid
                  ? Center(
                      child: Text('Payment effectué',
                          style: TextStyle(
                              color: ThemeColors.pulseColor,
                              fontSize: 30.sp,
                              fontFamily: "DMSerifDisplay",
                              fontWeight: FontWeight.w500)),
                    )
                  : Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40.w),
                      child: Center(
                        child: Text(
                            'Votre commande est \nen cours de préparation',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: ThemeColors.pulseColor,
                                fontSize: 20.sp,
                                fontFamily: "DMSerifDisplay",
                                fontWeight: FontWeight.w500)),
                      ),
                    ),
              SizedBox(
                height: 24.h,
              ),
              Padding(
                padding: EdgeInsets.only(left: 20.0.w, right: 20.0.w),
                child: Center(
                  child: Text(
                    'Votre commande #212423 a été passée avec succès. Vous pouvez voir le statut de la commande à tout moment.',
                    style: TextStyle(
                        color: ThemeColors.textColor,
                        fontSize: 12.sp,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              !isPaid
                  ? Padding(
                      padding:
                          EdgeInsets.only(top: 20.0.h, left: 30.w, right: 30.w),
                      child: ClipRRect(
                        child: Container(
                            decoration: BoxDecoration(
                                color: ThemeColors.redColor,
                                borderRadius: BorderRadius.circular(10.r)),
                            padding: EdgeInsets.symmetric(
                                vertical: 20.h, horizontal: 20.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Center(
                                  child: SvgPicture.asset(
                                      'assets/icons/i_icon.svg'),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 20.w),
                                    child: Text(
                                      isShippment
                                          ? 'Le payment se fera à la livraison.'
                                          : 'Le payment se fera au point de relais Directement.',
                                      style: redBannerTextStyle,
                                    ),
                                  ),
                                ),
                              ],
                            )),
                      ),
                    )
                  : Container(),
              SizedBox(
                height: 110.h,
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
                      'Fermer',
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
