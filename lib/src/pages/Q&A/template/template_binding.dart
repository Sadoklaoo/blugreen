import 'package:bluegreen_app/src/pages/Q&A/template/template_controller.dart';
import 'package:get/get.dart';

class TemplateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TemplateController());
  }
}
