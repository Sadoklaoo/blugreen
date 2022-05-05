import 'package:bluegreen_app/src/pages/Q&A/select_allergy/select_allergy_controller.dart';
import 'package:get/get.dart';

class SelectAllergyBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SelectAllergyController());
  }
}
