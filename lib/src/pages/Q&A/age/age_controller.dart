// ignore_for_file: non_constant_identifier_names

import 'package:get/get.dart';
import 'package:quiver/time.dart';

class AgeController extends GetxController {
  late DateTime now;
  late RxString dropdowndayValue = '1'.obs;
  late RxString dropdownMonthValue = 'Janvier'.obs;
  late RxString dropdownYearValue = '1970'.obs;
  List<String> Allmonths = [
    'Janvier',
    'Fevrier',
    'Mars',
    'Avril',
    'Mai',
    'Juin',
    'Juillet',
    'Aout',
    'Septembre',
    'Octobre',
    'Novembre',
    'Decembre',
  ];
  List<String> months = [];
  List<String> years = [];
  List<String> days = [];

  @override
  void onInit() {
    super.onInit();
    now = DateTime.now();
    years = getYearsList(now.year);
    months = getCurrentMonthsList(now.month);
    days = getDaysList(now.year, now.month);
    dropdowndayValue.value = now.day.toString();
    dropdownMonthValue.value = months[now.month - 1];
    dropdownYearValue.value = now.year.toString();
  }

  List<String> getYearsList(int currentYear) {
    return List<String>.generate(
        122, (counter) => (currentYear - counter).toString());
  }

  List<String> getCurrentMonthsList(int month) {
    return Allmonths.sublist(0, month);
  }

  List<String> getCurrentDaysList(int today) {
    return List<String>.generate(today, (counter) => (counter + 1).toString());
  }

  // List<String> getMonthsList() {
  //   return List<String>.generate(12, (counter) => dateUtil.month(counter));
  // }

  List<String> getDaysList(int year, int month) {
    return List<String>.generate(
        daysInMonth(year, month), (counter) => (counter + 1).toString());
  }

  yearListener(newValue) {
    int year = int.parse(newValue);
    // get selected month index
    int selectedMonth = months.indexOf(dropdownMonthValue.value.toString()) + 1;
    // get selected day index
    int selectedDay = int.parse(dropdowndayValue.value);

    // Case 29 Feb in case to change year where theres 28 Feb
    if ((selectedDay == 29) && (selectedMonth == 2)) {
      //Fill days list for this months
      days = getDaysList(year, selectedMonth);
      //set last day selected instead of 29
      dropdowndayValue.value = days[days.length - 1];
    }

    //In case it's the current year
    if (year == now.year) {
      //new month list
      months = getCurrentMonthsList(now.month);

      //if selected month is greater or equal than the current month then it will select the current month
      if (selectedMonth >= now.month) {
        dropdownMonthValue.value = months[now.month - 1];

        // new days list
        days = getCurrentDaysList(now.day);
        if (selectedDay > now.day) {
          dropdowndayValue.value = now.day.toString();
        }
      } else {
        //set month's days
        days = getDaysList(year, selectedMonth);
      }
    } else {
      //set all months
      months = Allmonths;
      //set month's days
      days = getDaysList(year, selectedMonth);
    }

    dropdownYearValue.value = newValue.toString();
  }

  monthListener(newValue) {
    List<String> listDays;

    // get month index
    int newMonth = months.indexOf(newValue.toString()) + 1;
    // get selected year and parse it
    int yy = int.parse(dropdownYearValue.value.toString());

    // get selected day and parse it
    int dd = int.parse(dropdowndayValue.value.toString());

    if ((yy == now.year) && (newMonth == now.month)) {
      //get new days values
      listDays = getCurrentDaysList(now.day);

      //set new days values
      days = listDays;

      // if 31 is selected and you change the month which
      // has 30 days or less the last day of the new month will be selected
      if (listDays.length < dd) {
        dropdowndayValue.value = listDays.length.toString();
      }
    } else {
      //get days count
      listDays = getDaysList(yy, newMonth);

      // if 31 is selected and you change the month which
      // has 30 days or less the last day of the new month will be selected
      if (listDays.length < dd) {
        dropdowndayValue.value = listDays.length.toString();
        days = getDaysList(yy, newMonth);
      } else {
        days = getDaysList(yy, newMonth);
      }
    }

// update moonth value
    dropdownMonthValue.value = newValue.toString();
  }
}
