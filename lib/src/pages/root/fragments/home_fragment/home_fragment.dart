// ignore_for_file: avoid_print

import 'package:bluegreen_app/src/pages/root/fragments/home_fragment/home_fragment_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/box_list_item.dart';
import 'package:bluegreen_app/src/widgets/marque_list_item.dart';

class HomeFragement extends GetView<HomeFragmentController> {
  const HomeFragement({Key? key}) : super(key: key);

  Widget buildCategorieTabView() {
    return Column(
      // mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        buildProducts(),
        Container(
          child: buildBoxes(),
        ),
        SizedBox(
          height: 30.h,
        ),
        Container(
          child: buildMarques(),
        ),
        SizedBox(
          height: 40.5.h,
        ),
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
                "Produits",
                style: titleTextStyle,
              ),
              Text(
                "Tout voir »",
                style: callToActionTextStyle,
              ),
            ],
          ),
          GridView.builder(
              //padding: EdgeInsets.all(0),
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              physics: const ScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  childAspectRatio: 2 / 3,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5),
              itemCount: 4,
              itemBuilder: (BuildContext ctx, index) {
                return controller.prods[index];
                // return ProductListItem(
                //     isDiscounted: true,
                //     discountPercentage: 10,
                //     allergiesSetted: false,
                //     title: "title $index",
                //     price: index.toDouble(),
                //     ingredientsCounts: const [1, 2, 3],
                //     thumbColor: ThemeColors.blackColor);
              })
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

  Widget buildMarques() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Par Marques",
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
          buildMarqueCarousel()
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

  Widget buildMarqueCarousel() {
    return SizedBox(
      height: 130.h,
      child: Row(
        children: [
          Obx(() => Expanded(
                child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.isMarquesLoading.value
                        ? 5
                        : HomeFragmentController.marques.length,
                    itemBuilder: (BuildContext context, int index) {
                      return controller.isMarquesLoading.value
                          ? const MarqueListItem(title: "", productCount: 0)
                              .buildShimmer()
                          : HomeFragmentController.marques[index];
                    }),
              ))
        ],
      ),
    );
  }

  Widget buildTabBarView(context, myTabViews) {
    return SizedBox(
      height: 1150.h,
      child: TabBarView(
        controller: controller.tabController,
        children: myTabViews,
        physics: const NeverScrollableScrollPhysics(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isCategoryLoading.isFalse) {
        return buildHomeScreen(context, controller.categoriesTabView);
      } else {
        return buildHomeScreen(context, controller.categoriesTabView);
        // return const Center(child: CircularProgressIndicator());
      }
    });
  }

  Widget buildHomeScreen(context, myTabViews) {
    double width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width,
        color: ThemeColors.primaryColor,
        child: Container(
          decoration: const BoxDecoration(
              color: ThemeColors.whiteColor,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              boxShadow: [
                BoxShadow(
                    color: ThemeColors.blackColor,
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 5))
              ]),
          width: width,
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              buildSearchBar(),
              SizedBox(
                height: 10.h,
              ),
              TabBar(
                  controller: controller.tabController,
                  onTap: (value) {
                    print(value);
                  },
                  isScrollable: true,
                  tabs: controller.categoriesTabs),
              SizedBox(
                height: 33.5.h,
              ),
              buildTabBarView(context, myTabViews),
              SizedBox(
                height: 100.5.h,
              ),
            ],
          ),
        ),
      ),
    );
  }

  buildSearchBar() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(
                  width: 1.0, color: ThemeColors.searchborderGreyColor),
              borderRadius: BorderRadius.circular(10.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(children: [
              Expanded(
                child: TextField(
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Recherchez un produit',
                        hintStyle: editTextHint)),
              ),
              GestureDetector(
                onTap: (() => Get.toNamed("/filtre")),
                child: SvgPicture.asset(
                  "assets/icons/filter_icon.svg",
                  color: ThemeColors.bottomInactiveColor,
                ),
              ),
            ]),
          ),
        ));
  }
}
