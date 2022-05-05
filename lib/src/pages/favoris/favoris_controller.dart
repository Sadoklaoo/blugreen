import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavorisController extends GetxController {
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

  RxBool forWomen = false.obs;
  RxBool forMen = false.obs;
  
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
