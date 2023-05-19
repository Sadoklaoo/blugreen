import 'package:bluegreen/src/pages/box_details/box_details_controller.dart';
import 'package:get/get.dart';

class BoxDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BoxDetailsController>(() => BoxDetailsController());
  }
}
