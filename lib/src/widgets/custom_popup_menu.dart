// ignore_for_file: deprecated_member_use

import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/app_design.dart';

class CustomPopupMenu extends StatelessWidget {
  const CustomPopupMenu({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0.w),
      child: IconButton(
        icon: const Icon(
          Icons.supervised_user_circle, // CHOOSE YOUR CUSTOM ICON
          color: Colors.white,
          size: 25,
        ),
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) => _buildPopupDialog(context),
          );
        },
      ),
    );
  }

  Widget _buildPopupDialog(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Dialog(
        elevation: 1.0,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0.r))),
        insetPadding: EdgeInsets.symmetric(horizontal: 25.w),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Stack(
          overflow: Overflow.visible,
          alignment: Alignment.center,
          children: [
            Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 10.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    buildHeader(context),
                    const ProfileItem().buildItemSelected(),
                    const Divider(),
                    SizedBox(
                      height: 10.h,
                    ),
                    const ProfileItem().buildUnselected(),
                    const ProfileItem().buildUnselected(),
                    const ProfileItem().buildAction(
                        "Create new profile", Icons.person_add_alt_1_rounded),
                    const ProfileItem().buildAction("Edit profile", Icons.edit),
                    const Divider(),
                    const ProfileItem().buildTermsAndPolicy()
                  ],
                )),
          ],
        ),
      ),
    );
  }

  buildHeader(context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.0.h),
      child: Stack(
        children: [
          Center(
            child: SvgPicture.asset(
              "assets/icons/bluegreen_text.svg",
              color: ThemeColors.textColor,
            ),
          ),
          Positioned(
            top: 5.h,
            right: 5.w,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset(
                "assets/icons/close_icon.svg",
                color: ThemeColors.textColor,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ProfileItem extends StatelessWidget {
  const ProfileItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildUnselected();
  }

  buildItemSelected() {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.0.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Stack(
            children: [
              CircleAvatar(
                  radius: 25.r,
                  backgroundColor: ThemeColors.imageGreyColor,
                  child: SvgPicture.asset("assets/icons/profile_icon.svg")),
              Positioned(
                  bottom: 0.h,
                  right: 0,
                  child: SvgPicture.asset("assets/icons/check_active.svg"))
            ],
          ),
          SizedBox(
            width: 10.w,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('Flan Fouleni', style: switchAccountTitleTextStyle),
                  SizedBox(
                    width: 10.w,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: ThemeColors.pulseColor,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15.w, vertical: 3.h),
                      child: Text(
                        'activé'.toUpperCase(),
                        style: switchAccountStateTextStyle,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Skin type : loremisus',
                style: switchAccountSkintypeTextStyle,
              )
            ],
          )
        ],
      ),
    );
  }

  buildUnselected() {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.0.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Stack(
            children: [
              CircleAvatar(
                  radius: 25.r,
                  backgroundColor: ThemeColors.imageGreyColor,
                  child: SvgPicture.asset("assets/icons/profile_icon.svg")),
              Positioned(
                  bottom: 0.h,
                  right: 0,
                  child: SvgPicture.asset("assets/icons/check_inactive.svg"))
            ],
          ),
          SizedBox(
            width: 10.w,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('Flan Fouleni', style: switchAccountTitleTextStyle),
                  SizedBox(
                    width: 10.w,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: ThemeColors.bottomInactiveColor,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15.w, vertical: 3.h),
                      child: Text(
                        'en attente'.toUpperCase(),
                        style: switchAccountStateTextStyle,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Skin type : loremisus',
                style: switchAccountSkintypeTextStyle,
              )
            ],
          )
        ],
      ),
    );
  }

  buildAction(text, iconData) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 25.r,
          backgroundColor: ThemeColors.whiteColor,
          child: Icon(
            iconData,
            color: ThemeColors.textColor,
            size: 18.sp,
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Center(child: Text(text, style: switchAccountActionTitleTextStyle))
      ],
    );
  }

  buildTermsAndPolicy() {
    return Center(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton(
            onPressed: () {},
            child: Text(
              "Privacy Policy",
              style: appTermsTitleTextStyle,
            )),
        CircleAvatar(
          radius: 3.r,
          backgroundColor: ThemeColors.textColor,
        ),
        TextButton(
            onPressed: () {},
            child: Text(
              "Terms of service",
              style: appTermsTitleTextStyle,
            ))
      ],
    ));
  }
}
