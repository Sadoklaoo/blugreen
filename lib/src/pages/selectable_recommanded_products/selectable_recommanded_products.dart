// ignore_for_file: import_of_legacy_library_into_null_safe, invalid_use_of_protected_member, deprecated_member_use

import 'package:bluegreen/src/pages/selectable_recommanded_products/selectable_recommanded_products_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/custom_app_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectableRecommandedProductsScreen extends StatelessWidget {
  SelectableRecommandedProductsScreen({Key? key}) : super(key: key);
  final controller = Get.find<SelectableRecommandedProductsController>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ThemeColors.primaryColor,
      floatingActionButton: (controller.selectedIndex.value > -1)
          ? buildFloatingButton()
          : Container(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "produits adaptés".toUpperCase(),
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
              hasScrollBody: true,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [ThemeColors.primaryColor, ThemeColors.whiteColor],
                    stops: [
                      0.2,
                      0.8,
                    ],
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: height / 45,
                      ),
                      buildTypeDePeauEtPreoccupation(height),
                      SizedBox(
                        height: height / 45,
                      ),
                      SizedBox(
                        width: width,
                        height: height * 3.7 / 4,
                        child: Obx(
                          () => ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            itemCount: controller.prods.value.length,
                            physics: const NeverScrollableScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            itemBuilder: (context, index) {
                              var item = controller.prods.value[index];
                              bool isSelected = false;
                              if (index == controller.selectedIndex.value) {
                                isSelected = true;
                              }
                              if (isSelected) {
                                return GestureDetector(
                                  onTap: () {
                                    controller.selectedIndex.value = -1;
                                    isSelected = false;
                                    controller.prods.refresh();
                                  },
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 15.h),
                                    child: Stack(
                                      children: [
                                        Container(
                                            width: width,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: ThemeColors
                                                      .primaryColor
                                                      .withOpacity(0.5),
                                                  width: 1.5),
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: ThemeColors
                                                      .primaryColor
                                                      .withOpacity(0.5),
                                                  spreadRadius: 1,
                                                  blurRadius: 7,
                                                  offset: const Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                            ),
                                            child: item),
                                        buildSelectedCheck()
                                      ],
                                    ),
                                  ),
                                );
                              } else {
                                return GestureDetector(
                                  onTap: () {
                                    // ignore: avoid_print
                                    print(controller.selectedIndex.value);
                                    controller.selectedIndex.value = index;
                                    // ignore: avoid_print
                                    print(controller.selectedIndex.value);
                                    isSelected = true;
                                    controller.prods.refresh();
                                  },
                                  child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 15.h),
                                      child: item),
                                );
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFloatingButton() {
    return Padding(
      padding: EdgeInsets.only(bottom: 30.h),
      child: SizedBox(
        width: 200.0,
        height: 50.0,
        child: RawMaterialButton(
          elevation: 0.0,
          child: const Icon(
            Icons.favorite,
            color: Colors.blue,
          ),
          onPressed: () {},
        ),
      ),
    );
  }

  buildSelectedCheck() {
    return Positioned(
      left: 10.w,
      top: -15.h,
      child: Container(
        width: 30.w,
        height: 30.h,
        decoration: BoxDecoration(
          color: ThemeColors.pulseColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: ThemeColors.blackColor.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 7,
              offset: const Offset(0, 1), // changes position of shadow
            ),
          ],
        ),
        child: SvgPicture.asset(
          "assets/icons/check_active.svg",
        ),
      ),
    );
  }

  Widget buildProccupation(title) {
    return Card(
      color: Colors.transparent,
      elevation: 3,
      child: Container(
        decoration: BoxDecoration(
          color: ThemeColors.primaryThirdColor,
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
          child: Text(
            title,
            style: preoccupations,
          ),
        ),
      ),
    );
  }

  Widget buildTypeDePeauEtPreoccupation(height) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          Stack(
            children: [
              Positioned(
                right: 30.w,
                top: 30.h,
                child: const Center(
                    // child: RippleAnimation(
                    //     repeat: true,
                    //     key: _key,
                    //     color: ThemeColors.pulseColor,
                    //     minRadius: 30.r,
                    //     //  duration: const Duration(milliseconds: 5000),
                    //     //delay: const Duration(milliseconds: 5000),
                    //     ripplesCount: 3,
                    //     child: Icon(
                    //       Icons.check,
                    //       color: ThemeColors.whiteColor,
                    //       size: 22.sp,
                    //     )),
                    ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Text(
                          "Votre type de peau :",
                          style: TextStyle(
                              color: ThemeColors.whiteColor,
                              fontSize: 13.sp,
                              letterSpacing: 0.5,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w100),
                        ),
                      ),
                      Card(
                        color: Colors.transparent,
                        elevation: 3,
                        child: Container(
                          decoration: BoxDecoration(
                            color: ThemeColors.pulseColor,
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 15.w, vertical: 3.h),
                            child: Text(
                              'peau grasse'.toUpperCase(),
                              style: typeDepeauStyle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 5.h),
                        child: Text(
                          "Vos préoccupations :",
                          style: TextStyle(
                              color: ThemeColors.whiteColor,
                              fontSize: 13.sp,
                              letterSpacing: 0.5,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w100),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 5.h),
                        child: Wrap(
                          children: [
                            buildProccupation('réduire la pigmentation'),
                            buildProccupation("atténuer les poches"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
