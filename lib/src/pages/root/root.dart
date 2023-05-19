import 'package:bluegreen/src/pages/drawer/drawer.dart';
import 'package:bluegreen/src/pages/notification/notification.dart';
import 'package:bluegreen/src/pages/root/fragments/cart_fragment/cart_fragment.dart';
import 'package:bluegreen/src/pages/root/fragments/cart_fragment/cart_fragment_controller.dart';
import 'package:bluegreen/src/pages/root/fragments/home_fragment/home_fragment.dart';
import 'package:bluegreen/src/pages/root/fragments/home_fragment/home_fragment_controller.dart';
import 'package:bluegreen/src/pages/root/explore/explore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../utils/app_theme_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/fab_bottom_app_bar.dart';
import '../product_details/product_details_controller.dart';
import 'root_controller.dart';

class Root extends GetView<RootController> {
  Root({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> drawer = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        key: drawer,
        drawerEnableOpenDragGesture: false,
        extendBody: true,
        drawer: const DrawerScreen(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: SvgPicture.asset("assets/icons/butterfly_icon.svg"),
          elevation: 2.0,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: Obx(
          () => CustomScrollView(
            slivers: [
              // Dynamic app bar
              buildAppBar(
                  controller.isDetailPageOpen.value,
                  controller.viewAll.value,
                  controller.viewAllName.value,
                  controller.rootPageIndex.value,
                  context,
                  // ignore: invalid_use_of_protected_member
                  controller.openedPages.value),
              SliverToBoxAdapter(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: IndexedStack(
                    index: controller.rootPageIndex.value,
                    children: [
                      Navigator(
                        key: controller.homeNavigatorKey,
                        onGenerateRoute: (routeSettings) {
                          return MaterialPageRoute(
                            builder: (context) {
                              Get.lazyPut(() => HomeFragmentController());
                              Get.lazyPut(() => ProductDetailsController());
                              return const HomeFragement();
                            },
                          );
                        },
                      ),
                      Navigator(
                        key: controller.navigatorKey,
                        onGenerateRoute: (routeSettings) {
                          return MaterialPageRoute(
                            builder: (context) => const Explore(),
                          );
                        },
                      ),
                      Navigator(
                        key: controller.notificationKey,
                        onGenerateRoute: (routeSettings) {
                          return MaterialPageRoute(
                            builder: (context) => const NotificationScreen(),
                          );
                        },
                      ),
                      Navigator(
                        key: controller.cartNavigatorKey,
                        onGenerateRoute: (routeSettings) {
                          return MaterialPageRoute(
                            builder: (context) {
                              Get.lazyPut(() => CartFragmentController());
                              //Get.lazyPut(() => ProductDetailsController());
                              return const CartFragement();
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: FABBottomAppBar(
          color: ThemeColors.bottomInactiveColor,
          selectedColor: ThemeColors.primaryColor,
          notchedShape: const CircularNotchedRectangle(),
          onTabSelected: controller.changeRootPageIndex,
          items: [
            FABBottomAppBarItem(iconData: "assets/icons/home.svg"),
            FABBottomAppBarItem(iconData: "assets/icons/gift.svg"),
            FABBottomAppBarItem(iconData: "assets/icons/bell_ring_icon.svg"),
            FABBottomAppBarItem(
                iconData: "assets/icons/shopping_bag_icon.svg", count: 9),
          ],
          backgroundColor: ThemeColors.primaryThirdColor,
        ),
      ),
      onWillPop: controller.onWillPop,
    );
  }

  openDrawer() {
    drawer.currentState!.openDrawer();
  }

  Widget buildAppBar(bool isDetailOpen, bool viewAll, String categorieName,
      int index, BuildContext context, List pageName) {
    if (isDetailOpen) {
      return CustomAppBar(
        title: "DéTAILS ".toUpperCase() + pageName.last.toUpperCase(),
        appBarColor: Colors.transparent,
        textColor: ThemeColors.detailProdColor,
        leadingIcon: 'assets/icons/long_arrow_left.svg',
        leadingPressed: () {
          controller.back();
        },
        trailingIcon: 'assets/icons/save_icon.svg',
        trailingPressed: () {},
        buildAccount: false,
        isPinned: true,
      );
    } else if (viewAll) {
      return CustomAppBar(
        title: categorieName.toUpperCase(),
        appBarColor: Colors.transparent,
        textColor: ThemeColors.detailProdColor,
        leadingIcon: 'assets/icons/long_arrow_left.svg',
        leadingPressed: () {
          controller.back();
        },
        trailingIcon: '',
        trailingPressed: () {},
        buildAccount: true,
        isPinned: true,
      );
    } else {
      switch (index) {
        case 0:
          return CustomAppBar(
            title: "BONJOUR ! BLUEGREENER’S",
            appBarColor: ThemeColors.primaryColor,
            textColor: ThemeColors.whiteColor,
            leadingIcon: 'assets/icons/menu_icon.svg',
            leadingPressed: () {
              openDrawer();
            },
            trailingIcon: '',
            trailingPressed: () {},
            buildAccount: true,
            isPinned: true,
          );
        case 1:
          return CustomAppBar(
            title: "Explore".toUpperCase(),
            appBarColor: ThemeColors.primaryColor,
            textColor: ThemeColors.whiteColor,
            leadingIcon: 'assets/icons/menu_icon.svg',
            leadingPressed: () {
              openDrawer();
            },
            trailingIcon: '',
            trailingPressed: () {},
            buildAccount: false,
            isPinned: true,
          );
        case 2:
          return CustomAppBar(
            title: "Notifications".toUpperCase(),
            appBarColor: ThemeColors.primaryColor,
            textColor: ThemeColors.whiteColor,
            leadingIcon: 'assets/icons/menu_icon.svg',
            leadingPressed: () {
              openDrawer();
            },
            trailingIcon: '',
            trailingPressed: () {},
            buildAccount: false,
            isPinned: true,
          );
      }
      return SliverToBoxAdapter(
        child: Container(),
      );
    }
  }
}
