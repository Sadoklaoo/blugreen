import 'package:bluegreen/src/pages/box_recommanded_details/box_recommanded_details_controller.dart';
import 'package:get/get.dart';

class BoxRecommandedDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BoxRecommandedDetailsController>(
        () => BoxRecommandedDetailsController());
  }
}
