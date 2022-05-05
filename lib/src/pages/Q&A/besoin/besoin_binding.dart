import 'package:bluegreen_app/src/pages/Q&A/besoin/besoin_controller.dart';
import 'package:get/get.dart';

class BesoinBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BesoinController());
  }
}
