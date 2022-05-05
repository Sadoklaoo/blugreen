// ignore_for_file: file_names, non_constant_identifier_names

class AppConfig {
  static String ipProfile = "http://latelier.westus.cloudapp.azure.com:9094";
  static String ipProduct = "http://latelier.westus.cloudapp.azure.com:8080";
  static String ipIngredients =
      "http://latelier.westus.cloudapp.azure.com:9094";

  // Profile User
  /* Create*/
  static String Url_create_user_profile(String idUser) {
    return ipProfile + "/user/" + idUser + "/profileUsers";
  }

  /* Chat*/
  static String Url_chat_user_profile(String idProfileUser) {
    return ipProfile +
        "/questionChats/profileUser/" +
        idProfileUser +
        "/chatPublic";
  }

  /* GET, PUT, DELETE*/
  static String Url_user_profile_by_id =
      "http://" + ipProfile + "/profileUsers/";
  /* GET, POST*/
  static String Url_user_profile = "http://" + ipProfile + "/profileUsers";

  // Diagnosis Profile User
  /* PUT*/
  static String Url_user_profile_diagnosis(
      String idProfile, String idDiagnosis) {
    return "http://" +
        ipProfile +
        "/profileUsers/" +
        idProfile +
        "/diagnostics/" +
        idDiagnosis;
  }

  // Diagnosis Chat
  /* Post*/
  static String Url_chat_diagnosis(int idDiagnosis) {
    return "http://" +
        ipProfile +
        "/questionChats/diagnostic/" +
        idDiagnosis.toString() +
        "/chatPublic";
  }

  /// Category Service
  /* Get All*/
  static Uri Url_all_category() {
    return Uri.parse(ipProduct + "/api/v1/category");
  }

  /// Product Service
  /* Get All*/
  static Uri Url_all_products() {
    return Uri.parse(ipProduct + "/api/v1/products");
  }
}
