import 'package:bluegreen/src/widgets/recommanded_product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectableRecommandedProductsController extends GetxController
    with GetSingleTickerProviderStateMixin {
  RxInt selectedIndex = (-1).obs;
  RxBool selected = false.obs;
  late ScrollController scrollController;
  RxList prods = const [
    RecommandedProductListItem(
      isDiscounted: true,
      clickEnabled: false,
      discountPercentage: 10,
      title: "Ombre zest d’orange",
      price: 250,
      ingredients: [2, 3, 4],
    ),
    RecommandedProductListItem(
      isDiscounted: true,
      clickEnabled: false,
      discountPercentage: 10,
      title: "Ombre zest d’orange",
      price: 250,
      ingredients: [2, 3, 4],
    ),
    RecommandedProductListItem(
      isDiscounted: true,
      clickEnabled: false,
      discountPercentage: 10,
      title: "Ombre zest d’orange",
      price: 250,
      ingredients: [2, 3, 4],
    ),
    RecommandedProductListItem(
      isDiscounted: true,
      clickEnabled: false,
      discountPercentage: 10,
      title: "Ombre zest d’orange",
      price: 250,
      ingredients: [2, 3, 4],
    ),
  ].obs;
  @override
  void onInit() {
    super.onInit();

    scrollController = ScrollController();
  }

  scroll(position) {
    scrollController.animateTo(position,
        duration: const Duration(milliseconds: 500), curve: Curves.ease);
  }
}
