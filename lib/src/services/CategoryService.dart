// ignore_for_file: file_names, avoid_print

import 'dart:convert' as convert;
import 'dart:convert';

import 'package:bluegreen_app/src/models/CategoryDTO.dart';
import 'package:bluegreen_app/src/utils/app_config.dart';
import 'package:http/http.dart' as http;

class CategoryService {
  Future getAllCategories() async {
    try {
      var res = await http.get(
        AppConfig.Url_all_category(),
        headers: {
          'Content-Type': 'application/json; Charset=UTF-8',
          'Accept': '*/*'
        },
      );
      print('Category Service');
      print(res.statusCode);
      CategoryDto dto = CategoryDto.fromJson(
          convert.jsonDecode(utf8.decode(res.body.codeUnits)));
      print(dto.categories.length);
      return dto;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future chatProfileMiniDiagnosisById(int id, String req) async {
    var response = await http.post(
        Uri.parse(AppConfig.Url_chat_user_profile(id.toString())),
        headers: {'Content-Type': 'application/json', 'Accept': '*/*'},
        body: req);
    print('Diagnosis Service');
    response.statusCode;
    print(convert.jsonDecode(response.body.toString()));
    return response;
  }
}
