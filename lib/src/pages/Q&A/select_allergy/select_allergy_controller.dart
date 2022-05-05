// ignore_for_file: non_constant_identifier_names

import 'package:get/get.dart';

class SelectAllergyController extends GetxController {
  late RxBool huile,
      parfum,
      teinture,
      creme_solaire,
      temperature,
      gommage,
      deodorant,
      maquillage;
  late RxBool gluten, sesame, mollusques, lait, lupin, fruits, epices;

  @override
  void onInit() {
    super.onInit();

    // Allergy alimentaire Init
    gluten = false.obs;
    sesame = false.obs;
    mollusques = false.obs;
    lait = false.obs;
    lupin = false.obs;
    fruits = false.obs;
    epices = false.obs;

    // Allergy de contact Init
    huile = false.obs;
    parfum = false.obs;
    teinture = false.obs;
    creme_solaire = false.obs;
    temperature = false.obs;
    gommage = false.obs;
    deodorant = false.obs;
    maquillage = false.obs;

    // groupValue = 0.obs;
  }
}
