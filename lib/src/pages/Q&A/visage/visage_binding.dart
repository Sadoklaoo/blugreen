import 'package:bluegreen_app/src/pages/Q&A/visage/visage_controller.dart';
import 'package:get/get.dart';

class VisageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(VisageController());
  }
}
