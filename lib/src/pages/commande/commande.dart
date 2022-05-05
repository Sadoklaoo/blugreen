import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../widgets/custom_app_bar.dart';

class CommandeScreen extends StatelessWidget {
  const CommandeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Mes Commandes".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: '',
              leadingPressed: () {
                Navigator.pop(context);
              },
              buildAccount: false,
              isPinned: true,
            ),
            //  Container(color: ThemeColors.blackColor),
            // SliverList(delegate: SliverChildBuilderDelegate((context, index) {
            //   return Row(
            //     children: [
            //       Image.asset("assets/images/box_image.png"),
            //     ],
            //   );
            // })),
            SliverToBoxAdapter(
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 30.h,
                            ),
                            ListView.builder(
                              itemCount: 15,
                              shrinkWrap: true,
                              // padding: EdgeInsets.symmetric(vertical: 5.h),
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                  onTap: () => Get.toNamed("/detailCommande"),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            constraints: BoxConstraints(
                                              minHeight: 80.h,
                                              minWidth: 80.w,
                                              maxHeight: 110.h,
                                              maxWidth: 110.w,
                                            ),
                                            child: Image.asset(
                                                "assets/images/box_image.png",
                                                fit: BoxFit.scaleDown),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left: 20.w, top: 20.h),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 180.w,
                                                  child: Text(
                                                    'Lorem Ipsum Mashtosh sqdfqsfqsfqsdqsdq',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: parrainage,
                                                  ),
                                                ),
                                                Text(
                                                  '#code_cmd_0000H',
                                                  style: parainnage,
                                                ),
                                                SizedBox(
                                                  height: 5.h,
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration: BoxDecoration(
                                                          color: ThemeColors
                                                              .greenColor,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      3.r)),
                                                      child: Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    20.w),
                                                        child: Text(
                                                          'Livré',
                                                          style: commandeTag,
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          left: 10.w),
                                                      child: Text(
                                                        '01.01.2022 à 11:15',
                                                        style: commandeDate,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Divider(
                                        height: 1.h,
                                        color: ThemeColors.dividerGreyColor,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            )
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
}
