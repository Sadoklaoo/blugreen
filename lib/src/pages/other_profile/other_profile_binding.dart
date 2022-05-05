import 'package:bluegreen_app/src/pages/other_profile/other_profile_controller.dart';
import 'package:get/get.dart';



class OtherProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtherProfileController>(() => OtherProfileController());
  }
}
