import 'package:bluegreen_app/src/pages/order_confirmation/order_confirmation_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_strings.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class OrderConfirmationScreen extends StatelessWidget {
  OrderConfirmationScreen({Key? key}) : super(key: key);

  final controller = Get.find<OrderConfirmationController>();
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Confirmation".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: '',
              leadingPressed: () {
                Navigator.pop(context);
              },
              trailingPressed: () {},
              buildAccount: false,
              isPinned: true,
            ),
            SliverFillRemaining(
              hasScrollBody: true,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: SizedBox(
                        width: 700.w,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Obx(
                              () => SizedBox(
                                width: MediaQuery.of(context).size.width,
                                height: height * 3 / 5,
                                child: ListView.builder(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: controller.products.length,
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8.h, horizontal: 20.w),
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      var prod =
                                          // ignore: invalid_use_of_protected_member
                                          controller.products.value[index];
                                      return buildListItem(prod, width);
                                    }),
                              ),
                            ),
                            controller.isShipped
                                ? buildRow("Frais de livraison", "7 DT")
                                : Container(),
                            buildRow("Adresse", "14, rue hippo, 2045 la Marsa"),
                            buildLocation("Pharmacie X,", "Distance 750m"),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Date",
                                        style: confirmationHint2TextStyle,
                                      ),
                                      Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 8.h),
                                        child: Row(
                                          children: [
                                            Text("01.03.2022",
                                                style: confirmationTextStyle),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                  left: width / 6),
                                              child: SvgPicture.asset(
                                                AppStrings.app_assets_icons +
                                                    'calendar.svg',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Heure",
                                        style: confirmationHint2TextStyle,
                                      ),
                                      Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 8.h),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text("15:00",
                                                style: confirmationTextStyle),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                  left: width / 5),
                                              child: SvgPicture.asset(
                                                AppStrings.app_assets_icons +
                                                    'time.svg',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 20.h),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: ThemeColors.primaryAccentColor,
                                    borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(10.r),
                                        bottomRight: Radius.circular(10.r))),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.w,
                                    vertical: 10.h,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Total :',
                                          style: cartTotalTitleWhite),
                                      Text(
                                        '55.0 DT',
                                        style: cartTotalTitleWhite,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height / 20,
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints.tightFor(width: 240.w, height: 44.h),
                        child: ElevatedButton(
                          onPressed: () {
                            Get.toNamed("/payment_card_options");
                          },
                          child: Text(
                            'Confirmer',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: 'Source Serif Pro',
                              fontWeight: FontWeight.w600,
                              color: ThemeColors.whiteColor,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            primary: ThemeColors.primaryAccentColor,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height / 20,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildRow(header, text) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(header, style: confirmationHintTextStyle),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Text(
              text,
              style: confirmationTextStyle,
            ),
          ),
          const Divider(),
        ],
      ),
    );
  }

  buildCard(available, title, desc) {
    if (available) {
      return Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(15.r),
          onTap: () {},
          child: SizedBox(
            width: 700.w,
            height: 110.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    title,
                    style: shippmentChoiceTitleEnable,
                  ),
                  Text(
                    desc,
                    style: shippmentChoiceDescEnable,
                  )
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      return Card(
        elevation: 3,
        color: Colors.white.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                title,
                style: shippmentChoiceTitleDisable,
              ),
              Text(
                desc,
                style: shippmentChoiceDescDisable,
              )
            ],
          ),
        ),
      );
    }
  }

  buildLocation(title, distance) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 30.w),
        decoration: BoxDecoration(
            color: ThemeColors.primaryColor,
            borderRadius: BorderRadius.all(Radius.circular(10.r))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: locationSelectedTS,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.h),
                  child: Text(
                    distance,
                    style: distanceConfirmationTS,
                  ),
                )
              ],
            ),
            CircleAvatar(
              minRadius: 10.r,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                backgroundColor: ThemeColors.primaryAccentColor,
                minRadius: 7.r,
              ),
            )
          ],
        ),
      ),
    );
  }

  buildListItem(prod, width) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                constraints: BoxConstraints(
                  minHeight: 80.h,
                  minWidth: 80.w,
                  maxHeight: 100.h,
                  maxWidth: 100.w,
                ),
                child: Image.asset("assets/images/" + prod["image"],
                    fit: BoxFit.scaleDown),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: width / 3,
                    child: Text(
                      prod["title"],
                      overflow: TextOverflow.ellipsis,
                      style: cartCardTitle,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    prod["prix"].toString() + ' DT',
                    style: bannerDesc,
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Container(
                      width: 25.w,
                      height: 25.h,
                      decoration: BoxDecoration(
                        color: ThemeColors.greyCountColor,
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                      child: Center(child: Text(prod["quantity"].toString())),
                    ),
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
