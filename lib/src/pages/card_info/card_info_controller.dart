import 'package:bluegreen/src/models/card_type.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardInfoController extends GetxController {
  RxString cardNumber = '0000 0000 0000 0000'.obs;

  RxString cardHolderName = 'Flan Foulent'.obs;
  RxString email = 'Flan.foulen@flen.com'.obs;
  RxString cvvCode = '442'.obs;
  late DateTime now;
  RxString dropdownYearValue = '2022'.obs;
  RxString dropdownMonthValue = '01'.obs;
  // ignore: non_constant_identifier_names
  List<String> Allmonths = [
    '01',
    '02',
    '03',
    '04',
    '05',
    '06',
    '07',
    '08',
    '09',
    '10',
    '11',
    '12'
  ];

  List<String> allYears = [
    '2021',
    '2022',
    '2023',
    '2024',
    '2025',
    '2026',
    '2027',
    '2028',
    '2029',
    '2030',
    '2031',
    '2032'
  ];

  final formKey = GlobalKey<FormState>();
  TextEditingController number = TextEditingController();
  TextEditingController nameController = TextEditingController();
  var paymentCard = PaymentCard();
  var autoValidateMode = AutovalidateMode.disabled;

  @override
  void onInit() {
    super.onInit();
    now = DateTime.now();

    paymentCard.type = CardType.others;
  }

  List<String> getYearsList() {
    now = DateTime.now();
    return List<String>.generate(
        30, (counter) => (now.year + counter).toString());
  }

  void validateInputs(context) {
    final FormState form = formKey.currentState!;
    if (!form.validate()) {
      showInSnackBar(
          'Please fix the errors in red before submitting.', context);
    } else {
      form.save();
      // Encrypt and send send payment details to payment gateway
      showInSnackBar('Payment card is valid', context);
    }
  }

  void showInSnackBar(String value, context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(value),
      duration: const Duration(seconds: 3),
    ));
  }
}
