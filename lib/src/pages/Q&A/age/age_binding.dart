import 'package:bluegreen_app/src/pages/Q&A/age/age_controller.dart';
import 'package:get/get.dart';

class AgeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AgeController());
  }
}
