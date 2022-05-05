import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RootController extends GetxController {
  static RootController get to => Get.find();
  RxInt rootPageIndex = 0.obs;
  GlobalKey<NavigatorState> homeNavigatorKey = GlobalKey<NavigatorState>();
  GlobalKey<NavigatorState> cartNavigatorKey = GlobalKey<NavigatorState>();
  GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  GlobalKey<NavigatorState> notificationKey = GlobalKey<NavigatorState>();
  RxBool isDetailPageOpen = false.obs;
  RxBool viewAll = false.obs;
  RxString viewAllName = "Categorie 01".obs;
  RxInt detailPageOpen = 0.obs;

  


  void changeRootPageIndex(int index) {
    if (index != 0) {
      isDetailPageOpen = false.obs;
    } else {
      if (detailPageOpen.value > 0) {
        isDetailPageOpen = true.obs;
      } else {
        isDetailPageOpen = false.obs;
      }
    }
    rootPageIndex(index);
  }

  Future<bool> onWillPop() async {
    setDetailPage(false);
    return !await homeNavigatorKey.currentState!.maybePop();
  }

  void setDetailPage(bool ck) {
    if (ck) {
      detailPageOpen.value++;
      isDetailPageOpen(ck);
    } else {
      detailPageOpen.value--;
      if (detailPageOpen.value == 0) {
        isDetailPageOpen(ck);
      }
    }
  }

  void setViewPage(bool ck) {
    viewAll(ck);
  }

  void back() {
    onWillPop();
  }
}
