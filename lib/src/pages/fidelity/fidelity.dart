import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';

class FidelityScreen extends StatelessWidget {
  const FidelityScreen({Key? key}) : super(key: key);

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
              title: "Mes points de fidélité".toUpperCase(),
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
                        buildFidBanner(),
                        SizedBox(
                          height: 50.h,
                        ),
                        buildRow(
                            'Le palier « Blu »',
                            'le 1er palier BLU est correspond à 100 points BLU et vous permet d’avoir 10% de remise sur le prochain achat de boxes.',
                            context),
                        SizedBox(
                          height: 20.h,
                        ),
                        buildRow(
                            'Le palier « Green »',
                            'Total points = 500 points  vous avez 10% de remise sur le prochain achat et un choix de 2 produits gratuits parmi une liste au choix de produits BIO lors du prochain achat.',
                            context),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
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
                                    backgroundColor: ThemeColors.blueColor),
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
                                      "Le palier « Blugreen»",
                                      style: commande,
                                    ),
                                  ),
                                  SizedBox(
                                    width: width * 2 / 3,
                                    child: Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 5.h),
                                        child: RichText(
                                            text: TextSpan(
                                                text:
                                                    "Pour un total de 1000 dt et +",
                                                style: TextStyle(
                                                  color: ThemeColors.blueColor
                                                      .withOpacity(0.7),
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.sp,
                                                ),
                                                children: [
                                              TextSpan(
                                                text:
                                                    "\n\nVous êtes  membre du Club BLUGREEN",
                                                style: TextStyle(
                                                  color: ThemeColors.blackColor
                                                      .withOpacity(0.7),
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "\n\n- Vous avez systématiquement 10% de remise sur vos achats ",
                                                style: TextStyle(
                                                  color: ThemeColors.blackColor
                                                      .withOpacity(0.7),
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "\n\n- Vous bénéficiez d’un cadeau tous les 3 mois",
                                                style: TextStyle(
                                                  color: ThemeColors.blackColor
                                                      .withOpacity(0.7),
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "\n\n- Vous bénéficiez d’ une remise de 10% auprès de nos partenaires ",
                                                style: TextStyle(
                                                  color: ThemeColors.blackColor
                                                      .withOpacity(0.7),
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "\n\n- Vous êtes prioritaire pour nos ateliers privés et événements du Club. ",
                                                style: TextStyle(
                                                  color: ThemeColors.blackColor
                                                      .withOpacity(0.7),
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "\n\n* total des 1000 points atteints en 10 mois maximum et remise de 10% et cumul de points non valable sur les produits en promotion ",
                                                style: TextStyle(
                                                  color: ThemeColors.blackColor
                                                      .withOpacity(0.7),
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                            ]))),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 30.h,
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

  buildRow(String title, String description, BuildContext context) {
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
                backgroundColor: ThemeColors.blueColor),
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
                  child: Text(description, style: textSM),
                ),
              ),
            ],
          ),
        )
      ],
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
                  'Flen Foulen',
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
}
