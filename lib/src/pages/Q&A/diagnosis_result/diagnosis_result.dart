// ignore_for_file: import_of_legacy_library_into_null_safe

import 'package:bluegreen/src/pages/Q&A/diagnosis_result/diagnosis_result_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/box_list_item.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DiagnosisResultsScreen extends StatelessWidget {
  DiagnosisResultsScreen({Key? key}) : super(key: key);
  final controller = Get.find<DiagnosisResultController>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    List<Widget> myTabViews = <Widget>[
      buildTabContent(height),
      buildTabContent(height),
      buildTabContent(height),
    ];

    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          //  padding: EdgeInsets.symmetric(horizontal: 20.w),

          width: MediaQuery.of(context).size.width,
          color: ThemeColors.primaryColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 60.h,
              ),
              Center(
                child: Text(
                  "Vous nous avez confié",
                  style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontSize: 18.sp,
                      letterSpacing: 0,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.normal),
                ),
              ),
              SizedBox(
                height: height / 45,
              ),
              buildTypeDePeauEtPreoccupation(height),
              SizedBox(
                height: height / 20,
              ),
              TabBar(
                  controller: controller.tabController,
                  indicatorColor: ThemeColors.primaryAccentColor,
                  indicatorWeight: 5.0,
                  indicatorSize: TabBarIndicatorSize.label,
                  unselectedLabelColor: ThemeColors.unselectedLabelColor,
                  labelStyle: selectedLabel,
                  unselectedLabelStyle: unselectedLabel,
                  isScrollable: false,
                  tabs: controller.myTabs),
              SizedBox(
                height: height / 20,
              ),
              buildTabBarView(context, myTabViews),
              SizedBox(
                height: height / 20,
              ),
              Center(
                child: Text(
                  "Pour vous !".toUpperCase(),
                  style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontSize: 13.sp,
                      letterSpacing: 1,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w400),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(
                  thickness: 1.5,
                  color: ThemeColors.whiteColor.withOpacity(0.29),
                ),
              ),
              SizedBox(
                height: height / 40,
              ),
              buildBoxes(),
              SizedBox(
                height: height / 20,
              ),
              buildProducts(),
              SizedBox(
                height: height / 20,
              ),
              Center(child: buildMarketPlaceBanner(width)),
              SizedBox(
                height: height / 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTabBarView(context, myTabViews) {
    return SizedBox(
      height: 380.h,
      child: TabBarView(
        controller: controller.tabController,
        children: myTabViews,
        physics: const NeverScrollableScrollPhysics(),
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

  Widget buildTabContent(height) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      controller: controller.scrollController,
      child: SizedBox(
        height: 368.h,
        width: 655.w,
        child: Stack(children: [
          Positioned(
              left: 300.w,
              child: GestureDetector(
                onTap: () => controller.scroll(300.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "À éviter".toUpperCase(),
                      style: TextStyle(
                          color: ThemeColors.whiteColor,
                          fontSize: 13.sp,
                          letterSpacing: 0.5,
                          fontFamily: "Poppins",
                          fontWeight: FontWeight.w700),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 5.h),
                      child: Container(
                        decoration: BoxDecoration(
                            color: ThemeColors.redColor,
                            border: Border.all(
                                color: ThemeColors.whiteColor, width: 1.w),
                            borderRadius: BorderRadius.circular(10.r)),
                        width: 336.w,
                        height: 344.h,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Padding(
                            padding: EdgeInsets.only(left: 50.w),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 15.h),
                                    child: Text(
                                      "Selon vos caractéristique physique, votre style de vie et vos sensibilités et valeurs.",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: ThemeColors.whiteColor,
                                          fontSize: 10.sp,
                                          fontFamily: "Poppins",
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                  buildConseilRow(
                                      "Utilisez des crèmes hydratantes à texture légère.",
                                      true),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 5.h,
                                    ),
                                    child: const Divider(
                                      color: ThemeColors.imageGreyColor,
                                      thickness: 1,
                                    ),
                                  ),
                                  buildConseilRow(
                                      "Utilisez un gommage doux une fois par quizaine.",
                                      true),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 5.h,
                                    ),
                                    child: const Divider(
                                      color: ThemeColors.imageGreyColor,
                                      thickness: 1,
                                    ),
                                  ),
                                  buildConseilRow(
                                      "Lavez-vous le visage matin et soir avec un gel nettoyant.",
                                      true),
                                ]),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )),
          GestureDetector(
            onTap: () => controller.scroll(1.0),
            child: Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sans moderation".toUpperCase(),
                    style: TextStyle(
                        color: ThemeColors.whiteColor,
                        fontSize: 13.sp,
                        letterSpacing: 0.5,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w700),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 17.h),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.r)),
                      width: 320.w,
                      height: 310.h,
                      child: Padding(
                        padding: EdgeInsets.only(top: height / 20),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildConseilRow(
                                    "Utilisez des crèmes hydratantes à texture légère.",
                                    false),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 5.h,
                                  ),
                                  child: const Divider(
                                    color: ThemeColors.imageGreyColor,
                                    thickness: 1.5,
                                  ),
                                ),
                                buildConseilRow(
                                    "Utilisez un gommage doux une fois par quizaine.",
                                    false),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 5.h,
                                  ),
                                  child: const Divider(
                                    color: ThemeColors.imageGreyColor,
                                    thickness: 1.5,
                                  ),
                                ),
                                buildConseilRow(
                                    "Lavez-vous le visage matin et soir avec un gel nettoyant.",
                                    false),
                              ]),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ]),
      ),
    );
  }

  Widget buildConseilRow(String text, bool aEviter) {
    return aEviter
        ? Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                minRadius: 32.r,
                backgroundColor: ThemeColors.imageGreyColor,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    text,
                    style: TextStyle(
                        color: ThemeColors.whiteColor,
                        fontSize: 10.sp,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w400),
                  ),
                ),
              )
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                minRadius: 32.r,
                backgroundColor: ThemeColors.imageGreyColor,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    text,
                    style: TextStyle(
                        color: ThemeColors.textColor,
                        fontSize: 10.sp,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w400),
                  ),
                ),
              )
            ],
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
          SizedBox(
            height: height / 20,
          ),
          Center(
            child: Text(
              "Voici Nos conseils".toUpperCase(),
              style: TextStyle(
                  color: ThemeColors.whiteColor,
                  fontSize: 13.sp,
                  letterSpacing: 0,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w600),
            ),
          ),
          Divider(
            thickness: 1.5,
            color: ThemeColors.whiteColor.withOpacity(0.29),
          ),
        ],
      ),
    );
  }

  Widget buildBoxes() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Boxes adaptés",
                style: TextStyle(
                  color: ThemeColors.whiteColor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'Poppins',
                  fontSize: 16.sp,
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Get.toNamed("/recommanded_boxes");
                  },
                  child: Text(
                    "Tout voir »",
                    style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Source Serif Pro',
                      letterSpacing: -0.5,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          buildBoxesCarousel()
        ],
      ),
    );
  }

  Widget buildBoxesCarousel() {
    const List<Widget> boxes = [
      BoxListItem(
        isDiscounted: true,
        discountPercentage: 20,
        title: "Ombre zest d`orange",
        isRecommandation: true,
        price: 250,
      ),
      BoxListItem(
        isDiscounted: false,
        discountPercentage: 20,
        title: "Ombre zest d`orange",
        isRecommandation: true,
        price: 250,
      ),
      BoxListItem(
        isDiscounted: true,
        discountPercentage: 50,
        isRecommandation: true,
        title: "Ombre zest d`orange",
        price: 250,
      ),
    ];

    return CarouselSlider(
      items: boxes,
      options: CarouselOptions(
        height: 170.h,
        aspectRatio: 16 / 9,
        viewportFraction: 1.05,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        autoPlayAnimationDuration: const Duration(milliseconds: 1000),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: false,
        scrollDirection: Axis.horizontal,
      ),
    );
  }

  Widget buildProducts() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Produits adaptés",
                style: TextStyle(
                  color: ThemeColors.whiteColor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'Poppins',
                  fontSize: 18.sp,
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => Get.toNamed("/recommanded_products"),
                  child: Text(
                    "Tout voir »",
                    style: TextStyle(
                      color: ThemeColors.whiteColor,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Source Serif Pro',
                      letterSpacing: -0.5,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: 10.w),
            child: buildProductsCarousel(),
          )
        ],
      ),
    );
  }

  Widget buildProductsCarousel() {
    return CarouselSlider(
      items: controller.prods,
      options: CarouselOptions(
        height: 240.h,
        //aspectRatio: 16 / 9,
        viewportFraction: 0.52,
        initialPage: 0,
        enableInfiniteScroll: true,
        enlargeCenterPage: false,
        scrollDirection: Axis.horizontal,
      ),
    );
  }

  Widget buildMarketPlaceBanner(width) {
    return Stack(
      children: [
        Container(
          width: width - 80.w,
          height: 145.h,
          decoration: BoxDecoration(
              color: ThemeColors.whiteColor,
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
              padding: EdgeInsets.symmetric(
                horizontal: 70.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Découvrez la marketplace',
                    style: TextStyle(
                      color: ThemeColors.textColor,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Source Serif Pro',
                      letterSpacing: -0.5,
                      fontSize: 14.sp,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Text(
                      'Des produits cleans & green adaptés à vos besoins, préoccupations et allergies.',
                      style: TextStyle(
                        color: ThemeColors.textColor,
                        fontWeight: FontWeight.w300,
                        fontFamily: 'Poppins',
                        letterSpacing: -0.5,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              )),
        ),
        Positioned(
            left: -20.w,
            top: 30.h,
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
                radius: 39.r,
                backgroundColor: ThemeColors.pulseColor,
                child: SvgPicture.asset("assets/icons/shop.svg"),
              ),
            )),
        Positioned(
            right: -10.w,
            child: Container(
              height: 145.h,
              decoration: BoxDecoration(
                  color: ThemeColors.pulseColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10.r),
                    bottomRight: Radius.circular(10.r),
                  )),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: SvgPicture.asset("assets/icons/accordion.svg",
                      width: 10.w),
                ),
              ),
            )),
      ],
    );
  }
}
