// ignore_for_file: use_key_in_widget_constructors

import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

class MarqueListItem extends StatelessWidget {
  final int productCount;
  final String title;

  const MarqueListItem({
    required this.title,
    required this.productCount,
  });

  @override
  Widget build(BuildContext context) {
    // return buildShimmer();
    return Padding(
      padding: EdgeInsets.only(right: 15.0.w),
      child: SizedBox(
        width: 120.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 100.h,
              decoration: BoxDecoration(
                  color: ThemeColors.imageGreyColor,
                  borderRadius: BorderRadius.circular(5)),
              child: Center(
                child: SvgPicture.asset("assets/icons/image_icon.svg"),
              ),
            ),
            SizedBox(
              height: 10.5.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: 90.w,
                  child: Text(
                    '$title ',
                    overflow: TextOverflow.ellipsis,
                    style: marqueHomeTextStyle,
                  ),
                ),
                Text(
                  '($productCount)',
                  style: productsCountHomeTextStyle,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildShimmer() {
    return Shimmer.fromColors(
        enabled: true,
        baseColor: ThemeColors.imageGreyColor,
        highlightColor: ThemeColors.primaryThirdColor,
        period: const Duration(seconds: 2),
        child: Padding(
          padding: EdgeInsets.only(right: 15.0.w),
          child: SizedBox(
            width: 120.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerWidget.rectangular(width: 120.w, height: 100.h),
                SizedBox(
                  height: 10.5.h,
                ),
                Row(
                  children: [
                    ShimmerWidget.rectangular(width: 100.w, height: 10.h),
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}
