import 'package:bluegreen/src/pages/product_details/product_details.dart';
import 'package:bluegreen/src/pages/product_details/product_details_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class RecommandedProductListItem extends StatelessWidget {
  final bool isDiscounted;
  final int discountPercentage;
  final String title;
  final List<int> ingredients;
  final double price;
  final bool clickEnabled;

  // ignore: use_key_in_widget_constructors
  const RecommandedProductListItem(
      {required this.isDiscounted,
      required this.discountPercentage,
      required this.title,
      required this.price,
      required this.clickEnabled,
      required this.ingredients});

  @override
  Widget build(BuildContext context) {
    // return buildShimmer()
    if (clickEnabled) {
      return InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            Get.lazyPut(() => ProductDetailsController());

            return ProductDetailsScreen(
              // product: product,
              thumbColor: ThemeColors.pulseColor,
              isAvailable: true,
              isDiscounted: isDiscounted,
              allergiesSetted: false,
              discountPerc: discountPercentage,
            );
          }));
        },
        child: Container(
          width: 315.w,
          decoration: BoxDecoration(
              color: ThemeColors.imageGreyColor,
              borderRadius: BorderRadius.circular(5.r)),
          child: Stack(children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 30.0.w, top: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: 120.w,
                        child: Text(
                          title,
                          style: boxTitleTextStyle,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: buildIngredientsCount(),
                      ),
                      Text(
                        '$price DT',
                        style: boxPriceTextStyle,
                      ),
                    ],
                  ),
                ),

                Container(
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(5.r)),
                  child: Image.asset(
                    "assets/images/box_image.png",
                    fit: BoxFit.fitHeight,
                  ),
                ),
                //   SvgPicture.asset("assets/icons/box_image.svg"),
              ],
            ),
            buildDiscount(),
            buildAllergyTolerence()
          ]),
        ),
      );
    } else {
      return InkWell(
        child: Container(
          width: 315.w,
          decoration: BoxDecoration(
              color: ThemeColors.imageGreyColor,
              borderRadius: BorderRadius.circular(5.r)),
          child: Stack(children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 30.0.w, top: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: 120.w,
                        child: Text(
                          title,
                          style: boxTitleTextStyle,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: buildIngredientsCount(),
                      ),
                      Text(
                        '$price DT',
                        style: boxPriceTextStyle,
                      ),
                    ],
                  ),
                ),

                Container(
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(5.r)),
                  child: Image.asset(
                    "assets/images/box_image.png",
                    fit: BoxFit.fitHeight,
                  ),
                ),
                //   SvgPicture.asset("assets/icons/box_image.svg"),
              ],
            ),
            buildDiscount(),
            buildAllergyTolerence()
          ]),
        ),
      );
    }
  }

  Widget buildShimmer() {
    return Shimmer.fromColors(
        enabled: true,
        baseColor: ThemeColors.imageGreyColor,
        highlightColor: ThemeColors.primaryThirdColor,
        period: const Duration(seconds: 2),
        child: ShimmerWidget.rectangular(width: 315.w, height: 160.h));
  }

  buildAllergyTolerence() {
    return Positioned(
      right: 10.w,
      bottom: 10.h,
      child: Container(
        width: 30.w,
        height: 30.h,
        decoration: const BoxDecoration(
            color: ThemeColors.pulseColor, shape: BoxShape.circle),
        child: SvgPicture.asset(
          "assets/icons/flame.svg",
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }

  buildDiscount() {
    return isDiscounted
        ? Positioned(
            right: 0.w,
            child: Container(
              decoration: BoxDecoration(
                  color: ThemeColors.remiseColor,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(5.r),
                      bottomLeft: Radius.circular(5.r))),
              width: 39.w,
              height: 24.h,
              child: Center(
                child: Text(
                  "-$discountPercentage%",
                  style: remiseTextStyle,
                ),
              ),
            ),
          )
        : Container();
  }

  buildIngredientsCount() {
    int greenCount = ingredients[0];
    int yellowCount = ingredients[1];
    int redCount = ingredients[2];
    return Row(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 1.w),
          child: Container(
            width: 18.w,
            height: 18.h,
            decoration: const BoxDecoration(
                color: ThemeColors.greenIngrColor, shape: BoxShape.circle),
            child: Center(
                child: Text(
              '$greenCount',
              style: ingredientTextStyle,
            )),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 1.w),
          child: Container(
            width: 18.w,
            height: 18.h,
            decoration: const BoxDecoration(
                color: ThemeColors.yellowIngrColor, shape: BoxShape.circle),
            child: Center(
                child: Text(
              '$yellowCount',
              style: ingredientTextStyle,
            )),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 1.0.w),
          child: Container(
            width: 18.w,
            height: 18.h,
            decoration: const BoxDecoration(
                color: ThemeColors.redIngrColor, shape: BoxShape.circle),
            child: Center(
              child: Text(
                '$redCount',
                style: ingredientTextStyle,
              ),
            ),
          ),
        ),
        SizedBox(
          width: 5.w,
        )
      ],
    );
  }
}
