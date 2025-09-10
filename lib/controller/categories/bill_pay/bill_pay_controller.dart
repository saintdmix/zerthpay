import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_success_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/select_data_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/select_tv_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/tv_info_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_info_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/verfy_tv_model.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/bll_response.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/ngn_bll_model.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/verifyMeterModel.dart';
import 'package:qrpay/controller/wallets/wallets_controller.dart';
import 'package:qrpay/routes/routes.dart';

import '../../../backend/model/categories/bill_pay_model/bill_pay_model.dart';
import '../../../backend/model/categories/ngn_bll_model/billCountryModel.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/model/wallets/wallets_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../backend/services/safehaven/safehaven_servce.dart';
import '../../../backend/utils/logger.dart';
import '../../../merchantlib/utils/strings.dart';
import '../../../widgets/others/congratulation_widget.dart';

final log = logger(BillPayController);

class BillPayController extends GetxController {
  RxString billMethodselected = "".obs;
  RxString billBundleselected = "".obs;
  RxString billTypeSelected = "".obs;
  RxString selectedBillMonths = "".obs;
  RxString cardSucess = "".obs;
  RxString cardName = "".obs;
  RxString type = "".obs;
  RxString serv = "".obs;
  RxString code = "".obs;
  List<BillType> billList = [];
  List<String> billMonthsList = [];

  final billNumberController = TextEditingController();
  final meterNumberController = TextEditingController();
  final cardNumberController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final amountController = TextEditingController();
  final walletsController = Get.find<WalletsController>();

  RxDouble fee = 0.0.obs;
  RxDouble limitMin = 0.0.obs;
  RxDouble limitMax = 0.0.obs;
  RxDouble automaticMin = 0.0.obs;
  RxDouble automaticMax = 0.0.obs;
  RxDouble automaticLimitMin = 0.0.obs;
  RxDouble automaticLimitMax = 0.0.obs;
  RxDouble manualLimitMin = 0.0.obs;
  RxDouble manualLimitMax = 0.0.obs;
  RxDouble percentCharge = 0.0.obs;
  RxDouble automaticCharge = 0.0.obs;
  RxDouble fixedCharge = 0.0.obs;
  RxDouble rate = 0.0.obs;
  RxDouble automaticRate = 0.0.obs;
  RxDouble totalFee = 0.0.obs;
  RxDouble exchangeRate = 0.0.obs;
  RxDouble automaticTotalFee = 0.0.obs;
  RxString baseCurrency = "".obs;
  RxString automaticSelectedCurrency = "".obs;
  RxBool isAutomatic = false.obs;

  Rxn<MainUserWallet> selectMainWallet = Rxn<MainUserWallet>();
  List<MainUserWallet> walletsList = [];

  BillPayController({MainUserWallet? mainUserWallet})
      : selectMainWallet = mainUserWallet != null
            ? Rxn<MainUserWallet>(mainUserWallet)
            : Rxn<MainUserWallet>();

  factory BillPayController.setWithWallet(
      {required MainUserWallet mainUserWallet}) {
    return BillPayController(mainUserWallet: mainUserWallet);
  }


  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  final isInsertLoading = false.obs;

  bool get isInsertLoadin => isInsertLoading.value;

  final _isVerifyLoading = false.obs;
  bool get isVerifyLoading => _isVerifyLoading.value;

  NgnBillPayInfoModel? ngnBillPayInfoData;

  VerifyMeterModel? verifyMeterModel;

  BillCountryModel? billCountryModelData;

  late BillPayInfoModel _billPayInfoData;

  BillPayInfoModel get billPayInfoData => _billPayInfoData;

  DataInfoModel _dataInfoModel = DataInfoModel();
  DataInfoModel get dataInfoModel => _dataInfoModel;

  SelectDataModel? selectDataModel;

  TVInfoModel _tvInfoModel = TVInfoModel();
  TVInfoModel get tvInfoModel => _tvInfoModel;

  SelectTvModel? selectTvData;

  VerifiedTvModel? verifiedTvModel;

  late DataSuccessModel _dataSuccessModel;
  DataSuccessModel get dataSuccessModel => _dataSuccessModel;

  late BillResponseModel _billResponseModel;

  BillResponseModel get billResponseModel => _billResponseModel;

  late CommonSuccessModel _successDatya;

  CommonSuccessModel get successDatya => _successDatya;

  List<MainUserWallet>? get userWallets {
    return walletsController.walletsInfoModel.data?.userWallets;
  }

  // --------------------------- Api function ----------------------------------
  // get bill pay data function
  Future<BillPayInfoModel> getBillPayInfoData() async {
    _isLoading.value = true;
    update();

    try {
      final value = await ApiServices.billPayInfoAPi();

      if (value != null) {
        _billPayInfoData = value;
        var data = _billPayInfoData.data;
        baseCurrency.value = data.baseCurr;
        limitMin.value = data.billPayCharge.minLimit;
        limitMax.value = data.billPayCharge.maxLimit;
        automaticMin.value = data.billTypes.first.minLocalTransactionAmount;
        automaticMax.value = data.billTypes.first.maxLocalTransactionAmount;
        automaticLimitMin.value =
            data.billTypes.first.minLocalTransactionAmount;
        automaticLimitMax.value =
            data.billTypes.first.maxLocalTransactionAmount;
        percentCharge.value = data.billPayCharge.percentCharge;
        fixedCharge.value = data.billPayCharge.fixedCharge;
        rate.value = data.baseCurrRate;
        automaticRate.value = data.billTypes.first.receiverCurrencyRate;
        automaticSelectedCurrency.value =
            data.billTypes.first.receiverCurrencyCode;

        // Get wallet information
        selectMainWallet.value =
            walletsController.walletsInfoModel.data?.userWallets.first;
        for (var element
            in walletsController.walletsInfoModel.data!.userWallets) {
          walletsList.add(
            MainUserWallet(
              balance: element.balance,
              currency: element.currency,
              status: element.status,
            ),
          );
        }
        if (data.billTypes.first.itemType == "AUTOMATIC") {
          isAutomatic.value = true;
        } else {
          isAutomatic.value = false;
        }

        billMethodselected.value = data.billTypes.first.name!;

        for (var element in data.billTypes) {
          billList.add(
            BillType(
              id: element.id,
              name: element.name,
              countryCode: element.countryCode,
              countryName: element.countryName,
              type: element.type,
              serviceType: element.serviceType,
              minLocalTransactionAmount: element.minLocalTransactionAmount,
              maxLocalTransactionAmount: element.maxLocalTransactionAmount,
              localTransactionFee: element.localTransactionFee,
              localTransactionFeeCurrencyCode:
                  element.localTransactionFeeCurrencyCode,
              localTransactionFeePercentage:
                  element.localTransactionFeePercentage,
              denominationType: element.denominationType,
              itemType: element.itemType,
              slug: element.slug,
              receiverCurrencyRate: element.receiverCurrencyRate,
              receiverCurrencyCode: element.receiverCurrencyCode,
            ),
          );
        }
        selectedBillMonths.value =
            _billPayInfoData.data.billMonths.first.fieldName;
        for (var element in _billPayInfoData.data.billMonths) {
          billMonthsList.add(element.fieldName);
        }

        automaticCharge.value = data.billTypes.first.localTransactionFee!;
        // Rate & currency get
        getExchangeRate(r: data.billTypes.first.receiverCurrencyRate);
        if (data.billTypes.first.itemType == "AUTOMATIC") {
          isAutomatic.value = true;
          exchangeRateUpdate();
          getAutomaticFee();
        } else {
          isAutomatic.value = false;
          getFee(rate: rate.value);
        }
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return _billPayInfoData;
  }

  Future<BillPayInfoModel> updateBillPayInfoData() async {
    _isLoading.value = true;
    update();

    try {
      final value = await ApiServices.billPayInfoAPi();

      if (value != null) {
        _billPayInfoData = value;
        var data = _billPayInfoData.data;
        baseCurrency.value = data.baseCurr;
        limitMin.value = data.billPayCharge.minLimit;
        limitMax.value = data.billPayCharge.maxLimit;
        automaticMin.value = data.billTypes.first.minLocalTransactionAmount;
        automaticMax.value = data.billTypes.first.maxLocalTransactionAmount;
        automaticLimitMin.value =
            data.billTypes.first.minLocalTransactionAmount;
        automaticLimitMax.value =
            data.billTypes.first.maxLocalTransactionAmount;
        percentCharge.value = data.billPayCharge.percentCharge;
        fixedCharge.value = data.billPayCharge.fixedCharge;
        rate.value = data.baseCurrRate;
        automaticRate.value = data.billTypes.first.receiverCurrencyRate;
        automaticSelectedCurrency.value =
            data.billTypes.first.receiverCurrencyCode;

        // Get wallet information
        selectMainWallet.value =
            walletsController.walletsInfoModel.data?.userWallets.first;
        for (var element
            in walletsController.walletsInfoModel.data!.userWallets) {
          walletsList.add(
            MainUserWallet(
              balance: element.balance,
              currency: element.currency,
              status: element.status,
            ),
          );
        }
        if (data.billTypes.first.itemType == "AUTOMATIC") {
          isAutomatic.value = true;
        } else {
          isAutomatic.value = false;
        }

        billMethodselected.value = data.billTypes.first.name!;

        for (var element in data.billTypes) {
          billList.add(
            BillType(
              id: element.id,
              name: element.name,
              countryCode: element.countryCode,
              countryName: element.countryName,
              type: element.type,
              serviceType: element.serviceType,
              minLocalTransactionAmount: element.minLocalTransactionAmount,
              maxLocalTransactionAmount: element.maxLocalTransactionAmount,
              localTransactionFee: element.localTransactionFee,
              localTransactionFeeCurrencyCode:
                  element.localTransactionFeeCurrencyCode,
              localTransactionFeePercentage:
                  element.localTransactionFeePercentage,
              denominationType: element.denominationType,
              itemType: element.itemType,
              slug: element.slug,
              receiverCurrencyRate: element.receiverCurrencyRate,
              receiverCurrencyCode: element.receiverCurrencyCode,
            ),
          );
        }
        selectedBillMonths.value =
            _billPayInfoData.data.billMonths.first.fieldName;
        for (var element in _billPayInfoData.data.billMonths) {
          billMonthsList.add(element.fieldName);
        }

        automaticCharge.value = data.billTypes.first.localTransactionFee!;
        // Rate & currency get
        getExchangeRate(r: data.billTypes.first.receiverCurrencyRate);
        if (data.billTypes.first.itemType == "AUTOMATIC") {
          isAutomatic.value = true;
          exchangeRateUpdate();
          getAutomaticFee();
        } else {
          isAutomatic.value = false;
          getFee(rate: rate.value);
        }
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return _billPayInfoData;
  }

  Future<DataInfoModel?> updateNgnDataInfoData() async {
    _isLoading.value = true;
    update();

    try {
      final value = await SafehavenServices.ngnAllDataAPi();

      if (value != null) {
        _dataInfoModel = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return dataInfoModel;
  }

  Future<SelectDataModel?> selectNgnData() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'serviceCategoryId': serv.value,
    };

    try {
      final value = await SafehavenServices.ngnSelectDataAPi(inputBody);

      if (value != null) {
        selectDataModel = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return selectDataModel;
  }

  Future<DataSuccessModel> payNgnData() async {
    isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'bundleCode': code.value,
      'amount': amountController.text,
      'phoneNumber': phoneNumberController.text,
      'serviceCategoryId': serv.value,
    };

    try {
      final value = await SafehavenServices.ngnDataPayAPi(inputBody);

      if (value != null) {
        _dataSuccessModel = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    isInsertLoading.value = false;
    update();
    return _dataSuccessModel;
  }

  Future<TVInfoModel?> updateNgnTVInfoData() async {
    _isLoading.value = true;
    update();

    try {
      final value = await SafehavenServices.ngnTVInfoAPi();

      if (value != null) {
        _tvInfoModel = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return _tvInfoModel;
  }

  Future<SelectTvModel?> selectNgnTv() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'serviceCategoryId': serv.value,
    };

    try {
      final value = await SafehavenServices.ngnSelectTvAPi(inputBody);

      if (value != null) {
        selectTvData = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return selectTvData;
  }

  Future<VerifiedTvModel?> verfyNgnTVInfo() async {
    _isVerifyLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'serviceCategoryId': serv.value,
      'cardNumber': cardNumberController.text,
    };

    try {
      final value = await SafehavenServices.ngnVerifyTVAPi(inputBody);

      if (value != null) {
        verifiedTvModel = value;
        _isVerifyLoading.value = false;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isVerifyLoading.value = false;
    update();
    return verifiedTvModel;
  }

  Future<CommonSuccessModel> payNgnTV() async {
    isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'bundleCode': code.value,
      'amount': amountController.text,
      'cardNumber': cardNumberController.text,
      'serviceCategoryId': serv.value,
    };

    try {
      final value = await SafehavenServices.ngnTVPayAPi(inputBody);

      if (value != null) {
        _successDatya = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    isInsertLoading.value = false;
    update();
    return _successDatya;
  }

  Future<NgnBillPayInfoModel?> updateNgnBillPayInfoData() async {
    _isLoading.value = true;
    update();

    try {
      final value = await SafehavenServices.ngnBillPayInfoAPi();

      if (value != null) {
        ngnBillPayInfoData = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return ngnBillPayInfoData;
  }

  Future<BillCountryModel?> getBillCountryModelData() async {
    _isLoading.value = true;
    update();

    try {
      final value = await SafehavenServices.billCountryApi();

      if (value != null) {
        billCountryModelData = value;
        update();
      }
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return billCountryModelData;
  }

  Future<VerifyMeterModel?> verifyMeterApiProcess(
    BuildContext context,
  ) async {
    _isVerifyLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'serviceCategoryId': serv.value,
      'meterNumber': meterNumberController.text,
    };
    // calling login api from api service
    await SafehavenServices.ngnVerifyMeterApi(body: inputBody).then((value) {
      verifyMeterModel = value!;
      _isVerifyLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });
    _isVerifyLoading.value = false;
    update();
    return verifyMeterModel;
  }

  Future<BillResponseModel> ngnBillPayApiProcess({
    required BuildContext context,
    required String amount,
    required String billNumber,
  }) async {
    isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'vendType': 'PREPAID',
      'bill_number': billNumber,
      'amount': amount,
      'bill_month': selectedBillMonths.value,
      'meterNumber': meterNumberController.text,
      'serviceCategoryId': serv.value,
    };
    // calling login api from api service
    await SafehavenServices.ngnBillPayApi(body: inputBody).then((value) {
      _billResponseModel = value!;
      isInsertLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    isInsertLoading.value = false;
    update();
    return _billResponseModel;
  }

  // Login process function
  Future<CommonSuccessModel> billPayApiProcess({
    required String type,
    required String amount,
    required String billNumber,
    required String pin,
  }) async {
    isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'bill_type': type,
      'bill_number': billNumber,
      'amount': amount,
      'bill_month': selectedBillMonths.value,
      'biller_item_type': 'AUTOMATIC',
      'currency': selectMainWallet.value!.currency.code,
      'pin': pin,
    };
    // calling login api from api service
    await ApiServices.billPayConfirmedApi(body: inputBody).then((value) {
      _successDatya = value!;
      isInsertLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    isInsertLoading.value = false;
    update();
    return _successDatya;
  }

  void gotoBillPreview(BuildContext context) {
    Get.toNamed(Routes.billPayPreviewScreen);
  }

  String? getType(String value) {
    for (var element in billPayInfoData.data.billTypes) {
      if (element.name == value) {
        return element.id.toString();
      }
    }
    return null;
  }

  RxDouble getFee({required double rate}) {
    double value = fixedCharge.value * rate;

    _updateLimit(value);
    value = value +
        (double.parse(
                amountController.text.isEmpty ? '0.0' : amountController.text) *
            (percentCharge.value / 100));

    if (amountController.text.isEmpty) {
      totalFee.value = 0.0;
    } else {
      totalFee.value = value;
    }

    debugPrint(totalFee.value.toStringAsPrecision(2));
    return totalFee;
  }

  RxDouble getAutomaticFee() {
    double value = fixedCharge.value * selectMainWallet.value!.currency.rate;

    _updateLimit(value);
    value = value +
        (double.parse(
                amountController.text.isEmpty ? '0.0' : amountController.text) *
            (percentCharge.value / 100));

    if (amountController.text.isEmpty) {
      automaticTotalFee.value = 0.0;
    } else {
      automaticTotalFee.value = value;
    }

    debugPrint(automaticTotalFee.value.toStringAsPrecision(2));
    return automaticTotalFee;
  }

  RxDouble getExchangeRate({required double r}) {
    double value = rate.value / r;
    if (value == 0.0) {
      exchangeRate.value = 0.0;
    } else {
      exchangeRate.value = value;
    }
    return exchangeRate;
  }

  void _updateLimit(double value) {
    if (!isAutomatic.value) {
      manualLimitMin.value = limitMin.value * value;
      manualLimitMax.value = limitMax.value * value;
    }
  }

  exchangeRateUpdate() {
    exchangeRate.value =
        automaticRate.value / selectMainWallet.value!.currency.rate;
    automaticLimitMin.value = automaticMin.value / exchangeRate.value;
    automaticLimitMax.value = automaticMax.value / exchangeRate.value;
  }
}
