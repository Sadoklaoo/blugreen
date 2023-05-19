// ignore_for_file: import_of_legacy_library_into_null_safe

import 'package:bluegreen/src/pages/recommanded_products/recommanded_products_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/custom_app_bar.dart';
import 'package:bluegreen/src/widgets/recommanded_product_list_item.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecommandedProductsScreen extends StatelessWidget {
  RecommandedProductsScreen({Key? key}) : super(key: key);
  final controller = Get.find<RecommandedProductsController>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ThemeColors.primaryColor,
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
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          itemCount: 4,
                          physics: const NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.vertical,
                          itemBuilder: (context, item) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 15.h),
                              child: const RecommandedProductListItem(
                                isDiscounted: true,
                                clickEnabled: true,
                                discountPercentage: 10,
                                title: "Ombre zest d’orange",
                                price: 250,
                                ingredients: [2, 3, 4],
                              ),
                            );
                          },
                        ),
                      ),
                      // Stack(
                      //   children: [
                      //     SizedBox(
                      //       height: height / 45,
                      //     ),
                      //     Positioned(
                      //       child: Container(
                      //         width: width,
                      //         height: height,
                      //         color: Colors.white,
                      //       ),
                      //     ),

                      //   ],
                      // )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    // return Scaffold(
    //   body: SingleChildScrollView(
    //     scrollDirection: Axis.vertical,
    //     child: Container(
    //       //  padding: EdgeInsets.symmetric(horizontal: 20.w),

    //       width: MediaQuery.of(context).size.width,
    //       color: ThemeColors.primaryColor,
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           SizedBox(
    //             height: 60.h,
    //           ),
    //           Center(
    //             child: Text(
    //               "Vous nous avez confié",
    //               style: TextStyle(
    //                   color: ThemeColors.whiteColor,
    //                   fontSize: 18.sp,
    //                   letterSpacing: 0,
    //                   fontFamily: "Poppins",
    //                   fontWeight: FontWeight.normal),
    //             ),
    //           ),
    //           SizedBox(
    //             height: height / 45,
    //           ),
    //           buildTypeDePeauEtPreoccupation(height),
    //           SizedBox(
    //             height: height / 20,
    //           ),
    //           Center(
    //             child: Text(
    //               "Pour vous !".toUpperCase(),
    //               style: TextStyle(
    //                   color: ThemeColors.whiteColor,
    //                   fontSize: 13.sp,
    //                   letterSpacing: 1,
    //                   fontFamily: "Poppins",
    //                   fontWeight: FontWeight.w400),
    //             ),
    //           ),
    //           Padding(
    //             padding: EdgeInsets.symmetric(horizontal: 20.w),
    //             child: Divider(
    //               thickness: 1.5,
    //               color: ThemeColors.whiteColor.withOpacity(0.29),
    //             ),
    //           ),
    //           SizedBox(
    //             height: height / 40,
    //           ),
    //           buildBoxes(),
    //           SizedBox(
    //             height: height / 20,
    //           ),
    //           buildProducts(),
    //           SizedBox(
    //             height: height / 20,
    //           ),
    //           Center(child: buildMarketPlaceBanner()),
    //           SizedBox(
    //             height: height / 20,
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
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
