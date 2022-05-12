import 'package:bluegreen_app/src/pages/card_info/card_info_controller.dart';
import 'package:get/get.dart';

class CardInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CardInfoController>(() => CardInfoController());
  }
}
