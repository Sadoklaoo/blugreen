import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FiltreController extends GetxController {
  Rx<double> minRange = 0.0.obs;
  Rx<double> maxRange = 500.0.obs;
  RxString startLabel = 0.0.toString().obs;
  RxString endLabel = 500.0.toString().obs;

  // multiple choice value
  List<String> tags = [];

  // list of string options
  List<String> options = [
    'Naturel',
    'Cruelty free',
    'Bio',
    'Vegan',
    'Eco',
  ];


  List<String> soinVisage = [
    "Nettoyants et toniques",
    "Exfoliant",
    "Masque",
    "Soins des yeux et lèvres",
    "Sérums et traitements",
    "Soins des yeux",
    "Soins des Lèvres ",
    "Soins Solaires ",
    "Soins Bouche"
  ];
  List<String> soinCorps = [
    "Gel Douche",
    "Laits de corps",
    "Crèmes déodorantes",
    "Gels Gommants",
    "Bath Bombs",
    "Soins des mains",
    "Soins des pieds"
  ];
  List<String> soinCheveux = [
    "Shampoing",
    "Après-shampoing",
    "Lotion Capillaire",
    "Huile Capillaire"
  ];

  List<String> bebe = [
    "Bain bébé",
    "Hydratation bébé",
    "Soins bouche",
    "Décongestionnant",
    "Nettoyants",
    "Soins pour le change"
  ];
  List<String> hygieneIntime = ["Nettoyant"];

  List marques = [
    "Prochidia",
    "Fatales",
    "L'Occitane",
    "Nine West",
    "BluGreen",
    "Marque X",
    "Marque Y",
    "Marque Z",
    "Marque W",
    "Marque V",
  ];

  List nations = [
    {
      "name":"Tunisia",
      "icon":"tn.svg"
    },
    {
      "name":"Italia",
      "icon":"it.svg"
    },
    {
      "name":"Germany",
      "icon":"de.svg"
    },
    {
      "name":"France",
      "icon":"fr.svg"
    },
    {
      "name":"United Kingdom",
      "icon":"gb.svg"
    },
  ];


  RxBool forWomen = false.obs;
  RxBool forMen = false.obs;

  RxString selectedCategorie = "".obs;

  RxList selectedMarques = [].obs;
  RxList selectedNations = [].obs;


  
  setTags(List<String> list) {
    tags = list;
  }


  onRangeChanged(RangeValues val) {

    startLabel.value = val.start.toString();
    endLabel.value = val.end.toString();
    /* min = val.start;
    max = val.end;
    values = RangeValues(min, max).obs;*/
  }
}
