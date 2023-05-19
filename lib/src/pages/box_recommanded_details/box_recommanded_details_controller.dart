import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BoxRecommandedDetailsController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late Widget products;
  late bool isProductsLoading;
  late RxBool isMarquesLoading = false.obs;
  late bool isBoxesLoading;
  late bool modifEnabled = false;
  late List<Widget> myTabViews;
  late TabController tabController;

  List<Widget> prods = const [
    ProductListItem(
        isDiscounted: false,
        isWhite: false,
        discountPercentage: 20,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
        isDiscounted: false,
        isWhite: false,
        discountPercentage: 20,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
        isDiscounted: false,
        isWhite: false,
        discountPercentage: 20,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
        isDiscounted: false,
        isWhite: false,
        discountPercentage: 20,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
  ];

  @override
  void onInit() {
    super.onInit();
    isProductsLoading = true;
    isBoxesLoading = true;
    isMarquesLoading = false.obs;
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future loadData() async {
    isMarquesLoading = true.obs;
    await Future.delayed(const Duration(seconds: 2));
    isMarquesLoading = false.obs;
    update();
  }
}
