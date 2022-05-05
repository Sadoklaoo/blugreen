import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_popup_menu.dart';
import '../../widgets/fab_bottom_app_bar.dart';

class ProfilesScreen extends StatelessWidget {
  const ProfilesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      ///Bottom APP
      bottomNavigationBar: FABBottomAppBar(
        color: ThemeColors.bottomInactiveColor,
        selectedColor: ThemeColors.primaryColor,
        notchedShape: const CircularNotchedRectangle(),
        //onTabSelected: controller.changeRootPageIndex,
        items: [
          FABBottomAppBarItem(iconData: "assets/icons/home.svg"),
          FABBottomAppBarItem(iconData: "assets/icons/gift.svg"),
          FABBottomAppBarItem(iconData: "assets/icons/bell_ring_icon.svg"),
          FABBottomAppBarItem(
              iconData: "assets/icons/shopping_bag_icon.svg", count: 9),
        ],
        backgroundColor: ThemeColors.primaryThirdColor,
        onTabSelected: (int value) {},
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: SvgPicture.asset("assets/icons/butterfly_icon.svg"),
        elevation: 2.0,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Mes profiles".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: 'assets/icons/user_add.svg',
              leadingPressed: () {
                Navigator.pop(context);
              },
              trailingPressed: () {
                Navigator.pop(context);
              },
              buildAccount: false,
              isPinned: true,
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(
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
                        const ProfileItem().buildItemSelected(),
                        const Divider(),
                        SizedBox(
                          height: 5.h,
                        ),
                        Row(
                          children: [
                            const ProfileItem(),
                            SizedBox(
                              width: 30.w,
                            ),
                            SvgPicture.asset("assets/icons/icon_trash.svg")
                          ],
                        ),
                        const Divider(),
                        SizedBox(
                          height: 5.h,
                        ),
                        Row(
                          children: [
                            const ProfileItem(),
                            SizedBox(
                              width: 30.w,
                            ),
                            SvgPicture.asset("assets/icons/icon_trash.svg")
                          ],
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        const Divider(),
                        SizedBox(
                          height: 5.h,
                        ),
                        Row(
                          children: [
                            const ProfileItem(),
                            SizedBox(
                              width: 30.w,
                            ),
                            SvgPicture.asset("assets/icons/icon_trash.svg")
                          ],
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        const Divider(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
