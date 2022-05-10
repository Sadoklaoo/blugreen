import 'package:bluegreen_app/src/pages/order_confirmation/order_confirmation_controller.dart';
import 'package:get/get.dart';

class OrderConfirmationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderConfirmationController>(() => OrderConfirmationController());
  }
}
