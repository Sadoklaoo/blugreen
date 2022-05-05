import 'package:bluegreen_app/src/pages/Q&A/blue_green/blue_green_controller.dart';
import 'package:get/get.dart';

class BlueGreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BlueGreenController());
  }
}
