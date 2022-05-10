// ignore_for_file: invalid_use_of_protected_member

import 'package:bluegreen_app/src/pages/root/fragments/cart_fragment/cart_fragment_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:bluegreen_app/src/utils/app_theme_colors.dart';

class CartFragement extends GetView<CartFragmentController> {
  const CartFragement({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildHomeScreen(context);
  }

  Widget buildHomeScreen(context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: ThemeColors.whiteColor,
        body: CustomScrollView(
          shrinkWrap: true,
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: ThemeColors.whiteColor,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: height / 15,
                        ),
                        Text(
                          'My Cart',
                          style: cartTitle,
                        ),
                        SizedBox(
                          height: height / 50,
                        ),
                        Obx(
                          () => SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: height * 3 / 5,
                            child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: controller.products.length,
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                itemBuilder: (BuildContext context, int index) {
                                  var prod = controller.products.value[index];
                                  return buildListItem(prod, width);
                                }),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: BoxConstraints.tightFor(
                                  width: 315.w, height: 48.h),
                              child: ElevatedButton(
                                onPressed: () {
                                  Get.toNamed("/order_confirmation");
                                },
                                child: Text(
                                  "Payer",
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w700,
                                    color: ThemeColors.whiteColor,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  primary: ThemeColors.primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: DottedBorder(
                                color: ThemeColors.greyBorderColor,
                                strokeWidth: 1,
                                dashPattern: const [15],
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 15.h, horizontal: 20.w),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Total :', style: cartTotalTitle),
                                      Obx(() => Text(
                                            controller.totalPrice.value
                                                    .toString() +
                                                ' DT',
                                            style: cartTotalTitle,
                                          ))
                                    ],
                                  ),
                                )))
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ));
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
              Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: InkWell(
                  onTap: () {
                    var index = controller.products.indexOf(prod);

                    controller.totalPrice.value -=
                        prod["prix"] * prod["quantity"];
                    controller.totalPrice.refresh();
                    controller.products.removeAt(index);
                    controller.products.refresh();
                  },
                  child: Container(
                    width: 25.w,
                    height: 25.h,
                    decoration: BoxDecoration(
                      color: ThemeColors.redColor,
                      borderRadius: BorderRadius.circular(3.r),
                    ),
                    child: Center(
                        child: Icon(
                      Icons.close,
                      color: ThemeColors.whiteColor,
                      size: 18.sp,
                    )),
                  ),
                ),
              ),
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
                  InkWell(
                    onTap: () {
                      var index = controller.products.indexOf(prod);
                      if (prod["quantity"] > 0) {
                        prod["quantity"] -= 1;
                        controller.totalPrice.value -= prod["prix"];
                        controller.totalPrice.refresh();
                        controller.products.removeAt(index);
                        controller.products.insert(index, prod);
                        controller.products.refresh();
                      }
                    },
                    child: Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        color: ThemeColors.blackColor,
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                      child: Center(
                          child: Icon(
                        Icons.remove,
                        color: ThemeColors.whiteColor,
                        size: 18.sp,
                      )),
                    ),
                  ),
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
                  InkWell(
                    onTap: () {
                      var index = controller.products.indexOf(prod);
                      prod["quantity"] += 1;
                      controller.totalPrice.value += prod["prix"];
                      controller.totalPrice.refresh();
                      controller.products.removeAt(index);
                      controller.products.insert(index, prod);
                      controller.products.refresh();
                    },
                    child: Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        color: ThemeColors.blackColor,
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                      child: Center(
                          child: Icon(
                        Icons.add,
                        color: ThemeColors.whiteColor,
                        size: 18.sp,
                      )),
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
