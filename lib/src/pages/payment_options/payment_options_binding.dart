import 'package:bluegreen_app/src/pages/payment_options/payment_options_controller.dart';
import 'package:get/get.dart';

class PaymentOptionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentOptionsController>(() => PaymentOptionsController());
  }
}
