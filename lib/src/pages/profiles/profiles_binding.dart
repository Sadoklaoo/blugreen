import 'package:bluegreen/src/pages/profiles/profiles_controller.dart';
import 'package:get/get.dart';

class ProfilesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfilesController>(() => ProfilesController());
  }
}
