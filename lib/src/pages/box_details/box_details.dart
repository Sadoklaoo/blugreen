import 'package:bluegreen/src/pages/box_details/box_details_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/box_list_item.dart';
import 'package:bluegreen/src/widgets/custom_widgets.dart';
import 'package:bluegreen/src/widgets/product_list_item.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class BoxDetailsScreen extends StatelessWidget {
  BoxDetailsScreen(
      {Key? key,
      // required this.product,
      this.allergiesSetted,
      this.thumbColor,
      this.id,
      this.isAvailable,
      this.isDiscounted,
      this.discountPerc})
      : super(key: key);
  final controller = Get.find<BoxDetailsController>();
  final int? id;
  final bool? allergiesSetted;
  final bool? isAvailable;
  final bool? isDiscounted;
  final int? discountPerc;
  final Color? thumbColor;
  // final Product product;

  @override
  Widget build(BuildContext context) {
    List<Widget> myTabViews = <Widget>[
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  "Formulé sans silicone, ce shampooing renforce et épaissit les cheveux fins et fragiles. Il agit directement sur la fibre capillaire en lui apportant plus de matière, la rendant ainsi plus volumineuse. Plus forts et plus résistants, les cheveux paraissent visiblement plus denses. "),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text("Efficacité prouvée :"),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("LES CHEVEUX SONT 3X PLUS FORTS"),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("LES CHEVEUX SONT 3X PLUS RESISTANTS"),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                    "L'association d'un cocktail d'huiles essentielles avec un actif offre une expérience aromatique et une efficacité renforcée :"),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                    "- 5 huiles essentielles : Romarin (originie Provence), Citron, Genèvrier, Ylang-Ylang et Cèdre : complexe naturel aux propriétés tonifiantes."),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                    "- Kératine végétale : protéine d'origine naturelle issue de plantes riches en acides aminés, elle aide à fortifier et à agmenter le volume de la fibre capillaire."),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text("Flacon en plastique 100% recyclé et recyclable."),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                    "Test instrumental effectué sur la routine Force & Volume (shampoing, après-shampoing et sérum cuir chevelu fortifiant) par rapport à des cheveux naturels non traités."),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  "Sur cheveux mouillés, massez délicatement le cuir chevelu en effectuant des gestes circulaires et pressions pour stimuler la micro-circulation."),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                    "Une noisette de produit suffit pour une mousse légère."),
              ),
              Text("Rincez soigneusement."),
            ],
          ),
        ),
      ),
    ];
    //  ScaffoldMessenger.of(context).showMaterialBanner(materialBanner);
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: buildDetailScreen(context, myTabViews))
      ],
    );
  }

  Widget buildDetailScreen(context, myTabViews) {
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
            buildBodySection(width, context, myTabViews)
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

  Widget buildBodySection(double width, context, myTabViews) {
    return Container(
      color: ThemeColors.whiteColor,
      width: width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Text(
              "The Loremos Heritages 1983",
              style: detailTitleTextStyle,
              textAlign: TextAlign.start,
              softWrap: true,
            ),
          ),

          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Text(
              "Formulé sans silicone, ce shampoing renforce et épaissit les cheveux fins et fragiles.",
              style: detailDescTextStyle,
              textAlign: TextAlign.justify,
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Prix",
                  style: priceTextStyle,
                ),
                buildPrice(),
              ],
            ),
          ),

          SizedBox(
            height: 20.h,
          ),
          //IndexedStack(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TabBar(
                    controller: controller.tabController,
                    isScrollable: true,
                    tabs: controller.myTabs),
              ],
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          buildTabBarView(context, myTabViews),

          SizedBox(
            height: 40.h,
          ),
          buildProducts(),
          SizedBox(
            height: 40.h,
          ),
          buildBoxes(),
          SizedBox(
            height: 200.h,
          ),
        ],
      ),
    );
  }

  buildBanner(Color color) {
    if (allergiesSetted!) {
      if (color != ThemeColors.pulseColor) {
        return Dismissible(
          key: UniqueKey(),
          child: Padding(
            padding: EdgeInsets.only(top: 10.0.h),
            child: ClipRRect(
              child: Container(
                  height: 80.h,
                  decoration: BoxDecoration(
                      color: color, borderRadius: BorderRadius.circular(10.r)),
                  margin: EdgeInsets.symmetric(horizontal: 30.w),
                  padding:
                      EdgeInsets.symmetric(horizontal: 25.w, vertical: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ce produit contient un ingrédient non-adapté à votre profile.',
                        style: redBannerTextStyle,
                      ),
                      Text(
                        'Voulez-vous en savoir plus ?',
                        style: redBannerSoftTextStyle,
                      ),
                    ],
                  )),
            ),
          ),
        );
      } else {
        return Container();
      }
    }
    return Container();
  }

  buildPrice() {
    if (!isDiscounted!) {
      return Center(
        child: Text(
          "91 DT",
          style: detailPriceTextStyle,
        ),
      );
    } else {
      return Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "97 DT",
              style: detailOldPriceTextStyle,
            ),
            SizedBox(
              width: 10.w,
            ),
            Text(
              "97 DT",
              style: discountedDetailPriceTextStyle,
            ),
          ],
        ),
      );
    }
  }

  Widget buildTabBarView(context, myTabViews) {
    return SizedBox(
      height: 300.h,
      child: TabBarView(
        controller: controller.tabController,
        children: myTabViews,
        physics: const NeverScrollableScrollPhysics(),
      ),
    );
  }

  Widget buildCategorieTab() {
    return Column(
      children: [
        buildProducts(),
        SizedBox(
          height: 45.h,
        ),
        buildBoxes(),
      ],
    );
  }

  Widget buildProducts() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "À l’intérieur",
                style: boxListTitleTextStyle,
              ),
              Text(
                "Tout voir »",
                style: callToActionTextStyle,
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ProductListItem(
                  isDiscounted: false,
                  discountPercentage: 20,
                  allergiesSetted: false,
                  title: "title",
                  price: 140,
                  isWhite: false,
                  thumbColor: ThemeColors.pulseColor,
                  ingredientsCounts: [10, 2, 3]),
              ProductListItem(
                  isDiscounted: true,
                  discountPercentage: 20,
                  allergiesSetted: true,
                  isWhite: false,
                  title: "Test",
                  price: 140,
                  thumbColor: ThemeColors.redColor,
                  ingredientsCounts: [10, 2, 3]),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildBoxes() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Box Similaires",
                style: titleTextStyle,
              ),
              Text(
                "Tout voir »",
                style: callToActionTextStyle,
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          buildBoxesCarousel()
        ],
      ),
    );
  }

  Widget buildBoxesCarousel() {
    const List<Widget> boxes = [
      BoxListItem(
        isDiscounted: true,
        discountPercentage: 20,
        title: "Ombre zest d`orange",
        isRecommandation: false,
        price: 250,
      ),
      BoxListItem(
        isDiscounted: false,
        discountPercentage: 20,
        title: "Ombre zest d`orange",
        isRecommandation: false,
        price: 250,
      ),
      BoxListItem(
        isDiscounted: true,
        discountPercentage: 50,
        title: "Ombre zest d`orange",
        isRecommandation: false,
        price: 250,
      ),
    ];

    return CarouselSlider(
      items: boxes,
      options: CarouselOptions(
        height: 170.h,
        aspectRatio: 16 / 9,
        viewportFraction: 1.05,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        autoPlayAnimationDuration: const Duration(milliseconds: 1000),
        autoPlayCurve: Curves.fastOutSlowIn,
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
