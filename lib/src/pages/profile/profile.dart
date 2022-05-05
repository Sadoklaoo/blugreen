import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../widgets/custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Mon Profile".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: '',
              leadingPressed: () {
                Navigator.pop(context);
              },
              buildAccount: false,
              isPinned: true,
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                        color: ThemeColors.whiteColor,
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
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30.0.w),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 38.h,
                            ),
                            CircleAvatar(
                              radius: 60.r,
                              backgroundImage: const NetworkImage(
                                  "https://avatarfiles.alphacoders.com/160/160599.jpg"),
                              backgroundColor: Colors.transparent,
                            ),
                            SizedBox(
                              height: 30.h,
                            ),
                            Text(
                              "Flan Fouleni",
                              style: profileNameTs,
                            ),
                            Text(
                              "Flenfouleni@gmail.com",
                              style: profileEmailTs,
                            ),
                            SizedBox(
                              height: 30.h,
                            ),
                            buildFidBanner(),
                            SizedBox(
                              height: 30.h,
                            ),
                            buildStepper(),
                            SizedBox(
                              height: 30.h,
                            ),
                            buildParBanner(),
                            SizedBox(
                              height: 30.h,
                            ),
                            Center(
                              child: Text(
                                'Vos informations générales',
                                style: TextStyle(
                                  color: ThemeColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Poppins',
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 30.h,
                            ),
                            buildGeneralInfo(),
                            SizedBox(
                              height: 12.h,
                            ),
                            Center(
                              child: ElevatedButton(
                                onPressed: () {
                                  // Get.toNamed("/dashboard");
                                },
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20.w, vertical: 10.h),
                                  child: Text('Modifier mes informations',
                                      style: infoEditButtonTitle),
                                ),
                                style: ElevatedButton.styleFrom(
                                  primary: ThemeColors.primaryColor,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 30.h,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildFidBanner() {
    return Stack(
      // ignore: deprecated_member_use
      overflow: Overflow.visible,
      children: [
        Container(
          width: 300.w,
          decoration: BoxDecoration(
              color: ThemeColors.primaryThirdColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ],
              borderRadius: BorderRadius.circular(12.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Vos points de fidélité',
                  style: fidTitle,
                ),
                SizedBox(
                  height: 7.h,
                ),
                RichText(
                    text: TextSpan(
                        text: 'Vous avez collecté ',
                        style: fidText,
                        children: [
                      TextSpan(text: '50 points', style: fidPoints)
                    ])),
              ],
            ),
          ),
        ),
        Positioned(
            right: 15.w,
            top: -20.h,
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ]),
              child: CircleAvatar(
                radius: 27.r,
                backgroundColor: ThemeColors.blueColor,
                child: SvgPicture.asset("assets/icons/badge.svg"),
              ),
            )),
      ],
    );
  }

  buildParBanner() {
    return Stack(
      // ignore: deprecated_member_use
      overflow: Overflow.visible,
      children: [
        Container(
          width: 300.w,
          decoration: BoxDecoration(
              color: ThemeColors.primaryThirdColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ],
              borderRadius: BorderRadius.circular(12.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Vous nous recommandez,\non vous récompense !',
                  style: parainnage,
                ),
                SizedBox(
                  height: 7.h,
                ),
                Text(
                  'vous avez parrainé X personnes',
                  style: parrainage,
                )
              ],
            ),
          ),
        ),
        Positioned(
            right: 15.w,
            top: -20.h,
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  // spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(4, 4), // changes position of shadow
                ),
              ]),
              child: CircleAvatar(
                radius: 27.r,
                backgroundColor: ThemeColors.primaryAccentColor,
                child: SvgPicture.asset(
                  "assets/icons/gift.svg",
                  color: ThemeColors.blackColor,
                ),
              ),
            )),
      ],
    );
  }

  buildStepper() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                  radius: 15.r,
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 15.h,
                  ),
                  backgroundColor: ThemeColors.text2Color),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Text(
                  "Blu",
                  style: stepperSelected,
                ),
              ),
              Text(
                "(50 pts)",
                style: stepperPoints,
              ),
            ],
          ),
          Expanded(
              child: Container(
                  margin: EdgeInsets.only(top: 10.h), child: const Divider())),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                  radius: 15.r,
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 15.h,
                  ),
                  backgroundColor: ThemeColors.softGreyColor),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Text(
                  "Green",
                  style: stepperUnselected,
                ),
              ),
            ],
          ),
          Expanded(
              child: Container(
                  margin: EdgeInsets.only(top: 10.h), child: const Divider())),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                  radius: 15.r,
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 15.h,
                  ),
                  backgroundColor: ThemeColors.softGreyColor),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Text(
                  "Blugreen",
                  style: stepperUnselected,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  buildGeneralInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildInfoItem('Genre', 'Homme', false),
        buildInfoItem('Age', '27 ans', false),
        buildInfoItem('Adresse de livraison',
            '18, rue Jam Jam, immeuble 4 B2, 2045 Tunis', false),
        buildInfoItem('Numéro de téléphone ', '+216 22 456 789', true),
      ],
    );
  }

  buildInfoItem(String title, String value, bool last) {
    if (last) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Text(
              title,
              style: infoTitle,
            ),
          ),
          SizedBox(
            height: 5.h,
          ),
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Text(value, style: infoValue),
          ),
          SizedBox(
            height: 18.h,
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Text(
            title,
            style: infoTitle,
          ),
        ),
        SizedBox(
          height: 5.h,
        ),
        Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Text(value, style: infoValue),
        ),
        SizedBox(
          height: 18.h,
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
      ],
    );
  }
}
