import 'package:bluegreen_app/src/pages/setting/settings_controller.dart';
import 'package:get/get.dart';


class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(() => SettingsController());
  }
}
