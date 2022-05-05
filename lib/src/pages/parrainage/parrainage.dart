import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';

class ParrainageScreen extends StatelessWidget {
  const ParrainageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      ///Bottom APP
      // bottomNavigationBar: FABBottomAppBar(
      //   color: ThemeColors.bottomInactiveColor,
      //   selectedColor: ThemeColors.primaryColor,
      //   notchedShape: const CircularNotchedRectangle(),
      //   //onTabSelected: controller.changeRootPageIndex,
      //   items: [
      //     FABBottomAppBarItem(iconData: "assets/icons/home.svg"),
      //     FABBottomAppBarItem(iconData: "assets/icons/gift.svg"),
      //     FABBottomAppBarItem(iconData: "assets/icons/bell_ring_icon.svg"),
      //     FABBottomAppBarItem(
      //         iconData: "assets/icons/shopping_bag_icon.svg", count: 9),
      //   ],
      //   backgroundColor: ThemeColors.primaryThirdColor,
      //   onTabSelected: (int value) {},
      // ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   child: SvgPicture.asset("assets/icons/butterfly_icon.svg"),
      //   elevation: 2.0,
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Mes parrainages".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: '',
              leadingPressed: () {
                Navigator.pop(context);
              },
              trailingPressed: () {
                //   Navigator.pop(context);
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
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 30.0.w),
                  child: Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 50.h,
                        ),
                        buildParBanner(),
                        SizedBox(
                          height: 50.h,
                        ),
                        Text(
                          'Devenir parrain, c\'est simple',
                          style: commande,
                        ),
                        SizedBox(
                          height: 50.h,
                        ),
                        buildRow(
                            'j\'invite mes proches',
                            'consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                            60,
                            context),
                        SizedBox(
                          height: 10.h,
                        ),
                        buildRow(
                            'Mes proches souscrivent avec le code « PARRAIN »',
                            'consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                            80,
                            context),
                        SizedBox(
                          height: 10.h,
                        ),
                        buildRow(
                            'Des cadeaux avec chaque parrainage activé',
                            'consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                            50,
                            context),
                        SizedBox(
                          height: 30.h,
                        ),
                        Text(
                          'Pour parrainer ! C’est par la :',
                          style: greenStyle,
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        CustomWidget().buildSearchButton(
                            ThemeColors.imageGreyColor,
                            ThemeColors.primaryColor,
                            "Envoyer une invitation via email",
                            "function"),
                        SizedBox(
                          height: 20.h,
                        ),
                        CustomWidget().buildSearchButton(
                            ThemeColors.primaryColor,
                            ThemeColors.whiteColor,
                            "Envoyer un sms d’invitation",
                            "function"),
                        SizedBox(
                          height: 40.h,
                        ),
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

  buildRow(
      String title, String description, int heightLine, BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            CircleAvatar(
                radius: 15.r,
                child: Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 15.h,
                ),
                backgroundColor: ThemeColors.pulseColor),
            Padding(
              padding: EdgeInsets.only(top: 8.0.h),
              child: SizedBox(
                height: heightLine.h,
                child: const VerticalDivider(
                  color: ThemeColors.dividerGreyColor,
                ),
              ),
            )
          ],
        ),
        Padding(
          padding: EdgeInsets.only(left: 20.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: width * 2 / 3,
                child: Text(
                  title,
                  style: commande,
                ),
              ),
              SizedBox(
                width: width * 2 / 3,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  child: Text(description, style: text),
                ),
              ),
            ],
          ),
        )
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
}
