// ignore_for_file: file_names, avoid_print

import 'dart:convert' as convert;

import 'package:bluegreen_app/src/utils/app_config.dart';
import 'package:http/http.dart' as http;

class DiagnosisService {
  // Future<Diagnostic> getDiagnosisById(String id) async {
  //   var response =
  //       await http.get(Uri.parse(AppConfig.Url_user_profile_get_diagnosis(id)));
  //   return Diagnostic.fromJson(convert.jsonDecode(response.body));
  // }

  // Future<Question> chatDiagnosisById(int id, String req) async {
  //   var response = await http.post(Uri.parse(AppConfig.Url_chat_diagnosis(id)),
  //       headers: {'Content-Type': 'application/json', 'Accept': '*/*'},
  //       body: req);
  //   print('Diagnosis Service');
  //   response.statusCode;
  //   print(convert.jsonDecode(response.body.toString()));
  //   return Question.fromJson(convert.jsonDecode(response.body.toString()));
  // }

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
