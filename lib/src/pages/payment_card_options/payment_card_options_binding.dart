import 'package:bluegreen_app/src/pages/payment_card_options/payment_card_options_controller.dart';
import 'package:get/get.dart';

class PaymentCardOptionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentCardOptionsController>(() => PaymentCardOptionsController());
  }
}
