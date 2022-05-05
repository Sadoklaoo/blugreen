// ignore_for_file: use_key_in_widget_constructors

import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerWidget extends StatelessWidget {
  final double width;
  final double height;
  final ShapeBorder shapeBorder;

  const ShimmerWidget.rectangular({required this.width, required this.height})
      : shapeBorder = const RoundedRectangleBorder();

  const ShimmerWidget.circular(
      {required this.width,
      required this.height,
      this.shapeBorder = const CircleBorder()});

  @override
  Widget build(BuildContext context) => Shimmer.fromColors(
        baseColor: ThemeColors.thirdColor,
        highlightColor: ThemeColors.primaryThirdColor,
        period: const Duration(seconds: 2),
        child: Container(
          width: width,
          height: height,
          decoration: ShapeDecoration(
            color: ThemeColors.thirdColor,
            shape: shapeBorder,
          ),
        ),
      );
}
