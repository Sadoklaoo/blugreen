// To parse this JSON data, do
//
//     final productDto = productDtoFromJson(jsonString);

// ignore_for_file: file_names, prefer_null_aware_operators, constant_identifier_names, unnecessary_null_comparison

import 'dart:convert';

import 'CategoryDTO.dart';

class ProductDto {
  ProductDto({
    required this.totalPages,
    required this.number,
    required this.recordsTotal,
    required this.recordsFiltered,
    required this.products,
  });

  int totalPages;
  int number;
  int recordsTotal;
  int recordsFiltered;
  List<Product>? products;

  factory ProductDto.fromRawJson(String str) =>
      ProductDto.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDto.fromJson(Map<String, dynamic> json) => ProductDto(
        totalPages: json["totalPages"],
        number: json["number"],
        recordsTotal: json["recordsTotal"],
        recordsFiltered: json["recordsFiltered"],
        products: json["products"] == null
            ? null
            : List<Product>.from(
                json["products"].map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "totalPages": totalPages,
        "number": number,
        "recordsTotal": recordsTotal,
        "recordsFiltered": recordsFiltered,
        "products": products == null
            ? null
            : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Product {
  Product({
    required this.id,
    required this.price,
    required this.quantity,
    required this.sku,
    required this.productShipeable,
    required this.preOrder,
    required this.productVirtual,
    required this.quantityOrderMaximum,
    required this.quantityOrderMinimum,
    required this.productIsFree,
    required this.available,
    required this.visible,
    this.productSpecifications,
    required this.rating,
    required this.ratingCount,
    required this.sortOrder,
    required this.dateAvailable,
    required this.refSku,
    required this.creationDate,
    required this.rentalDuration,
    required this.rentalPeriod,
    required this.description,
    required this.productPrice,
    required this.finalPrice,
    required this.originalPrice,
    required this.discounted,
    required this.image,
    required this.images,
    required this.manufacturer,
    required this.attributes,
    required this.options,
    required this.properties,
    required this.categories,
    required this.type,
    required this.canBePurchased,
    required this.owner,
  });

  int id;
  double price;
  int quantity;
  String? sku;
  bool productShipeable;
  bool preOrder;
  bool productVirtual;
  int quantityOrderMaximum;
  int quantityOrderMinimum;
  bool productIsFree;
  bool available;
  bool visible;
  ProductSpecifications? productSpecifications;
  double rating;
  int ratingCount;
  int sortOrder;
  DateTime? dateAvailable;
  String? refSku;
  DateTime? creationDate;
  int rentalDuration;
  int rentalPeriod;
  Description? description;
  ProductPrice? productPrice;
  String? finalPrice;
  String? originalPrice;
  bool discounted;
  Image? image;
  List<Image>? images;
  Manufacturer? manufacturer;
  List<dynamic>? attributes;
  List<dynamic>? options;
  List<PropertyElement>? properties;
  List<Category>? categories;
  TypeClass? type;
  bool canBePurchased;
  dynamic owner;

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        price: json["price"] == null ? null : json["price"].toDouble(),
        quantity: json["quantity"],
        sku: json["sku"],
        productShipeable: json["productShipeable"],
        preOrder: json["preOrder"],
        productVirtual: json["productVirtual"],
        quantityOrderMaximum: json["quantityOrderMaximum"],
        quantityOrderMinimum: json["quantityOrderMinimum"],
        productIsFree: json["productIsFree"],
        available: json["available"],
        visible: json["visible"],
        /*   productSpecifications: json["productSpecifications"] == null
            ? null
            : ProductSpecifications.fromJson(json["productSpecifications"]),*/
        rating: json["rating"],
        ratingCount: json["ratingCount"],
        sortOrder: json["sortOrder"],
        dateAvailable: json["dateAvailable"] == null
            ? null
            : DateTime.parse(json["dateAvailable"]),
        refSku: json["refSku"],
        creationDate: json["creationDate"] == null
            ? null
            : DateTime.parse(json["creationDate"]),
        rentalDuration: json["rentalDuration"],
        rentalPeriod: json["rentalPeriod"],
        description: json["description"] == null
            ? null
            : Description.fromJson(json["description"]),
        productPrice: json["productPrice"] == null
            ? null
            : ProductPrice.fromJson(json["productPrice"]),
        finalPrice: json["finalPrice"],
        originalPrice: json["originalPrice"],
        discounted: json["discounted"],
        image: json["image"] == null ? null : Image.fromJson(json["image"]),
        images: json["images"] == null
            ? null
            : List<Image>.from(json["images"].map((x) => Image.fromJson(x))),
        manufacturer: json["manufacturer"] == null
            ? null
            : Manufacturer.fromJson(json["manufacturer"]),
        attributes: json["attributes"] == null
            ? null
            : List<dynamic>.from(json["attributes"].map((x) => x)),
        options: json["options"] == null
            ? null
            : List<dynamic>.from(json["options"].map((x) => x)),
        properties: json["properties"] == null
            ? null
            : List<PropertyElement>.from(
                json["properties"].map((x) => PropertyElement.fromJson(x))),
        categories: json["categories"] == null
            ? null
            : List<Category>.from(
                json["categories"].map((x) => Category.fromJson(x))),
        type: json["type"] == null ? null : TypeClass.fromJson(json["type"]),
        canBePurchased: json["canBePurchased"],
        owner: json["owner"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "price": price,
        "quantity": quantity,
        "sku": sku,
        "productShipeable": productShipeable,
        "preOrder": preOrder,
        "productVirtual": productVirtual,
        "quantityOrderMaximum": quantityOrderMaximum,
        "quantityOrderMinimum": quantityOrderMinimum,
        "productIsFree": productIsFree,
        "available": available,
        "visible": visible,
        "productSpecifications": productSpecifications == null
            ? null
            : productSpecifications?.toJson(),
        "rating": rating,
        "ratingCount": ratingCount,
        "sortOrder": sortOrder,
        "dateAvailable": dateAvailable == null
            ? null
            : "${dateAvailable?.year.toString().padLeft(4, '0')}-${dateAvailable?.month.toString().padLeft(2, '0')}-${dateAvailable?.day.toString().padLeft(2, '0')}",
        "refSku": refSku,
        "creationDate": creationDate == null
            ? null
            : "${creationDate?.year.toString().padLeft(4, '0')}-${creationDate?.month.toString().padLeft(2, '0')}-${creationDate?.day.toString().padLeft(2, '0')}",
        "rentalDuration": rentalDuration,
        "rentalPeriod": rentalPeriod,
        "description": description == null ? null : description?.toJson(),
        "productPrice": productPrice == null ? null : productPrice?.toJson(),
        "finalPrice": finalPrice,
        "originalPrice": originalPrice,
        "discounted": discounted,
        "image": image == null ? null : image?.toJson(),
        "images": images == null
            ? null
            : List<dynamic>.from(images!.map((x) => x.toJson())),
        "manufacturer": manufacturer == null ? null : manufacturer?.toJson(),
        "attributes": attributes == null
            ? null
            : List<dynamic>.from(attributes!.map((x) => x)),
        "options":
            options == null ? null : List<dynamic>.from(options!.map((x) => x)),
        "properties": properties == null
            ? null
            : List<dynamic>.from(properties!.map((x) => x.toJson())),
        "categories": categories == null
            ? null
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "type": type?.toJson(),
        "canBePurchased": canBePurchased,
        "owner": owner,
      };
}

class Description {
  Description({
    required this.id,
    required this.language,
    required this.name,
    required this.description,
    required this.friendlyUrl,
    required this.keyWords,
    required this.highlights,
    required this.metaDescription,
    required this.title,
    required this.priceAppender,
  });

  int id;
  Language? language;
  String? name;
  String? description;
  String? friendlyUrl;
  String? keyWords;
  String? highlights;
  String? metaDescription;
  String? title;
  dynamic priceAppender;

  factory Description.fromRawJson(String str) =>
      Description.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Description.fromJson(Map<String, dynamic> json) => Description(
        id: json["id"],
        language: json["language"] == null
            ? null
            : languageValues.map[json["language"]],
        name: json["name"],
        description: json["description"],
        friendlyUrl: json["friendlyUrl"],
        keyWords: json["keyWords"],
        highlights: json["highlights"],
        metaDescription: json["metaDescription"],
        title: json["title"],
        priceAppender: json["priceAppender"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "language": language == null ? null : languageValues.reverse[language],
        "name": name,
        "description": description,
        "friendlyUrl": friendlyUrl,
        "keyWords": keyWords,
        "highlights": highlights,
        "metaDescription": metaDescription,
        "title": title,
        "priceAppender": priceAppender,
      };
}

enum Language { EN }

final languageValues = EnumValues({"en": Language.EN});

class Parent {
  Parent({
    required this.id,
    required this.code,
  });

  int id;
  String? code;

  factory Parent.fromRawJson(String str) => Parent.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Parent.fromJson(Map<String, dynamic> json) => Parent(
        id: json["id"],
        code: json["code"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code,
      };
}

class Image {
  Image({
    required this.id,
    required this.imageName,
    required this.imageUrl,
    required this.externalUrl,
    required this.videoUrl,
    required this.imageType,
    required this.order,
    required this.defaultImage,
  });

  int id;
  String? imageName;
  String? imageUrl;
  dynamic externalUrl;
  dynamic videoUrl;
  int imageType;
  int order;
  bool defaultImage;

  factory Image.fromRawJson(String str) => Image.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Image.fromJson(Map<String, dynamic> json) => Image(
        id: json["id"],
        imageName: json["imageName"],
        imageUrl: json["imageUrl"],
        externalUrl: json["externalUrl"],
        videoUrl: json["videoUrl"],
        imageType: json["imageType"],
        order: json["order"],
        defaultImage: json["defaultImage"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "imageName": imageName,
        "imageUrl": imageUrl,
        "externalUrl": externalUrl,
        "videoUrl": videoUrl,
        "imageType": imageType,
        "order": order,
        "defaultImage": defaultImage,
      };
}

class Manufacturer {
  Manufacturer({
    required this.id,
    required this.code,
    required this.order,
    required this.description,
  });

  int id;
  String? code;
  int order;
  Description? description;

  factory Manufacturer.fromRawJson(String str) =>
      Manufacturer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Manufacturer.fromJson(Map<String, dynamic> json) => Manufacturer(
        id: json["id"],
        code: json["code"],
        order: json["order"],
        description: json["description"] == null
            ? null
            : Description.fromJson(json["description"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code,
        "order": order,
        "description": description == null ? null : description?.toJson(),
      };
}

class ProductPrice {
  ProductPrice({
    required this.id,
    required this.originalPrice,
    required this.finalPrice,
    required this.discounted,
    required this.description,
  });

  int id;
  String? originalPrice;
  String? finalPrice;
  bool discounted;
  Description? description;

  factory ProductPrice.fromRawJson(String str) =>
      ProductPrice.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductPrice.fromJson(Map<String, dynamic> json) => ProductPrice(
        id: json["id"],
        originalPrice: json["originalPrice"],
        finalPrice: json["finalPrice"],
        discounted: json["discounted"],
        description: json["description"] == null
            ? null
            : Description.fromJson(json["description"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "originalPrice": originalPrice,
        "finalPrice": finalPrice,
        "discounted": discounted,
        "description": description == null ? null : description?.toJson(),
      };
}

class ProductSpecifications {
  ProductSpecifications({
    required this.height,
    required this.weight,
    required this.length,
    required this.width,
    required this.model,
    required this.manufacturer,
    required this.dimensionUnitOfMeasure,
    required this.weightUnitOfMeasure,
  });

  double? height;
  double? weight;
  double? length;
  double? width;
  dynamic model;
  dynamic manufacturer;
  dynamic dimensionUnitOfMeasure;
  dynamic weightUnitOfMeasure;

  factory ProductSpecifications.fromRawJson(String str) =>
      ProductSpecifications.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductSpecifications.fromJson(Map<String, dynamic> json) =>
      ProductSpecifications(
        height: json["height"],
        weight: json["weight"],
        length: json["length"],
        width: json["width"],
        model: json["model"],
        manufacturer: json["manufacturer"],
        dimensionUnitOfMeasure: json["dimensionUnitOfMeasure"],
        weightUnitOfMeasure: json["weightUnitOfMeasure"],
      );

  Map<String, dynamic> toJson() => {
        "height": height,
        "weight": weight,
        "length": length,
        "width": width,
        "model": model,
        "manufacturer": manufacturer,
        "dimensionUnitOfMeasure": dimensionUnitOfMeasure,
        "weightUnitOfMeasure": weightUnitOfMeasure,
      };
}

class PropertyElement {
  PropertyElement({
    required this.id,
    required this.code,
    required this.type,
    required this.readOnly,
    required this.property,
    required this.propertyValue,
  });

  int id;
  Code? code;
  TypeEnum? type;
  bool readOnly;
  PropertyProperty? property;
  PropertyValue? propertyValue;

  factory PropertyElement.fromRawJson(String str) =>
      PropertyElement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PropertyElement.fromJson(Map<String, dynamic> json) =>
      PropertyElement(
        id: json["id"],
        code: json["code"] == null ? null : codeValues.map[json["code"]],
        type: json["type"] == null ? null : typeEnumValues.map[json["type"]],
        readOnly: json["readOnly"],
        property: json["property"] == null
            ? null
            : PropertyProperty.fromJson(json["property"]),
        propertyValue: json["propertyValue"] == null
            ? null
            : PropertyValue.fromJson(json["propertyValue"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code == null ? null : codeValues.reverse[code],
        "type": type == null ? null : typeEnumValues.reverse[type],
        "readOnly": readOnly,
        "property": property == null ? null : property?.toJson(),
        "propertyValue": propertyValue == null ? null : propertyValue?.toJson(),
      };
}

enum Code { EFFETS_PRODUIT, DESTINEPOUR, CONTENANCE, VALEURS_PRODUITS, CLASSE }

final codeValues = EnumValues({
  "classe": Code.CLASSE,
  "Contenance": Code.CONTENANCE,
  "Destinepour": Code.DESTINEPOUR,
  "EffetsProduit": Code.EFFETS_PRODUIT,
  "ValeursProduits": Code.VALEURS_PRODUITS
});

class PropertyProperty {
  PropertyProperty({
    required this.id,
    required this.code,
    required this.type,
    required this.readOnly,
    required this.name,
    required this.lang,
    required this.optionValues,
  });

  int id;
  Code? code;
  dynamic type;
  bool readOnly;
  Name? name;
  dynamic lang;
  List<dynamic>? optionValues;

  factory PropertyProperty.fromRawJson(String str) =>
      PropertyProperty.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PropertyProperty.fromJson(Map<String, dynamic> json) =>
      PropertyProperty(
        id: json["id"],
        code: json["code"] == null ? null : codeValues.map[json["code"]],
        type: json["type"],
        readOnly: json["readOnly"],
        name: json["name"] == null ? null : nameValues.map[json["name"]],
        lang: json["lang"],
        optionValues: json["optionValues"] == null
            ? null
            : List<dynamic>.from(json["optionValues"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code == null ? null : codeValues.reverse[code],
        "type": type,
        "readOnly": readOnly,
        "name": name == null ? null : nameValues.reverse[name],
        "lang": lang,
        "optionValues": optionValues == null
            ? null
            : List<dynamic>.from(optionValues!.map((x) => x)),
      };
}

enum Name { EFFETS_PRODUIT, DESTIN_POUR, CONTENANCE, VALEURS_PRODUITS, CLASSE }

final nameValues = EnumValues({
  "Classe": Name.CLASSE,
  "Contenance": Name.CONTENANCE,
  "Destiné pour": Name.DESTIN_POUR,
  "Effets Produit": Name.EFFETS_PRODUIT,
  "Valeurs Produits": Name.VALEURS_PRODUITS
});

class PropertyValue {
  PropertyValue({
    required this.id,
    required this.code,
    required this.name,
    required this.defaultValue,
    required this.sortOrder,
    required this.image,
    required this.values,
  });

  int id;
  dynamic code;
  String? name;
  bool defaultValue;
  int sortOrder;
  dynamic image;
  List<dynamic>? values;

  factory PropertyValue.fromRawJson(String str) =>
      PropertyValue.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PropertyValue.fromJson(Map<String, dynamic> json) => PropertyValue(
        id: json["id"],
        code: json["code"],
        name: json["name"],
        defaultValue: json["defaultValue"],
        sortOrder: json["sortOrder"],
        image: json["image"],
        values: json["values"] == null
            ? null
            : List<dynamic>.from(json["values"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code,
        "name": name,
        "defaultValue": defaultValue,
        "sortOrder": sortOrder,
        "image": image,
        "values":
            values == null ? null : List<dynamic>.from(values!.map((x) => x)),
      };
}

enum TypeEnum { CHECKBOX, TEXT }

final typeEnumValues =
    EnumValues({"checkbox": TypeEnum.CHECKBOX, "text": TypeEnum.TEXT});

class TypeClass {
  TypeClass({
    required this.id,
    required this.code,
    required this.visible,
    required this.allowAddToCart,
    required this.description,
  });

  int id;
  String? code;
  bool visible;
  bool allowAddToCart;
  Description? description;

  factory TypeClass.fromRawJson(String str) =>
      TypeClass.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TypeClass.fromJson(Map<String, dynamic> json) => TypeClass(
        id: json["id"],
        code: json["code"],
        visible: json["visible"],
        allowAddToCart: json["allowAddToCart"],
        description: json["description"] == null
            ? null
            : Description.fromJson(json["description"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code,
        "visible": visible,
        "allowAddToCart": allowAddToCart,
        "description": description == null ? null : description?.toJson(),
      };
}

class EnumValues<T> {
  late Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    // ignore: prefer_conditional_assignment
    if (reverseMap == null) {
      reverseMap = map.map((k, v) => MapEntry(v, k));
    }
    return reverseMap;
  }
}
