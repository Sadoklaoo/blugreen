import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DiagnosisResultController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final List<Tab> myTabs = <Tab>[
    const Tab(text: 'Visage'),
    const Tab(
      text: 'Corps',
    ),
    const Tab(
      text: 'Cheveux',
    ),
  ];
  late TabController tabController;
  late ScrollController scrollController;
  List<Widget> prods = const [
    ProductListItem(
        isDiscounted: false,
        isWhite: true,
        discountPercentage: 20,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
        isDiscounted: true,
        discountPercentage: 20,
        isWhite: true,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
        isDiscounted: true,
        discountPercentage: 20,
        isWhite: true,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
        isDiscounted: true,
        discountPercentage: 20,
        isWhite: true,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
  ];
  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: myTabs.length, vsync: this);
    scrollController = ScrollController();
    tabController.animateTo(0);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  scroll(position) {
    scrollController.animateTo(position,
        duration: const Duration(milliseconds: 500), curve: Curves.ease);
  }
}
