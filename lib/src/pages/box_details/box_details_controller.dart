import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_design.dart';

class BoxDetailsController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final List<Tab> myTabs = <Tab>[
    Tab(child: Text('Description', style: homeTabTextStyle)),
    Tab(child: Text('Effets', style: homeTabTextStyle)),
  ];
  late Widget products;
  late bool isProductsLoading;
  late RxBool isMarquesLoading = false.obs;
  late bool isBoxesLoading;
  late List<Widget> myTabViews;
  late TabController tabController;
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


