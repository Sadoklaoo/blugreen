// ignore_for_file: import_of_legacy_library_into_null_safe

import 'package:bluegreen_app/src/pages/Q&A/diagnosis_result/diagnosis_result_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:get/get.dart';
import 'package:ripple_animation/ripple_animation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DiagnosisResultsScreen extends StatelessWidget {
  DiagnosisResultsScreen({Key? key}) : super(key: key);
  final controller = Get.find<DiagnosisResultController>();
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    Key _key = UniqueKey();
    List<Widget> myTabViews = <Widget>[
      ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Container(
            width: 200,
            color: Colors.white,
          ),
          Container(
            width: 200,
            color: Colors.red,
          ),
        ],
      ),
      ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Container(
            width: 200,
            color: Colors.white,
          ),
          Container(
            width: 200,
            color: Colors.red,
          ),
        ],
      ),
      ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Stack(
            children: [
              Container(
                width: 300.w,
                color: Colors.red,
              ),
              Container(
                width: 200.w,
                color: Colors.white,
              ),
            ],
          ),
        ],
      ),
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          height: MediaQuery.of(context).size.height,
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
              Stack(
                children: [
                  Positioned(
                    right: 30.w,
                    top: 30.h,
                    child: Center(
                      child: RippleAnimation(
                          repeat: true,
                          key: _key,
                          color: ThemeColors.pulseColor,
                          minRadius: 30.r,
                          //  duration: const Duration(milliseconds: 5000),
                          //delay: const Duration(milliseconds: 5000),
                          ripplesCount: 3,
                          child: Icon(
                            Icons.check,
                            color: ThemeColors.whiteColor,
                            size: 22.sp,
                          )),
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
              buildTabBarView(context, myTabViews)
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTabBarView(context, myTabViews) {
    return SizedBox(
      height: 300.h,
      child: TabBarView(
        controller: controller.tabController,
        children: myTabViews,
        physics: const NeverScrollableScrollPhysics(),
      ),
    );
  }

  buildProccupation(title) {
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
}
