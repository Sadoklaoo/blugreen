import 'package:bluegreen_app/src/pages/root/fragments/home_fragment/home_fragment.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/marque_list_item.dart';
import 'package:bluegreen_app/src/widgets/product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../services/CategoryService.dart';
import '../../../../services/ProductService.dart';

class HomeFragmentController extends GetxController
    with GetSingleTickerProviderStateMixin {
  CategoryService categoryService = CategoryService();
  ProductService productService = ProductService();
  late List<Tab> categoriesTabs = [];
  late List<Widget> categoriesTabView = [];
  late Widget products;
  late bool isProductsLoading;
  late RxBool isMarquesLoading = false.obs;
  late RxBool isCategoryLoading = true.obs;
  late bool isBoxesLoading;
  late List<Widget> myTabViews;
  late TabController tabController;

  buildCategoriesTabs() async {
    /*CategoryDto categoryDto = await categoryService.getAllCategories();
    if (categoryDto.categories.isNotEmpty) {
      categoryDto.categories.forEach((element) {
        categoriesTabs.add(Tab(
            child: Text(element.description.title, style: homeTabTextStyle)));
        categoriesTabView.add(const HomeFragement().buildCategorieTabView());
      });
      tabController = TabController(length: categoriesTabs.length, vsync: this);
    }*/
    categoriesTabs = myTabs;
    categoriesTabView = myTabViewss;
    tabController = TabController(length: categoriesTabs.length, vsync: this);
    isCategoryLoading.value = false;
  }

  final List<Tab> myTabs = <Tab>[
    Tab(child: Text('Soins Corps', style: homeTabTextStyle)),
    Tab(child: Text('Soins Cheveux', style: homeTabTextStyle)),
    Tab(child: Text('Soins Visage', style: homeTabTextStyle)),
  ];
  final List<Widget> myTabViewss = [
    const HomeFragement().buildCategorieTabView(),
    const HomeFragement().buildCategorieTabView(),
    const HomeFragement().buildCategorieTabView()
  ];

    List<Widget> prods = const [
    ProductListItem(
        isDiscounted: false,
        discountPercentage: 20,
        allergiesSetted: false,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        isWhite: false,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
        isDiscounted: true,
        discountPercentage: 20,
        allergiesSetted: true,
        isWhite: false,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.redColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
      isWhite: false,
        isDiscounted: false,
        discountPercentage: 20,
        allergiesSetted: true,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2]),
    ProductListItem(
      isWhite: false,
        isDiscounted: true,
        discountPercentage: 20,
        allergiesSetted: false,
        title: "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
        price: 43,
        thumbColor: ThemeColors.pulseColor,
        ingredientsCounts: [16, 8, 2])
  ];
  static const List<Widget> marques = [
    MarqueListItem(
      title: "Tanzanar Coffret",
      productCount: 39,
    ),
    MarqueListItem(
      title: "Patek Matek",
      productCount: 43,
    ),
    MarqueListItem(
      title: "Uniquement",
      productCount: 68,
    ),
    MarqueListItem(
      title: "Uniquement",
      productCount: 68,
    ),
    MarqueListItem(
      title: "Uniquement",
      productCount: 68,
    ),
    MarqueListItem(
      title: "Uniquement",
      productCount: 68,
    ),
    MarqueListItem(
      title: "Uniquement",
      productCount: 68,
    ),
  ];

  @override
  void onInit() async {
    super.onInit();
    isProductsLoading = true;
    isBoxesLoading = true;
    isMarquesLoading = false.obs;
    await buildCategoriesTabs();
    productService.getAllProducts();
    tabController.animateTo(0);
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
