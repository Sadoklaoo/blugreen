// ignore_for_file: file_names, import_of_legacy_library_into_null_safe



import 'package:intl/intl.dart';

mixin Utils {
  static String convertDateFromString(
      String dateToConvert, String formatString) {
    DateTime convertedDate = DateTime.parse(dateToConvert);
    var formatter = DateFormat(formatString);
    return formatter.format(convertedDate);
  }


}
