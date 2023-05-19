import 'package:bluegreen/src/pages/recommanded_products/recommanded_products_controller.dart';
import 'package:get/get.dart';

class RecommandedProductsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecommandedProductsController>(
        () => RecommandedProductsController());
  }
}
