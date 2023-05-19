import 'package:bluegreen/src/pages/box_recommanded_details/box_recommanded_details_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/custom_app_bar.dart';
import 'package:bluegreen/src/widgets/custom_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class BoxRecommandedDetailsScreen extends StatelessWidget {
  BoxRecommandedDetailsScreen(
      {Key? key,
      // required this.product,
      this.allergiesSetted,
      this.thumbColor,
      this.id,
      this.isAvailable,
      this.isDiscounted,
      this.discountPerc})
      : super(key: key);
  final controller = Get.find<BoxRecommandedDetailsController>();
  final int? id;
  final bool? allergiesSetted;
  final bool? isAvailable;
  final bool? isDiscounted;
  final int? discountPerc;
  final Color? thumbColor;
  // final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(
              title: "Détails BOX".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              leadingPressed: () {
                Get.back();
              },
              trailingIcon: '',
              trailingPressed: () {},
              buildAccount: false,
              isPinned: true),
          SliverToBoxAdapter(child: buildDetailScreen(context))
        ],
      ),
    );
  }

  Widget buildDetailScreen(context) {
    double width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width,
        color: ThemeColors.imageGreyColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildImageSection(),
            buildActionButton(context),
            buildBodySection(width, context)
          ],
        ),
      ),
    );
  }

  Widget buildImageSection() {
    return SizedBox(
      height: 294.h,
      child: Stack(
        children: [
          Center(
            // child: SvgPicture.asset("assets/icons/detail_image_icon.svg"),
            child: Image.asset("assets/images/mousse.jpg"),
          ),
        ],
      ),
    );
  }

  Widget buildActionButton(context) {
    var buttonHeight = 32.0.h;

    // Product available but not discounted
    if (!isDiscounted! && isAvailable!) {
      return Stack(
        children: [
          // Use same background color like the second container
          Container(
            height: buttonHeight,
            decoration: const BoxDecoration(
              color: ThemeColors.whiteColor,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
          ),
          // Translate the button
          Transform.translate(
            offset: Offset(0.0, -buttonHeight / 2.0),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) =>
                        _buildPopupDialog(context),
                  );
                },
                child: Container(
                  height: buttonHeight,
                  decoration: const BoxDecoration(
                      color: ThemeColors.primaryColor,
                      borderRadius:
                          BorderRadius.only(bottomRight: Radius.circular(8.0))),
                  padding: EdgeInsets.fromLTRB(10.0.w, 3.0.h, 10.0.w, 3.0.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        "assets/icons/shopping_bag.svg",
                        color: ThemeColors.whiteColor,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Text(
                          'Add to Cart',
                          style: actionButtonTitleTextStyleWhite,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }
    // Product available and discounted
    else if (isDiscounted! && isAvailable!) {
      return Stack(
        children: [
          // Use same background color like the second container
          Container(
            height: buttonHeight,
            decoration: const BoxDecoration(
              color: ThemeColors.whiteColor,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
          ),
          // Translate the button
          Transform.translate(
            offset: Offset(0.0, -buttonHeight / 2.0),
            child: Center(
              child: GestureDetector(
                onTap: (() {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) =>
                        _buildPopupDialog(context),
                  );
                }),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: buttonHeight,
                      decoration: const BoxDecoration(
                        color: ThemeColors.primaryColor,
                      ),
                      padding:
                          EdgeInsets.fromLTRB(10.0.w, 3.0.h, 10.0.w, 3.0.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            "assets/icons/shopping_bag.svg",
                            color: ThemeColors.whiteColor,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Text(
                              'Add to Cart',
                              style: actionButtonTitleTextStyleWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: buttonHeight,
                      decoration: const BoxDecoration(
                          color: ThemeColors.remiseColor,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8.0))),
                      padding: EdgeInsets.fromLTRB(5.0.w, 3.0.h, 5.0.w, 3.0.h),
                      child: Center(
                        child: Text(
                          '-30%',
                          style: actionButtonDiscountTitleTextStyle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }
    // Product not available
    else if (!isAvailable!) {
      return Stack(
        children: [
          // Use same background color like the second container
          Container(
            height: buttonHeight,
            decoration: const BoxDecoration(
              color: ThemeColors.whiteColor,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
          ),
          // Translate the button
          Transform.translate(
            offset: Offset(0.0, -buttonHeight / 2.0),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  /* do stuff */
                },
                child: Container(
                  height: buttonHeight,
                  decoration: const BoxDecoration(
                    color: ThemeColors.unavailableColor,
                    borderRadius:
                        BorderRadius.only(bottomRight: Radius.circular(8)),
                  ),
                  padding: EdgeInsets.fromLTRB(10.0.w, 3.0.h, 10.0.w, 3.0.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        "assets/icons/shopping_bag.svg",
                        color: ThemeColors.whiteColor,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Text(
                          'Produit non disponible',
                          style: actionButtonTitleUnavailableTextStyle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    } else {
      return Container();
    }
  }

  Widget buildBodySection(double width, context) {
    return Container(
      color: ThemeColors.whiteColor,
      width: width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 20.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("À l’intérieur de la boxe", style: boxListTitleTextStyle),
            ],
          ),
          SizedBox(
            height: 20.h,
          ),
          buildProducts(context),
          SizedBox(
            height: 40.h,
          ),
        ],
      ),
    );
  }

  Widget buildProducts(context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10.w),
            child: buildProductsCarousel(context),
          )
        ],
      ),
    );
  }

  addActionButtonToProducts(List<Widget> list) {
    List<Widget> productswithAction = [];
    for (var element in list) {
      productswithAction.add(Column(
        children: [
          element,
          if (controller.modifEnabled)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: ElevatedButton(
                child: Text('Changer produit', style: viewProductWhite),
                style: ElevatedButton.styleFrom(
                    backgroundColor: ThemeColors.primaryColor,
                    //backgroundColor: Colors.white,
                    side:
                        BorderSide(color: ThemeColors.primaryColor, width: 1.w),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5.r)))),
                onPressed: () {
                  // ignore: avoid_print
                  print('Pressed');
                },
              ),
            )
          else
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: OutlinedButton(
                child: Text('Changer produit', style: viewProductGrey),
                style: OutlinedButton.styleFrom(
                    foregroundColor: ThemeColors.outlineborderGreyColor,
                    backgroundColor: Colors.white,
                    side: BorderSide(
                        color: ThemeColors.outlineborderGreyColor, width: 1.w),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5.r)))),
                onPressed: () {
                  Get.toNamed("/selectable_recommanded_products");
                },
              ),
            )
        ],
      ));
    }
    return productswithAction;
  }

  Widget buildProductsCarousel(context) {
    return CarouselSlider(
      items: addActionButtonToProducts(controller.prods),
      options: CarouselOptions(
        height: MediaQuery.of(context).size.height * 1.2 / 3,
        //aspectRatio: 16 / 9,
        viewportFraction: 0.52,
        initialPage: 0,
        enableInfiniteScroll: false,
        enlargeCenterPage: false,
        scrollDirection: Axis.horizontal,
      ),
    );
  }

  openBottomSheet(String name) {
    Get.bottomSheet(Container(
        decoration: BoxDecoration(
            color: ThemeColors.whiteColor,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r))),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
          child: Wrap(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text('Nom de l\'ingrédient :'),
                  Text(name),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text('Appellation INCI : '),
                  Text(name.toUpperCase()),
                ],
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text('Fonction : '),
                  Text("Antioxydant"),
                ],
              ),
              /* Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
                  Text('Évidence scientifique : '),
                  Text(
                      "Journal of Cosmetic Dermatology, Volume 11 (4) – Dec 1, 2012, Stabilité, pénétration transdermique et effets cutanés de l’acide ascorbique et de ses dérivés https://doi.org/10.1111/jocd.12006"),
                ],
              ),*/
            ],
          ),
        )));
  }

  openFidelitySheet() {
    Get.bottomSheet(CustomWidget().buildFidelityBottomSheet(500, 50, 75, 200),
        isScrollControlled: true);
  }

  Widget _buildPopupDialog(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Dialog(
        elevation: 0.0,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0.r))),
        insetPadding: EdgeInsets.symmetric(horizontal: 25.w),
        backgroundColor: ThemeColors.primaryColor,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 10.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [buildHeader(context), buildActions(context)],
                )),
          ],
        ),
      ),
    );
  }

  buildHeader(context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.0.h),
      child: Stack(
        children: [
          Center(
              child: Text(
            'Est-ce un cadeau ?',
            style: TextStyle(
              color: ThemeColors.whiteColor,
              fontWeight: FontWeight.w700,
              fontFamily: 'Source Serif Pro',
              fontSize: 14.sp,
            ),
          )),
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset(
                "assets/icons/close_icon.svg",
                color: ThemeColors.whiteColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  buildActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        OutlinedButton(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width / 10),
            child: Text('Non', style: giftAction),
          ),
          style: OutlinedButton.styleFrom(
              foregroundColor: ThemeColors.whiteColor,
              backgroundColor: ThemeColors.primaryColor,
              side: BorderSide(color: ThemeColors.whiteColor, width: 1.w),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(6.r)))),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        OutlinedButton(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width / 10),
            child: Text('Oui', style: giftAction),
          ),
          style: OutlinedButton.styleFrom(
              foregroundColor: ThemeColors.whiteColor,
              backgroundColor: ThemeColors.primaryColor,
              side: BorderSide(color: ThemeColors.whiteColor, width: 1.w),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(6.r)))),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
