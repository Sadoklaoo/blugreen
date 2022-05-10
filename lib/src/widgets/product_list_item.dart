// ignore_for_file: use_key_in_widget_constructors

import 'package:bluegreen_app/src/pages/product_details/product_details.dart';
import 'package:bluegreen_app/src/pages/root/fragments/home_fragment/home_fragment_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../pages/root/root_controller.dart';

class ProductListItem extends StatelessWidget {
  final bool isDiscounted;
  final int discountPercentage;
  final bool allergiesSetted;
  final Color thumbColor;
  final String title;
  final double price;
  final List<int> ingredientsCounts;
  final bool isWhite;
  //final onPressed ontap;

  const ProductListItem({
    required this.isDiscounted,
    required this.discountPercentage,
    required this.allergiesSetted,
    required this.title,
    required this.price,
    required this.ingredientsCounts,
    required this.thumbColor,
    required this.isWhite,
  });

  @override
  Widget build(BuildContext context) {
    // return buildShimmer();
    return InkWell(
      onTap: () {
        RootController.to.setDetailPage(true);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          Get.lazyPut(() => HomeFragmentController());

          return ProductDetailsScreen(
            // product: product,
            thumbColor: thumbColor,
            isAvailable: true,
            isDiscounted: isDiscounted,
            allergiesSetted: allergiesSetted,
            discountPerc: discountPercentage,
          );
        }));
      },
      child: SizedBox(
          width: 150.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  decoration: BoxDecoration(
                      color: ThemeColors.imageGreyColor,
                      borderRadius: BorderRadius.circular(5.r)),
                  child: Stack(
                    // ignore: deprecated_member_use
                    overflow: Overflow.visible,
                    children: [
                      Center(
                          child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5.r)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(5.r),
                          child: Image.asset(
                            "assets/images/mousse.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                      )),
                      buildDiscount(),
                      buildAllergyTolerence()
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 12.h,
              ),
              Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: isWhite ? itemTitleWhiteTextStyle : itemTitleTextStyle,
              ),
              SizedBox(
                height: 8.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$price DT',
                    style:
                        isWhite ? itemPriceWhiteTextStyle : itemPriceTextStyle,
                  ),
                  buildIngredientsCount()
                ],
              )
            ],
          )),
    );
  }

  Widget buildShimmer() {
    return Shimmer.fromColors(
      enabled: true,
      baseColor: ThemeColors.imageGreyColor,
      highlightColor: ThemeColors.primaryThirdColor,
      period: const Duration(seconds: 2),
      child: SizedBox(
          width: 150.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerWidget.rectangular(width: 150.w, height: 150.h),
              SizedBox(
                height: 12.h,
              ),
              ShimmerWidget.rectangular(width: 150.w, height: 10.h),
              SizedBox(
                height: 8.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ShimmerWidget.rectangular(width: 80.w, height: 20.h),
                  buildIngredientsCountShimmer()
                ],
              )
            ],
          )),
    );
  }

  buildIngredientsCountShimmer() {
    return Row(
      children: [
        ShimmerWidget.circular(width: 15.w, height: 15.h),
        ShimmerWidget.circular(width: 15.w, height: 15.h),
        ShimmerWidget.circular(width: 15.w, height: 15.h),
      ],
    );
  }

  buildIngredientsCount() {
    int greenCount = ingredientsCounts[0];
    int yellowCount = ingredientsCounts[1];
    int redCount = ingredientsCounts[2];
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

  buildDiscount() {
    return isDiscounted
        ? Positioned(
            right: 0.w,
            child: Container(
              decoration: const BoxDecoration(
                  color: ThemeColors.remiseColor,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(5),
                      bottomLeft: Radius.circular(5))),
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

  buildAllergyTolerence() {
    return allergiesSetted
        ? Positioned(
            right: 10.w,
            bottom: -5.h,
            child: Container(
              width: 30.w,
              height: 30.h,
              decoration:
                  BoxDecoration(color: thumbColor, shape: BoxShape.circle),
              child: SvgPicture.asset(
                "assets/icons/flame.svg",
                fit: BoxFit.scaleDown,
              ),
            ),
          )
        : Container();
  }
}
