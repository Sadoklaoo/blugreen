import 'package:bluegreen_app/src/pages/notification/notification_controller.dart';
import 'package:get/get.dart';



class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(() => NotificationController());
  }
}
