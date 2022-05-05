// ignore_for_file: file_names

import 'dart:convert';

import 'Diagnostic.dart';

class ProfileUser {
  late int? id;
  late int? idUser;
  late String? jeSuisGenre;
  late String? age;
  late List<String>? maPreocupationDuMoment;
  late List<String>? mesBesoins;
  dynamic typeProfileUser;
  late List<Diagnostic>? diagnostics;

  factory ProfileUser.fromRawJson(String str) =>
      ProfileUser.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  ProfileUser({
    required this.id,
    required this.idUser,
    required this.jeSuisGenre,
    required this.age,
    required this.maPreocupationDuMoment,
    required this.mesBesoins,
    required this.typeProfileUser,
    this.diagnostics,
  });

  factory ProfileUser.fromJson(Map<String, dynamic> json) => ProfileUser(
      id: json["id"],
      idUser: json["idUser"],
      jeSuisGenre: json["jeSuisGenre"],
      age: json["age"],
      maPreocupationDuMoment: json["maPreocupationDuMoment"],
      mesBesoins: json["mesBesoins"],
      typeProfileUser: json["typeProfileUser"],
      // diagnostics: List<Diagnostic>.from(
      //     json["diagnostics"].map((x) => Diagnostic.fromJson(x))),
      diagnostics: json["diagnostics"]);

  Map<String, dynamic> toJson() => {
        "id": id,
        "idUser": idUser,
        "typeProfileUser": typeProfileUser,
        "diagnostics": List<dynamic>.from(diagnostics!.map((x) => x.toJson())),
      };
}
