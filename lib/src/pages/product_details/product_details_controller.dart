import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_design.dart';

class ProductDetailsController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final List<Tab> myTabs = <Tab>[
    Tab(child: Text('Description', style: homeTabTextStyle)),
    Tab(child: Text('Utilisation', style: homeTabTextStyle)),
    Tab(child: Text('Composition', style: homeTabTextStyle)),
    Tab(child: Text('Effets', style: homeTabTextStyle)),
    Tab(child: Text('Ingredients', style: homeTabTextStyle)),
  ];
  late Widget products;
  late bool isProductsLoading;
  late RxBool isMarquesLoading = false.obs;
  late bool isBoxesLoading;
  late List<Widget> myTabViews;
  late TabController tabController;
  static final List ingr = [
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
  void onInit() {
    super.onInit();
    isProductsLoading = true;
    isBoxesLoading = true;
    isMarquesLoading = false.obs;

    tabController = TabController(length: myTabs.length, vsync: this);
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

class Ingredient {
  String name;
  int rank;
  Ingredient(this.name, this.rank);

  @override
  String toString() {
    return "{$name, $rank}";
  }
}
