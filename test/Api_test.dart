// ignore_for_file: file_names, unused_local_variable

import 'package:bluegreen_app/src/services/CategoryService.dart';
import 'package:bluegreen_app/src/services/DiagnosisService.dart';
import 'package:bluegreen_app/src/services/UserProfileService.dart';

void main() {
  //Service Setup
  UserProfileService profileService = UserProfileService();
  DiagnosisService diagnosisService = DiagnosisService();
  CategoryService categoryService = CategoryService();
  categoryService.getAllCategories();

  // //Get All Profiles TEST
  // profileService.getAll().then((value) => {
  //       if (value.isNotEmpty) {print("Get All Profiles Test Complete")}
  //     });
  //
  // //Get get Profile by Id 2
  // profileService.getProfileById("2").then((value) => {
  //       if (value.id == 2 || value.id == "2")
  //         {print("Get get Profile by Id 2 Test Complete")}
  //     });
  // //Get get Diagnosis by Id 2
  // diagnosisService.getDiagnosisById("2").then((value) {
  //   if (!value.id.isNaN) {
  //     print(value.toString());
  //     print("Get get Diagnosis by Id 2 Test Complete");
  //   }
  // });

  //chat Diagnosis by Id 2

  // int status = 200;
  // String firstVal = "Test";
  //
  // diagnosisService.chatProfileMiniDiagnosisById(22, firstVal).then((value) {
  //   print("API TEST");
  //   print(value.statusCode);
  //   // firstVal = value.responses!.first.choices.first.value;
  //   //  print(value.toString());
  // });

  // String json = '{"jeSuisGenre": "Homme" , "age": "19/09/1996" }';
  // profileService.createUserProfile(2.toString(), json).then((value) {
  //   print("API TEST");
  //   print(value);
  //   print(value.id);
  // });

  //print("Get get Diagnosis by Id 2 Test Complete");
}
