// ignore_for_file: unused_local_variable

import 'dart:math';

import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_strings.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lorem/flutter_lorem.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';

class OtherProfileInfoScreen extends StatelessWidget {
  const OtherProfileInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    Random random = Random();
    final List<String> icons = [
      "home.svg",
      "gift.svg",
      "shopping_bag_icon.svg",
      "bell_ring_icon.svg",
      "butterfly_icon.svg"
    ];
    final List<Map<String, dynamic>> _items = List.generate(50, (index) {
      int randomNumber = random.nextInt(60) + 10;
      int randomIcon = random.nextInt(5);
      bool randomBool = random.nextBool();
      return {
        "id": index,
        "title": lorem(paragraphs: 1, words: randomNumber),
        "icon": icons[randomIcon],
        "isSpecial": randomBool,
      };
    });
    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: true,
            child: Container(
              decoration: const BoxDecoration(
                  color: ThemeColors.primaryColor,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                        color: ThemeColors.blackColor,
                        spreadRadius: 0.2,
                        blurRadius: 0.18,
                        offset: Offset(0, 1))
                  ]),
              width: width,
              child: SingleChildScrollView(
                  child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 200.h),
                      child: Stack(
                        children: [
                          CircleAvatar(
                            minRadius: 40.r,
                            maxRadius: 53.r,
                            backgroundColor: ThemeColors.imageGreyColor,
                            child: SvgPicture.asset(
                              AppStrings.app_assets_icons + 'user_icon.svg',
                              color: ThemeColors.bottomInactiveColor,
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: EdgeInsets.all(8.w),
                              width: 30.w,
                              height: 30.h,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: ThemeColors.greenCameraColor,
                              ),
                              child: SvgPicture.asset(
                                  AppStrings.app_assets_icons + 'camera.svg'),
                            ),
                          )
                        ],
                      ),
                    ),
                    Padding(
                        padding: EdgeInsets.only(top: 29.h),
                        child: Text(
                          'Ajouter un profile',
                          style: profileInfoTextStyle,
                        )),
                    Padding(
                        padding: EdgeInsets.only(top: 25.h,right: 50.w),
                        child: Text(
                          'Blugreen vous invite à ajouter le profil de 3 ami(e)s pour  faire le questionnaire à leur place et leur procurer des produits sur mesure.',
                          style: profileInfoDescTextStyle,
                          textAlign: TextAlign.start,
                        )),
                    Padding(
                        padding: EdgeInsets.only(top: height/10),
                        child: Center(
                          child: CustomWidget().buildButton("/other_profile", "Commencer"),
                        )
                    ),
                  ],
                ),
              )),
            ),
          ),
        ],
      ),
    );
  }

  buildNotification(int id, String title, String icon, bool special) {
    Color color = special ? ThemeColors.primaryColor : ThemeColors.notifColor;
    Color iconColor =
        special ? ThemeColors.primaryAccentColor : ThemeColors.faqColor;

    return ListTile(
      minVerticalPadding: 10.w,
      leading: Container(
        width: 60.w,
        height: 60.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
              child: SvgPicture.asset(
            "assets/icons/$icon",
            color: iconColor,
          )),
        ),
      ),
      title: Text(
        title,
        style: faqTitleTextStyle,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
