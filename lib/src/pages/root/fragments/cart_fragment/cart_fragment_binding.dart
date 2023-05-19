import 'package:bluegreen/src/pages/root/fragments/cart_fragment/cart_fragment_controller.dart';
import 'package:get/get.dart';

class CartFragmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(CartFragmentController());
  }
}
