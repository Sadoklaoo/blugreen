import 'package:bluegreen_app/src/pages/Q&A/spec_allergy/spec_allergy_controller.dart';
import 'package:get/get.dart';

class SpecAllergyBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SpecAllergyController());
  }
}
