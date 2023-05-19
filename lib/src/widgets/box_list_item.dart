import 'package:bluegreen/src/pages/box_details/box_details.dart';
import 'package:bluegreen/src/pages/box_details/box_details_controller.dart';
import 'package:bluegreen/src/pages/box_recommanded_details/box_recommanded_details.dart';
import 'package:bluegreen/src/pages/box_recommanded_details/box_recommanded_details_controller.dart';
import 'package:bluegreen/src/pages/root/fragments/home_fragment/home_fragment_controller.dart';
import 'package:bluegreen/src/pages/root/root_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class BoxListItem extends StatelessWidget {
  final bool isDiscounted;
  final bool isRecommandation;
  final int discountPercentage;
  final String title;
  final double price;

  // ignore: use_key_in_widget_constructors
  const BoxListItem({
    required this.isDiscounted,
    required this.isRecommandation,
    required this.discountPercentage,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    // return buildShimmer();
    return InkWell(
      onTap: () {
        if (isRecommandation) {
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            Get.lazyPut(() => BoxRecommandedDetailsController());

            return BoxRecommandedDetailsScreen(
              // product: product,
              thumbColor: ThemeColors.pulseColor,
              isAvailable: true,
              isDiscounted: isDiscounted,
              allergiesSetted: false,
              discountPerc: discountPercentage,
            );
          }));
        } else {
          RootController.to.setDetailPage(true, "Box");
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            Get.lazyPut(() => HomeFragmentController());
            Get.lazyPut(() => BoxDetailsController());

            return BoxDetailsScreen(
              // product: product,
              thumbColor: ThemeColors.pulseColor,
              isAvailable: true,
              isDiscounted: isDiscounted,
              allergiesSetted: false,
              discountPerc: discountPercentage,
            );
          }));
        }
      },
      child: Container(
        width: 315.w,
        decoration: BoxDecoration(
            color: ThemeColors.imageGreyColor,
            borderRadius: BorderRadius.circular(5.r)),
        child: Stack(children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
        ]),
      ),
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
}
