import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/init_va_model.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
import 'package:qrpay/backend/services/safehaven/safehaven_servce.dart';

import '../../../routes/routes.dart';

class VirtualAccountController extends GetxController {
  final otpController = TextEditingController();
  final regTextController = TextEditingController();
  VirtualAccountModel? virtualAccountModel;
  InitVAModel? initVAModel;
  final isLoading = false.obs;

  bool corporate = false;

  void setCop(bool v) {
    corporate = v;
    update();
  }

  Future<VirtualAccountModel?> getVirtualAccountData() async {
    isLoading.value = true;
    update();
    try {
      final value = await SafehavenServices.virtualAccountApi();

      if (value != null) {
        virtualAccountModel = value;
        isLoading.value = false;
        update();
        return virtualAccountModel;
      }
    } catch (onError) {
      log.e(onError);
    }
    isLoading.value = false;
    update();
    return null;
  }

  Future<VirtualAccountModel?> createVirtualAccount() async {
    isLoading.value = true;
    update();
    Map<String, dynamic> payload = {
      "companyRegistrationNumber": regTextController.text ?? '',
      // "otp": otpController.text,
      //"account_type" : type,
    };
    try {
      final value = await SafehavenServices.createVirtualAccountApi(
          corporate == true ? payload : {});

      if (value != null) {
        isLoading.value = false;
        getVirtualAccountData();
        update();

        update();
        return virtualAccountModel;
      }
    } catch (onError) {
      log.e(onError);
      update();
    }
    isLoading.value = false;
    update();
    return null;
  }

  Future<InitVAModel?> initiateVirtualAccount() async {
    isLoading.value = true;
    update();
    Map<String, dynamic> payload = {
      "account_currency": "NGN",
    };
    try {
      final value = await SafehavenServices.initiateVirtualAccountApi(payload);

      if (value != null) {
        initVAModel = value;
        isLoading.value = false;
        Get.toNamed(Routes.vaKycScreen);
        update();
        return initVAModel;
      }
    } catch (onError) {
      log.e(onError);
      update();
    }
    isLoading.value = false;
    update();
    return null;
  }
}
