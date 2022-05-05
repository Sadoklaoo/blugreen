// ignore: unused_import
import 'package:bluegreen_app/src/pages/Q&A/blue_green/blue_green_controller.dart';
import 'package:bluegreen_app/src/pages/intro/intro_controller.dart';
import 'package:get/get.dart';

class IntroBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(IntroController());
  }
}
