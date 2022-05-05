// ignore_for_file: unused_field

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final GlobalKey<FormState> otpKey = GlobalKey<FormState>();

  var isResendAgain = false;
  var isVerified = false;
  var isLoading = false;

  var code = '';

  late Timer _timer;
  var start = 90;
  var currentIndex = 0;

  void resend() {
    isResendAgain = true;
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (timer) {
      if (start == 0) {
        start = 90;
        isResendAgain = false;
        timer.cancel();
      } else {
        start--;
      }
    });
  }

  verify() {
    isLoading = true;
    const oneSec = Duration(milliseconds: 2000);
    _timer = Timer.periodic(oneSec, (timer) {
      isLoading = false;
      isVerified = true;
    });
  }

  @override
  void onInit() {
    super.onInit();
    Timer.periodic(const Duration(seconds: 5), (timer) {
      currentIndex++;

      if (currentIndex == 3) {
        currentIndex = 0;
      }
    });
  }
}
