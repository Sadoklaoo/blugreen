import 'package:get/get.dart';

import 'home_fragment_controller.dart';

class HomeFragmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeFragmentController());
  }
}
