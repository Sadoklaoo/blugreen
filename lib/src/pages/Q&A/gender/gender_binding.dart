import 'package:bluegreen_app/src/pages/Q&A/gender/gender_controller.dart';
import 'package:get/get.dart';

class GenderBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(GenderController());
  }
}
