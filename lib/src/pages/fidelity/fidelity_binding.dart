import 'package:bluegreen_app/src/pages/fidelity/fidelity_controller.dart';
import 'package:get/get.dart';



class FidelityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FidelityController>(() => FidelityController());
  }
}
