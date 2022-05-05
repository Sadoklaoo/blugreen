// ignore_for_file: non_constant_identifier_names

import 'package:get/get.dart';

class SettingsController extends GetxController {
  RxBool isModalShown = false.obs;
  final RxList langues = ['Français', 'Anglais', 'Espagnole'].obs;
  RxList Selectedlangues = [].obs;


  RxBool notifPermission = false.obs;
  RxBool locationPermission = false.obs;
  

}
