import 'package:flutter/material.dart';

// ignore: must_be_immutable
class LoadImage extends StatelessWidget {
  double width;
  double height;
  double padding;
  String imageUrl;
  double borderRadius;
  double imageBorderRadius;

  LoadImage(this.imageUrl, this.width, this.height, this.padding,
      this.borderRadius, this.imageBorderRadius,
      {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container();
    // return Container(
    //   width: width,
    //   height: height,
    //   decoration: BoxDecoration(
    //     color: Colors.grey[100],
    //     borderRadius: BorderRadius.circular(borderRadius),
    //   ),
    //   child: Center(
    //     child: CachedNetworkImage(
    //       imageUrl: imageUrl,
    //       //image builder
    //       imageBuilder: (context, imageProvider) => Container(
    //         width: width,
    //         height: height,
    //         decoration: BoxDecoration(
    //           borderRadius: BorderRadius.circular(imageBorderRadius),
    //           image: DecorationImage(image: imageProvider, fit: BoxFit.contain),
    //         ),
    //       ),
    //
    //       //placeholder
    //       placeholder: (context, url) => Shimmer.fromColors(
    //        // baseColor: Colors.grey[200],
    //         //highlightColor: Colors.grey[100],
    //         child: Container(
    //           width: width,
    //           height: height,
    //           decoration: BoxDecoration(
    //             color: Colors.white,
    //             borderRadius: BorderRadius.circular(borderRadius),
    //           ),
    //         ),
    //       ),
    //       //errorWidget
    //       errorWidget: (context, url, error) => Shimmer.fromColors(
    //         baseColor: Colors.grey[200],
    //         highlightColor: Colors.grey[100],
    //         child: Container(
    //           width: width,
    //           height: height,
    //           decoration: BoxDecoration(
    //             color: Colors.white,
    //             borderRadius: BorderRadius.circular(borderRadius),
    //           ),
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }
}
