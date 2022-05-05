// To parse this JSON data, do
//
//     final categoryDto = categoryDtoFromJson(jsonString);

// ignore_for_file: file_names, constant_identifier_names, unnecessary_null_comparison, prefer_conditional_assignment

import 'dart:convert';

class CategoryDto {
  CategoryDto({
    required this.totalPages,
    required this.number,
    required this.recordsTotal,
    required this.recordsFiltered,
    required this.categories,
  });

  int totalPages;
  int number;
  int recordsTotal;
  int recordsFiltered;
  List<Category> categories;

  factory CategoryDto.fromRawJson(String str) =>
      CategoryDto.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryDto.fromJson(Map<String, dynamic> json) => CategoryDto(
        totalPages: json["totalPages"],
        number: json["number"],
        recordsTotal: json["recordsTotal"],
        recordsFiltered: json["recordsFiltered"],
        categories: List<Category>.from(
            json["categories"].map((x) => Category.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "totalPages": totalPages,
        "number": number,
        "recordsTotal": recordsTotal,
        "recordsFiltered": recordsFiltered,
        "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
      };
}

class Category {
  Category({
    required this.id,
    required this.code,
    required this.sortOrder,
    required this.visible,
    required this.featured,
    required this.lineage,
    required this.depth,
    required this.parent,
    required this.description,
    required this.productCount,
    required this.store,
    required this.children,
  });

  int id;
  String code;
  int sortOrder;
  bool visible;
  bool featured;
  String lineage;
  int depth;
  Parent? parent;
  Description description;
  int productCount;
  Store? store;
  List<Category> children;

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        code: json["code"],
        sortOrder: json["sortOrder"],
        visible: json["visible"],
        featured: json["featured"],
        lineage: json["lineage"],
        depth: json["depth"],
        parent: json["parent"] == null ? null : Parent.fromJson(json["parent"]),
        description: Description.fromJson(json["description"]),
        productCount: json["productCount"],
        store: storeValues.map[json["store"]],
        children: List<Category>.from(
            json["children"].map((x) => Category.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code,
        "sortOrder": sortOrder,
        "visible": visible,
        "featured": featured,
        "lineage": lineage,
        "depth": depth,
        "parent": parent?.toJson(),
        "description": description.toJson(),
        "productCount": productCount,
        "store": storeValues.reverse[store],
        "children": List<dynamic>.from(children.map((x) => x.toJson())),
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
  });

  int id;
  Language? language;
  String name;
  String description;
  String friendlyUrl;
  dynamic keyWords;
  String highlights;
  String metaDescription;
  String title;

  factory Description.fromRawJson(String str) =>
      Description.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Description.fromJson(Map<String, dynamic> json) => Description(
        id: json["id"],
        language: languageValues.map[json["language"]],
        name: json["name"],
        description: json["description"],
        friendlyUrl: json["friendlyUrl"],
        keyWords: json["keyWords"],
        highlights: json["highlights"],
        metaDescription: json["metaDescription"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "language": languageValues.reverse[language],
        "name": name,
        "description": description,
        "friendlyUrl": friendlyUrl,
        "keyWords": keyWords,
        "highlights": highlights,
        "metaDescription": metaDescription,
        "title": title,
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
  String code;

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

enum Store { DEFAULT }

final storeValues = EnumValues({"DEFAULT": Store.DEFAULT});

class EnumValues<T> {
  late Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    if (reverseMap == null) {
      reverseMap = map.map((k, v) => MapEntry(v, k));
    }
    return reverseMap;
  }
}
