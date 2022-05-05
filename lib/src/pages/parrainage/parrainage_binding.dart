
import 'package:bluegreen_app/src/pages/parrainage/parrainage_controller.dart';
import 'package:get/get.dart';

class ParrainageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParrainageController>(() => ParrainageController());
  }
}
