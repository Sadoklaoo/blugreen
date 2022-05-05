import 'package:get/get.dart';

import 'filtre_controller.dart';

class FiltreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FiltreController>(() => FiltreController());
  }
}
