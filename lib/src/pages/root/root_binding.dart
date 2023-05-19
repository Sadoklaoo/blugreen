import 'package:bluegreen/src/pages/root/root_controller.dart';
import 'package:get/get.dart';

class RootBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(RootController());
  }
}
