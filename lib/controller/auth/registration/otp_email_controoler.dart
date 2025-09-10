import 'dart:async';

import 'package:qrpay/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/services/api_services.dart';

import 'kyc_form_controller.dart';

class EmailOtpController extends GetxController {
  final basicDataController = Get.put(BasicDataController());
  final emailOtpInputController = TextEditingController();

  bool hasError = false;
  RxString currentText = "".obs;

  changeCurrentText(value) {
    currentText.value = value;
  }

  @override
  void dispose() {
    timer?.cancel();
    emailOtpInputController.dispose();
    super.dispose();
  }

  @override
  void onInit() {
    // connectivityController.getConnectivity();
    _fetchOtpExpirationTime();
    super.onInit();
  }

  Future<void> _fetchOtpExpirationTime() async {
    try {
      final appSettings = await ApiServices.appSettingsApi();
      if (appSettings != null) {
        final otpExpSeconds = appSettings.data.appSettings.user.basicSettings.otpExpSeconds;
        print("this is the otpEXP $otpExpSeconds");
        secondsRemaining.value = otpExpSeconds - 1;
        timerInit();
      } else {
        // Fallback to default if API fails
        secondsRemaining.value = 59;
        timerInit();
      }
    } catch (e) {
      // Fallback to default if error occurs
      secondsRemaining.value = 59;
      timerInit();
    }
  }

  final _isVerifyCode = false.obs;

  bool get isVerifyCode => _isVerifyCode.value;


//timer widget
  timerInit() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsRemaining.value != 0) {
        secondsRemaining.value--;
      } else {
        enableResend.value = true;
      }
    });
  }

  RxInt secondsRemaining = 0.obs;
  RxInt minuteRemaining = 00.obs;
  RxBool enableResend = false.obs;
  Timer? timer;

  resendCode() async {
    enableResend.value = false;
    await _fetchOtpExpirationTime();
  }

  void onPressedSigninOtpSubmit() {
    Get.toNamed(Routes.kycFromScreen);
  }
}
