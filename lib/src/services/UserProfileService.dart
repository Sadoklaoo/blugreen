// ignore_for_file: file_names

import 'dart:convert' as convert;

import 'package:bluegreen_app/src/models/ProfileUser.dart';
import 'package:bluegreen_app/src/utils/app_config.dart';
import 'package:http/http.dart' as http;

class UserProfileService {
  Future<List<ProfileUser>> getAll() async {
    var response = await http.get(Uri.parse(AppConfig.Url_user_profile));
    return List<ProfileUser>.from(
        convert.jsonDecode(response.body).map((x) => ProfileUser.fromJson(x)));
  }

  Future<ProfileUser> createUserProfile(String idUser, var req) async {
    var response = await http.post(
        Uri.parse(AppConfig.Url_create_user_profile(idUser)),
        headers: {'Content-Type': 'application/json', 'Accept': '*/*'},
        body: req);
    //  return response.body;
    return ProfileUser.fromRawJson(response.body);
    // return convert
    //     .jsonDecode(response.body)
    //     .map((x) => ProfileUser.fromJson(x));
  }

  Future<ProfileUser> getProfileById(String id) async {
    var response =
        await http.get(Uri.parse(AppConfig.Url_user_profile_by_id + id));
    return ProfileUser.fromJson(convert.jsonDecode(response.body));
  }
}
