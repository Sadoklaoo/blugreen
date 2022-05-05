import 'package:bluegreen_app/src/pages/other_profile/other_profile_info/other_profile_info_controller.dart';
import 'package:get/get.dart';



class OtherProfileInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtherProfileInfoController>(() => OtherProfileInfoController());
  }
}
