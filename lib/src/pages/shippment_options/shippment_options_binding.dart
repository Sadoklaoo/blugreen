import 'package:bluegreen_app/src/pages/shippment_options/shippment_options_controller.dart';
import 'package:get/get.dart';

class ShippmentOptionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShippmentOptionsController>(() => ShippmentOptionsController());
  }
}
