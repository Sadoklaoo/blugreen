import 'package:bluegreen_app/src/utils/app_design.dart';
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

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: myTabs.length, vsync: this);
    tabController.animateTo(0);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
