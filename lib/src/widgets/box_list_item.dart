import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class BoxListItem extends StatelessWidget {
  final bool isDiscounted;
  final int discountPercentage;
  final String title;
  final double price;

  // ignore: use_key_in_widget_constructors
  const BoxListItem({
    required this.isDiscounted,
    required this.discountPercentage,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    // return buildShimmer();
    return Container(
      width: 315.w,
      decoration: BoxDecoration(
          color: ThemeColors.imageGreyColor,
          borderRadius: BorderRadius.circular(5)),
      child: Stack(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 30.0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: 120.w,
                    child: Text(
                      title,
                      style: boxTitleTextStyle,
                    ),
                  ),
                  Text(
                    '$price DT',
                    style: boxPriceTextStyle,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 10.w,
            ),
            Image.asset("assets/images/box_image.png"),
            //   SvgPicture.asset("assets/icons/box_image.svg"),
          ],
        ),
        buildDiscount(),
      ]),
    );
  }

  Widget buildShimmer() {
    return Shimmer.fromColors(
        enabled: true,
        baseColor: ThemeColors.imageGreyColor,
        highlightColor: ThemeColors.primaryThirdColor,
        period: const Duration(seconds: 2),
        child: ShimmerWidget.rectangular(width: 315.w, height: 160.h));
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
}
