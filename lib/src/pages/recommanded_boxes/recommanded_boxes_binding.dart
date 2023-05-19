import 'package:bluegreen/src/pages/recommanded_boxes/recommanded_boxes_controller.dart';
import 'package:get/get.dart';

class RecommandedBoxesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecommandedBoxesController>(() => RecommandedBoxesController());
  }
}
