import 'package:bluegreen_app/src/pages/product_details/product_details_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/box_list_item.dart';
import 'package:bluegreen_app/src/widgets/custom_widgets.dart';
import 'package:bluegreen_app/src/widgets/product_list_item.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ProductDetailsScreen extends StatelessWidget {
  ProductDetailsScreen(
      {Key? key,
      // required this.product,
      this.allergiesSetted,
      this.thumbColor,
      this.id,
      this.isAvailable,
      this.isDiscounted,
      this.discountPerc})
      : super(key: key);
  final controller = Get.find<ProductDetailsController>();
  final int? id;
  final bool? allergiesSetted;
  final bool? isAvailable;
  final bool? isDiscounted;
  final int? discountPerc;
  final Color? thumbColor;
  // final Product product;
  final List ingr = [
    Ingredient("Aqua/Water", 0),
    Ingredient("Ascorbyl Palmitate", 0),
    Ingredient("Cananga Odorata Flower Oil", 0),
    Ingredient("Citric Acid", 0),
    Ingredient("Coco-Betaine", 0),
    Ingredient("Coco-Glucoside", 0),
    Ingredient("Glyceryl Oleate", 0),
    Ingredient("Hydrogenated Vegetable Glycerides Citrate", 0),
    Ingredient("Hydrolyzed Vegetable Protein", 0),
    Ingredient("Juniperus Communis Fruit Oil", 0),
    Ingredient("Juniperus Virginiana Oil", 0),
    Ingredient("Lecithin", 0),
    Ingredient("Rosmarinus Officinalis (Rosemary) Leaf Oil", 0),
    Ingredient("Sodium Acetate", 0),
    Ingredient("Sodium Chloride", 0),
    Ingredient("Tocopherol", 0),
    Ingredient("Citronellol", 1),
    Ingredient("Citrus Limon (Lemon) Peel Oil", 1),
    Ingredient("Isopropyl Alcohol", 1),
    Ingredient("Limonene", 1),
    Ingredient("Linalool", 1),
    Ingredient("Parfum/Fragrance", 1),
    Ingredient("Sodium Benzoate", 1),
    Ingredient("Polyquaternium-10", 2),
    Ingredient("Sodium Laureth Sulfate", 2),
  ];

  @override
  Widget build(BuildContext context) {
    List<Widget> myTabViews = <Widget>[
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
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
      ListView.builder(
        shrinkWrap: true,
        itemCount: ProductDetailsController.ingr.length,
        itemBuilder: (BuildContext context, int index) {
          //var
          var item = ProductDetailsController.ingr[index];
          //print(item.name);
          Color col;
          switch (item.rank) {
            case 0:
              col = ThemeColors.greenIngrColor;
              break;
            case 1:
              col = ThemeColors.yellowIngrColor;
              break;
            case 2:
              col = ThemeColors.redIngrColor;
              break;
            default:
              col = ThemeColors.greenIngrColor;
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
            child: GestureDetector(
              onTap: () {
                openBottomSheet(item.name);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: col,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    item.name,
                    style: switchAccountTitleTextStyle,
                  ),
                ),
              ),
            ),
          );
        },
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Fortifiant"),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text("Revitalisant"),
              ),
              Text("Confère volume et brillance"),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text("Tonifiant"),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                  "AQUA/WATER - SODIUM LAURETH SULFATE - COCO-GLUCOSIDE - COCO-BETAINE - ROSMARINUS OFFICINALIS (ROSEMARY) LEAF OIL - CITRUS LIMON (LEMON) PEEL OIL - JUNIPERUS COMMUNIS FRUIT OIL - CANANGA ODORATA FLOWER OIL - JUNIPERUS VIRGINIANA OIL - HYDROLYZED VEGETABLE PROTEIN - HYDROGENATED VEGETABLE GLYCERIDES CITRATE - SODIUM CHLORIDE - CITRIC ACID - GLYCERYL OLEATE - POLYQUATERNIUM-10 - SODIUM ACETATE - ISOPROPYL ALCOHOL - TOCOPHEROL - LECITHIN - ASCORBYL PALMITATE - SODIUM BENZOATE - PARFUM/FRAGRANCE - LIMONENE - LINALOOL – CITRONELLO"),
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
            buildActionButton(),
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
          buildAllergyTolerence(),
          buildBanner(thumbColor!)
        ],
      ),
    );
  }

  Widget buildActionButton() {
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
                onTap: openFidelitySheet,
                child: Container(
                  height: buttonHeight,
                  decoration: const BoxDecoration(
                      color: ThemeColors.primaryAccentColor,
                      borderRadius:
                          BorderRadius.only(bottomRight: Radius.circular(8.0))),
                  padding: EdgeInsets.fromLTRB(10.0.w, 3.0.h, 10.0.w, 3.0.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset("assets/icons/shopping_bag.svg"),
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Text(
                          'Add to Cart',
                          style: actionButtonTitleTextStyle,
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
                onTap: openFidelitySheet,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: buttonHeight,
                      decoration: const BoxDecoration(
                        color: ThemeColors.primaryAccentColor,
                      ),
                      padding:
                          EdgeInsets.fromLTRB(10.0.w, 3.0.h, 10.0.w, 3.0.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset("assets/icons/shopping_bag.svg"),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Text(
                              'Add to Cart',
                              style: actionButtonTitleTextStyle,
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
              "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
              style: detailTitleTextStyle,
              textAlign: TextAlign.start,
              softWrap: true,
            ),
          ),
          SizedBox(
            height: 6.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildIngredientsCount(),
                Text(
                  '200 ml',
                  style: detailQuantityTextStyle,
                ),
              ],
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
          TabBar(
              controller: controller.tabController,
              isScrollable: true,
              tabs: controller.myTabs),
          SizedBox(
            height: 20.h,
          ),
          buildTabBarView(context, myTabViews),
          SizedBox(
            height: 40.h,
          ),
          buildIngredientPhare(),
          SizedBox(
            height: 40.h,
          ),
          buildProducts(),
          SizedBox(
            height: 200.h,
          ),
        ],
      ),
    );
  }

  buildIngredientsCount() {
    int greenCount = 16;
    int yellowCount = 7;
    int redCount = 2;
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
      ],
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

  buildAllergyTolerence() {
    return allergiesSetted!
        ? Positioned(
            right: 30.w,
            bottom: 30.h,
            child: Container(
              width: 30.w,
              height: 30.h,
              decoration:
                  BoxDecoration(color: thumbColor!, shape: BoxShape.circle),
              child: SvgPicture.asset(
                "assets/icons/flame.svg",
                fit: BoxFit.scaleDown,
              ),
            ),
          )
        : Container();
  }

  buildIngredientPhare() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.0.w),
      child: Stack(
        // ignore: deprecated_member_use
        overflow: Overflow.visible,
        children: [
          Container(
            decoration: BoxDecoration(
                color: ThemeColors.primaryThirdColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    // spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(4, 4), // changes position of shadow
                  ),
                ],
                borderRadius: BorderRadius.circular(12.r)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ingredient Phare',
                    style: ingredientPhareTitleTs,
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  Text(
                    'consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
                    style: ingredientPhareDescriptionTs,
                  )
                ],
              ),
            ),
          ),
          Positioned(
              right: 15.w,
              top: -20.h,
              child: Container(
                decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    // spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(4, 4), // changes position of shadow
                  ),
                ]),
                child: CircleAvatar(
                  radius: 27.r,
                  backgroundColor: thumbColor == ThemeColors.pulseColor
                      ? ThemeColors.primaryColor
                      : thumbColor,
                  child: SvgPicture.asset("assets/icons/trophy.svg"),
                ),
              )),
        ],
      ),
    );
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

  buildIndexedStackWithRow() {
    return Column(
      children: [Row()],
    );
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
                "Produits Similaires",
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              ProductListItem(
                  isDiscounted: false,
                  discountPercentage: 20,
                  allergiesSetted: false,
                  title: "title",
                  price: 140,
                  thumbColor: ThemeColors.pulseColor,
                  ingredientsCounts: [10, 2, 3]),
              ProductListItem(
                  isDiscounted: true,
                  discountPercentage: 20,
                  allergiesSetted: true,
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
                "Les Boxes",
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
          price: 250,
          ingredientsCounts: [3, 1, 2]),
      BoxListItem(
          isDiscounted: false,
          discountPercentage: 20,
          title: "Ombre zest d`orange",
          price: 250,
          ingredientsCounts: [3, 1, 2]),
      BoxListItem(
          isDiscounted: true,
          discountPercentage: 50,
          title: "Ombre zest d`orange",
          price: 250,
          ingredientsCounts: [3, 1, 2]),
    ];

    return CarouselSlider(
      items: boxes,
      options: CarouselOptions(
        height: 170.h,
        aspectRatio: 16 / 9,
        viewportFraction: 1,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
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
}
