// ignore_for_file: file_names

import '../pages/product_details/product_details_controller.dart';

class Product {
  String title;
  bool isDiscounted;
  int discountPercentage;
  bool isAvailable;
  int maxQuantity;
  String imgName;
  int mL;
  double price;
  List<Ingredient> ingredients;
  List<String> description;
  List<String> use;
  List<String> effects;
  String generalDescription;
  String composition;
  bool allergiesSetted;

  Product(
      this.title,
      this.discountPercentage,
      this.isDiscounted,
      this.isAvailable,
      this.maxQuantity,
      this.mL,
      this.price,
      this.ingredients,
      this.description,
      this.generalDescription,
      this.use,
      this.effects,
      this.imgName,
      this.allergiesSetted,
      this.composition);
}
