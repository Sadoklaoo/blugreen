import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../widgets/custom_app_bar.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ThemeColors.remiseColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "DASHBOARD",
              appBarColor: ThemeColors.remiseColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: '',
              trailingIcon: 'assets/icons/close_icon.svg',
              trailingPressed: () {
                Navigator.pop(context);
              },
              buildAccount: false,
              isPinned: false,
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 38.h,
                            ),
                            buildDrawerMenu(),
                            SizedBox(
                              height: 122.h,
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                'Se déconnecter',
                                textAlign: TextAlign.left,
                                style: drawerTextStyle,
                              ),
                            ),
                            SizedBox(
                              height: 23.18.h,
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

  buildDrawerMenu() {
    return Column(
      children: [
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              //  Get.toNamed("/intro");
              //   Get.toNamed("/other_profile_info");
              Get.toNamed("/diagnosis_result");
            },
            child: ListTile(
              title: Text(
                'Mon journal / diagnostique',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/mesprofiles");
            },
            child: ListTile(
              title: Text(
                'Mes profiles',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/settings");
            },
            child: ListTile(
              title: Text(
                'Paramètres',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/faq");
            },
            child: ListTile(
              title: Text(
                'Aide & FAQ',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/myprofile");
            },
            child: ListTile(
              title: Text(
                'Mes Informations',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/mescommandes");
            },
            child: ListTile(
              title: Text(
                'Mes Commandes',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/fidelityPoints");
            },
            child: ListTile(
              title: Text(
                'Mes points de fidélité',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/parrainages");
            },
            child: ListTile(
              title: Text(
                'Mes parrainages',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {},
            child: ListTile(
              title: Text(
                'Mes allergies',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              Get.toNamed("/favoris");
            },
            child: ListTile(
              title: Text(
                'Mes Favories',
                style: drawerTextStyle,
              ),
              trailing: SvgPicture.asset('assets/icons/right_icon.svg'),
            ),
          ),
        ),
      ],
    );
  }
}
