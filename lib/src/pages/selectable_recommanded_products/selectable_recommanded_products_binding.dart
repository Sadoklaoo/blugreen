import 'package:bluegreen/src/pages/selectable_recommanded_products/selectable_recommanded_products_controller.dart';
import 'package:get/get.dart';

class SelectableRecommandedProductsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SelectableRecommandedProductsController>(
        () => SelectableRecommandedProductsController());
  }
}
