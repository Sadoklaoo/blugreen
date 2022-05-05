import 'package:bluegreen_app/src/pages/Q&A/smell/smell_controller.dart';
import 'package:get/get.dart';

class SmellBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SmellController());
  }
}
