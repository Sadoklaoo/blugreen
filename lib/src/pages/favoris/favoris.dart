import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';

class FavorisScreen extends StatelessWidget {
  const FavorisScreen({Key? key}) : super(key: key);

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
              title: "Liste des Favoris".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: 'assets/icons/icon_trash.svg',
              leadingPressed: () {
                Navigator.pop(context);
              },
              trailingPressed: () {
                Navigator.pop(context);
              },
              buildAccount: false,
              isPinned: true,
            ),
            SliverToBoxAdapter(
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
                        buildDropdownButton("Sélectionner un profile"),
                        SizedBox(
                          height: 38.h,
                        ),
                        GridView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            physics: const ScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 250,
                                    childAspectRatio: 2 / 3,
                                    crossAxisSpacing: 20,
                                    mainAxisSpacing: 10),
                            itemCount: 30,
                            itemBuilder: (BuildContext ctx, index) {
                              return Stack(
                                children: [
                                  ProductListItem(
                                        isWhite: false,
                                      isDiscounted: true,
                                      discountPercentage: 10,
                                      allergiesSetted: false,
                                      title: "title $index",
                                      price: index.toDouble(),
                                      ingredientsCounts: const [1, 2, 3],
                                      thumbColor: ThemeColors.blackColor),
                                  Positioned(
                                      right: 10.w,
                                      bottom: 100.h,
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: ThemeColors.whiteColor,
                                        ),
                                        child: const Padding(
                                          padding: EdgeInsets.all(3.0),
                                          child: Icon(
                                            Icons.bookmark,
                                            color: ThemeColors.thirdColor,
                                          ),
                                        ),
                                      ))
                                ],
                              );
                            }),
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

  buildDropdownButton(text) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(width: 1.0, color: ThemeColors.borderGreyColor),
            borderRadius: BorderRadius.circular(5.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          child: Row(children: [
            Expanded(
              child: Text(
                text,
                style: editTextHint,
              ),
            ),
            SvgPicture.asset(
              "assets/icons/dropdown_icon.svg",
              color: ThemeColors.bottomInactiveColor,
            ),
          ]),
        ),
      ),
    );
  }
}
