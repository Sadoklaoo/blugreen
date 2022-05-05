import 'package:get/get.dart';


class CartFragmentController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late RxList<dynamic> products = [
    {
      "id": 1,
      "image": "box_image.png",
      "isBox": true,
      "title": "Box X",
      "prix": 25,
      "quantity": 1
    },
    {
      "id": 2,
      "image": "product_image.png",
      "isBox": false,
      "title": "Produit X",
      "prix": 30,
      "quantity": 2
    },
    {
      "id": 3,
      "image": "product_image.png",
      "isBox": false,
      "title": "Produit X",
      "prix": 10,
      "quantity": 1
    },
    {
      "id": 4,
      "image": "product_image.png",
      "isBox": false,
      "title": "Produit X",
      "prix": 8,
      "quantity": 5
    },
  ].obs;

  late RxDouble totalPrice = 135.0.obs;


}
