// // import 'dart:convert';

// // import 'package:http/http.dart' as http;
// // import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_success_model.dart';
// // import 'package:qrpay/backend/model/categories/bill_pay_model/data/select_data_model.dart';
// // import 'package:qrpay/backend/model/categories/bill_pay_model/tv/select_tv_model.dart';
// // import 'package:qrpay/backend/model/categories/bill_pay_model/tv/tv_info_model.dart';
// // import 'package:qrpay/backend/model/categories/bill_pay_model/bill_pay_model.dart';
// // import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_info_model.dart';
// // import 'package:qrpay/backend/model/categories/bill_pay_model/tv/verfy_tv_model.dart';
// // import 'package:qrpay/backend/model/categories/deposit/add_money_flutter_wave_model.dart';
// // import 'package:qrpay/backend/model/categories/deposit/safehaven_web_model.dart';
// // import 'package:qrpay/backend/model/categories/ngn_bll_model/billCountryModel.dart';
// // import 'package:qrpay/backend/model/categories/ngn_bll_model/bll_response.dart';
// // import 'package:qrpay/backend/model/categories/ngn_bll_model/ngn_bll_model.dart';
// // import 'package:qrpay/backend/model/categories/send_money/banlst.dart';
// // import 'package:qrpay/backend/model/categories/send_money/validated_bank_user_model.dart';
// // import 'package:qrpay/backend/model/categories/topup/ngn_topup_model.dart';
// // import 'package:qrpay/backend/model/categories/topup/topup_info_model.dart';
// // import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/init_va_model.dart';
// // import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
// // import 'package:qrpay/backend/model/common/common_success_model.dart';
// // import 'package:qrpay/backend/model/wallets/wallets_model.dart';
// // import 'package:qrpay/backend/services/api_endpoint.dart';
// // import 'package:qrpay/backend/services/safehaven/safehaven_api_endpoint.dart';
// // import 'package:qrpay/backend/utils/api_method.dart';
// // import 'package:qrpay/backend/utils/logger.dart';

// // import '../../model/categories/ngn_bll_model/verifyMeterModel.dart';
// // import '../../model/categories/withdraw/withdraw_flutterwave_insert_model.dart';
// // import '../../utils/custom_snackbar.dart';

// // final log = logger(SafehavenServices);

// // class SafehavenServices {
// //   static var client = http.Client();

// //   //virtualAccount

// //   static Future<VirtualAccountModel?> virtualAccountApi() async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
// //           SafehavenApiEndpoint.ngnVirtualAccountUrl,
// //           code: 200,
// //           showResult: true);
// //       if (mapResponse != null) {
// //         VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(loginModel.message.success.first.toString());
// //         print("::::::::::DSF::::${mapResponse}");
// //         return vcModel;
// //       }
// //     } catch (e) {
// //       log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<InitVAModel?> initiateVirtualAccountApi(
// //       Map<String, dynamic> body) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
// //           SafehavenApiEndpoint.initiateNgnVirtualAccount, body,
// //           code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         InitVAModel vcModel = InitVAModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(loginModel.message.success.first.toString());
// //         print("::::::::::DSF::::${mapResponse}");
// //         return vcModel;
// //       }
// //     } catch (e) {
// //       log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<VirtualAccountModel?> createVirtualAccountApi(
// //       Map<String, dynamic> body) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
// //           SafehavenApiEndpoint.createNgnVirtualAccountUrl, body,
// //           code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(loginModel.message.success.first.toString());
// //         print("::::::::::DSF::::${mapResponse}");
// //         return vcModel;
// //       }
// //     } catch (e) {
// //       log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<BillCountryModel?> billCountryApi() async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
// //         SafehavenApiEndpoint.billPayCountryURL,
// //         code: 200,
// //       );
// //       if (mapResponse != null) {
// //         BillCountryModel countryModel = BillCountryModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(loginModel.message.success.first.toString());
// //         print("::::::::::DSF::::${mapResponse}");
// //         return countryModel;
// //       }
// //     } catch (e) {
// //       log.e('🐞🐞🐞 err from Country api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in BillCountryModel');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<NgnBillPayInfoModel?> ngnBillPayInfoAPi() async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billPayBillerURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .get(billPayInfoURL, showResult: false);
// //       if (mapResponse != null) {
// //         NgnBillPayInfoModel modelData =
// //             NgnBillPayInfoModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<SelectDataModel?> ngnSelectDataAPi(
// //       Map<String, dynamic> body) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billPayDataSelectURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .post(billPayInfoURL, body, code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         SelectDataModel modelData = SelectDataModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<CommonSuccessModel?> ngnTVPayAPi(
// //       Map<String, dynamic> body) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billPayTVURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .post(billPayInfoURL, body, code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<VerifiedTvModel?> ngnVerifyTVAPi(
// //       Map<String, dynamic> body) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billPayTVVerifyURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .post(billPayInfoURL, body, code: 200, showResult: false);
// //       if (mapResponse != null) {
// //         VerifiedTvModel modelData = VerifiedTvModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<SelectTvModel?> ngnSelectTvAPi(
// //       Map<String, dynamic> body) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billPayTvSelectURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .post(billPayInfoURL, body, code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         SelectTvModel modelData = SelectTvModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<DataSuccessModel?> ngnDataPayAPi(
// //       Map<String, dynamic> body) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billPayDataURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .post(billPayInfoURL, body, code: 200, showResult: false);
// //       if (mapResponse != null) {
// //         DataSuccessModel modelData = DataSuccessModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<DataInfoModel?> ngnAllDataAPi() async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billAllDataInfoURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .get(billPayInfoURL, showResult: false);
// //       if (mapResponse != null) {
// //         DataInfoModel modelData = DataInfoModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<TVInfoModel?> ngnTVInfoAPi() async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       final billPayInfoURL = SafehavenApiEndpoint.billPayTVInfoURL;
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .get(billPayInfoURL, showResult: false);
// //       if (mapResponse != null) {
// //         TVInfoModel modelData = TVInfoModel.fromJson(mapResponse);
// //         print("::::::::::DSF::::${mapResponse}");
// //         return modelData;
// //       }
// //     } catch (e) {
// //       print("::::::::::DSF::::${mapResponse}");
// //       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
// //       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<VerifyMeterModel?> ngnVerifyMeterApi(
// //       {required Map<String, dynamic> body}) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .post(SafehavenApiEndpoint.billPayVerifyMeterURL, body, code: 200);
// //       if (mapResponse != null) {
// //         VerifyMeterModel modelData = VerifyMeterModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(modelData.message.success.first.toString());
// //         return modelData;
// //       }
// //     } catch (e) {
// //       log.e('err from verifyMeter api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<BillResponseModel?> ngnBillPayApi(
// //       {required Map<String, dynamic> body}) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
// //           SafehavenApiEndpoint.billPayElectricURL, body,
// //           code: 200, showResult: false);
// //       if (mapResponse != null) {
// //         BillResponseModel modelData = BillResponseModel.fromJson(mapResponse);

// //         return modelData;
// //       }
// //     } catch (e) {
// //       log.e('err from electrc pay api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<TopupNgnInfoModel?> ngnTopupInfoApi() async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .get(SafehavenApiEndpoint.topupInfoURL, code: 200, showResult: false);
// //       if (mapResponse != null) {
// //         TopupNgnInfoModel modelData = TopupNgnInfoModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(modelData.message.success.first.toString());
// //         return modelData;
// //       }
// //     } catch (e) {
// //       log.e('err from top up api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<CommonSuccessModel?> ngnTopupConfirmedApi(
// //       {required Map<String, dynamic> body}) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //           .post(SafehavenApiEndpoint.topupConfirmedURL, body, code: 200);
// //       if (mapResponse != null) {
// //         CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(modelData.message.success.first.toString());
// //         return modelData;
// //       }
// //     } catch (e) {
// //       log.e('err from top up api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<SafeHavenDataModel?> depostInsertSafeHavenApi(
// //       {required Map<String, dynamic> body}) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: false).post(
// //           SafehavenApiEndpoint.addMoneyInsertURL, body,
// //           code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         SafeHavenDataModel sendMoneySafehavenInsertModel =
// //             SafeHavenDataModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(
// //         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
// //         return sendMoneySafehavenInsertModel;
// //       }
// //     } catch (e) {
// //       log.e('err from send money flutter wave api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<BankListModel?> getBansSafeHavenApi() async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
// //           SafehavenApiEndpoint.sendMoneyBansURL,
// //           code: 200,
// //           showResult: true);
// //       if (mapResponse != null) {
// //         BankListModel bankListModel = BankListModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(
// //         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
// //         return bankListModel;
// //       }
// //     } catch (e) {
// //       log.e('err from get BankList api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<ValidatedBankUserModel?> confrmAccountSafeHavenApi(
// //       {required Map<String, dynamic> body}) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
// //           SafehavenApiEndpoint.sendMoneyeConfirmAccountURL, body,
// //           code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         ValidatedBankUserModel validatedBankUserModel =
// //             ValidatedBankUserModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(
// //         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
// //         return validatedBankUserModel;
// //       }
// //     } catch (e) {
// //       log.e('err from send money flutter wave api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<CommonSuccessModel?> sendMoneySafeHavenApi(
// //       {required Map<String, dynamic> body}) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
// //           SafehavenApiEndpoint.sendMoneyURL, body,
// //           code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         CommonSuccessModel sendMoneyCommonSuccessModel =
// //             CommonSuccessModel.fromJson(mapResponse);
// //         // CustomSnackBar.success(
// //         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
// //         return sendMoneyCommonSuccessModel;
// //       }
// //     } catch (e) {
// //       log.e('err from send money flutter wave api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }

// //   static Future<WithdrawFlutterWaveInsertModel?> withdrawSafeHavenApi(
// //       {required Map<String, dynamic> body}) async {
// //     Map<String, dynamic>? mapResponse;
// //     try {
// //       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
// //           SafehavenApiEndpoint.withdrawURL, body,
// //           code: 200, showResult: true);
// //       if (mapResponse != null) {
// //         WithdrawFlutterWaveInsertModel sendMoneyManualInsertModel =
// //             WithdrawFlutterWaveInsertModel.fromJson(mapResponse);
// //         // // CustomSnackBar.success(
// //         //     sendMoneyManualInsertModel.message.success.first.toString());
// //         return sendMoneyManualInsertModel;
// //       }
// //     } catch (e) {
// //       log.e('err from money out manual api service ==> $e');
// //       CustomSnackBar.error('Something went Wrong!');
// //       return null;
// //     }
// //     return null;
// //   }
// // }
// import 'dart:convert';

// import 'package:http/http.dart' as http;
// import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_success_model.dart';
// import 'package:qrpay/backend/model/categories/bill_pay_model/data/select_data_model.dart';
// import 'package:qrpay/backend/model/categories/bill_pay_model/tv/select_tv_model.dart';
// import 'package:qrpay/backend/model/categories/bill_pay_model/tv/tv_info_model.dart';
// import 'package:qrpay/backend/model/categories/bill_pay_model/bill_pay_model.dart';
// import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_info_model.dart';
// import 'package:qrpay/backend/model/categories/bill_pay_model/tv/verfy_tv_model.dart';
// import 'package:qrpay/backend/model/categories/deposit/add_money_flutter_wave_model.dart';
// import 'package:qrpay/backend/model/categories/deposit/safehaven_web_model.dart';
// import 'package:qrpay/backend/model/categories/ngn_bll_model/billCountryModel.dart';
// import 'package:qrpay/backend/model/categories/ngn_bll_model/bll_response.dart';
// import 'package:qrpay/backend/model/categories/ngn_bll_model/ngn_bll_model.dart';
// import 'package:qrpay/backend/model/categories/send_money/banlst.dart';
// import 'package:qrpay/backend/model/categories/send_money/validated_bank_user_model.dart';
// import 'package:qrpay/backend/model/categories/topup/ngn_topup_model.dart';
// import 'package:qrpay/backend/model/categories/topup/topup_info_model.dart';
// import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/init_va_model.dart';
// import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
// import 'package:qrpay/backend/model/common/common_success_model.dart';
// import 'package:qrpay/backend/model/wallets/wallets_model.dart';
// import 'package:qrpay/backend/services/api_endpoint.dart';
// import 'package:qrpay/backend/services/safehaven/safehaven_api_endpoint.dart';
// import 'package:qrpay/backend/utils/api_method.dart';
// import 'package:qrpay/backend/utils/logger.dart';

// import '../../model/categories/ngn_bll_model/verifyMeterModel.dart';
// import '../../model/categories/withdraw/withdraw_flutterwave_insert_model.dart';
// import '../../utils/custom_snackbar.dart';

// final log = logger(SafehavenServices);

// class SafehavenServices {
//   static var client = http.Client();

//   //virtualAccount

//   static Future<VirtualAccountModel?> virtualAccountApi() async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
//           SafehavenApiEndpoint.ngnVirtualAccountUrl,
//           code: 200,
//           showResult: true);
//       if (mapResponse != null) {
//         VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
//         // CustomSnackBar.success(loginModel.message.success.first.toString());
//         print("::::::::::DSF::::${mapResponse}");
//         return vcModel;
//       }
//     } catch (e) {
//       log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
//       return null;
//     }
//     return null;
//   }

//   static Future<InitVAModel?> initiateVirtualAccountApi(
//       Map<String, dynamic> body) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
//           SafehavenApiEndpoint.initiateNgnVirtualAccount, body,
//           code: 200, showResult: true);
//       if (mapResponse != null) {
//         InitVAModel vcModel = InitVAModel.fromJson(mapResponse);
//         // CustomSnackBar.success(loginModel.message.success.first.toString());
//         print("::::::::::DSF::::${mapResponse}");
//         return vcModel;
//       }
//     } catch (e) {
//       log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
//       return null;
//     }
//     return null;
//   }

//   static Future<VirtualAccountModel?> createVirtualAccountApi(
//       Map<String, dynamic> body) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
//           SafehavenApiEndpoint.createNgnVirtualAccountUrl, body,
//           code: 200, showResult: true);
//       if (mapResponse != null) {
//         VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
//         // CustomSnackBar.success(loginModel.message.success.first.toString());
//         print("::::::::::DSF::::${mapResponse}");
//         return vcModel;
//       }
//     } catch (e) {
//       log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
//       return null;
//     }
//     return null;
//   }

//   static Future<BillCountryModel?> billCountryApi() async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
//         SafehavenApiEndpoint.billPayCountryURL,
//         code: 200,
//       );
//       if (mapResponse != null) {
//         BillCountryModel countryModel = BillCountryModel.fromJson(mapResponse);
//         // CustomSnackBar.success(loginModel.message.success.first.toString());
//         print("::::::::::DSF::::${mapResponse}");
//         return countryModel;
//       }
//     } catch (e) {
//       log.e('🐞🐞🐞 err from Country api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in BillCountryModel');
//       return null;
//     }
//     return null;
//   }

//   static Future<NgnBillPayInfoModel?> ngnBillPayInfoAPi() async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billPayBillerURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .get(billPayInfoURL, showResult: false);
//       if (mapResponse != null) {
//         NgnBillPayInfoModel modelData =
//             NgnBillPayInfoModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<SelectDataModel?> ngnSelectDataAPi(
//       Map<String, dynamic> body) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billPayDataSelectURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .post(billPayInfoURL, body, code: 200, showResult: true);
//       if (mapResponse != null) {
//         SelectDataModel modelData = SelectDataModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<CommonSuccessModel?> ngnTVPayAPi(
//       Map<String, dynamic> body) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billPayTVURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .post(billPayInfoURL, body, code: 200, showResult: true);
//       if (mapResponse != null) {
//         CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<VerifiedTvModel?> ngnVerifyTVAPi(
//       Map<String, dynamic> body) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billPayTVVerifyURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .post(billPayInfoURL, body, code: 200, showResult: false);
//       if (mapResponse != null) {
//         VerifiedTvModel modelData = VerifiedTvModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<SelectTvModel?> ngnSelectTvAPi(
//       Map<String, dynamic> body) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billPayTvSelectURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .post(billPayInfoURL, body, code: 200, showResult: true);
//       if (mapResponse != null) {
//         SelectTvModel modelData = SelectTvModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<DataSuccessModel?> ngnDataPayAPi(
//       Map<String, dynamic> body) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billPayDataURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .post(billPayInfoURL, body, code: 200, showResult: false);
//       if (mapResponse != null) {
//         DataSuccessModel modelData = DataSuccessModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<DataInfoModel?> ngnAllDataAPi() async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billAllDataInfoURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .get(billPayInfoURL, showResult: false);
//       if (mapResponse != null) {
//         DataInfoModel modelData = DataInfoModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<TVInfoModel?> ngnTVInfoAPi() async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       final billPayInfoURL = SafehavenApiEndpoint.billPayTVInfoURL;
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .get(billPayInfoURL, showResult: false);
//       if (mapResponse != null) {
//         TVInfoModel modelData = TVInfoModel.fromJson(mapResponse);
//         print("::::::::::DSF::::${mapResponse}");
//         return modelData;
//       }
//     } catch (e) {
//       print("::::::::::DSF::::${mapResponse}");
//       log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
//       CustomSnackBar.error('Something went Wrong! in bill pay info Api');
//       return null;
//     }
//     return null;
//   }

//   static Future<VerifyMeterModel?> ngnVerifyMeterApi(
//       {required Map<String, dynamic> body}) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .post(SafehavenApiEndpoint.billPayVerifyMeterURL, body, code: 200);
//       if (mapResponse != null) {
//         VerifyMeterModel modelData = VerifyMeterModel.fromJson(mapResponse);
//         // CustomSnackBar.success(modelData.message.success.first.toString());
//         return modelData;
//       }
//     } catch (e) {
//       log.e('err from verifyMeter api service ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }

//   static Future<BillResponseModel?> ngnBillPayApi(
//       {required Map<String, dynamic> body}) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
//           SafehavenApiEndpoint.billPayElectricURL, body,
//           code: 200, showResult: false);
//       if (mapResponse != null) {
//         BillResponseModel modelData = BillResponseModel.fromJson(mapResponse);

//         return modelData;
//       }
//     } catch (e) {
//       log.e('err from electrc pay api serviceee ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }

//   // static Future<TopupNgnInfoModel?> ngnTopupInfoApi() async {
//   //   Map<String, dynamic>? mapResponse;
//   //   try {
//   //     mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//   //         .get(SafehavenApiEndpoint.topupInfoURL, code: 200, showResult: false);
//   //     if (mapResponse != null) {
//   //       TopupNgnInfoModel modelData = TopupNgnInfoModel.fromJson(mapResponse);
//   //       // CustomSnackBar.success(modelData.message.success.first.toString());
//   //       return modelData;
//   //     }
//   //   } catch (e) {
//   //     log.e('err from top up api servicee ==> $e');
//   //     CustomSnackBar.error('Something went Wrong!');
//   //     return null;
//   //   }
//   //   return null;
//   // }

// //   static Future<TopupNgnInfoModel?> ngnTopupInfoApi() async {
// //   Map<String, dynamic>? mapResponse;
// //   try {
// //     mapResponse = await ApiMethod(isBasic: false, isSafe: true)
// //         .get(SafehavenApiEndpoint.topupInfoURL, code: 200, showResult: false);

// //     if (mapResponse != null) {
// //       TopupNgnInfoModel modelData = TopupNgnInfoModel.fromJson(mapResponse);

// //       // Safe null check for message and success
// //       if (modelData.message?.success != null &&
// //           modelData.message!.success!.isNotEmpty) {
// //         // Optionally show success message
// //         // CustomSnackBar.success(modelData.message!.success!.first.toString());
// //       }

// //       return modelData;
// //     }
// //   } catch (e) {
// //     // More detailed error logging
// //     print('Error from top up api service: $e');
// //     print('Response data: $mapResponse');

// //     // Check if it's a parsing error
// //     if (e.toString().contains('type') && e.toString().contains('subtype')) {
// //       print('Type casting error - check model structure');
// //     }

// //     CustomSnackBar.error('Something went Wrong!');
// //     return null;
// //   }
// //   return null;
// // }

// static Future<TopupNgnInfoModel?> ngnTopupInfoApi() async {
//   try {
//     final response = await ApiMethod(isBasic: false, isSafe: true)
//         .get(SafehavenApiEndpoint.topupInfoURL, code: 200, showResult: false);

//     if (response != null) {
//       return TopupNgnInfoModel.fromJson(response);
//     }
//     return null;
//   } catch (e) {
//     log.e('err from top up api service ==> $e');
//     CustomSnackBar.error('Something went Wrong!');
//     return null;
//   }
// }

//   static Future<CommonSuccessModel?> ngnTopupConfirmedApi(
//       {required Map<String, dynamic> body}) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//           .post(SafehavenApiEndpoint.topupConfirmedURL, body, code: 200);
//       if (mapResponse != null) {
//         CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
//         // CustomSnackBar.success(modelData.message.success.first.toString());
//         return modelData;
//       }
//     } catch (e) {
//       log.e('err from top up api serviceeee ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }

//   static Future<SafeHavenDataModel?> depostInsertSafeHavenApi(
//       {required Map<String, dynamic> body}) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: false).post(
//           SafehavenApiEndpoint.addMoneyInsertURL, body,
//           code: 200, showResult: true);
//       if (mapResponse != null) {
//         SafeHavenDataModel sendMoneySafehavenInsertModel =
//             SafeHavenDataModel.fromJson(mapResponse);
//         // CustomSnackBar.success(
//         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
//         return sendMoneySafehavenInsertModel;
//       }
//     } catch (e) {
//       log.e('err from send money flutter wave api service ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }

//   static Future<BankListModel?> getBansSafeHavenApi() async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
//           SafehavenApiEndpoint.sendMoneyBansURL,
//           code: 200,
//           showResult: true);
//       if (mapResponse != null) {
//         BankListModel bankListModel = BankListModel.fromJson(mapResponse);
//         // CustomSnackBar.success(
//         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
//         return bankListModel;
//       }
//     } catch (e) {
//       log.e('err from get BankList api service ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }

//   static Future<ValidatedBankUserModel?> confrmAccountSafeHavenApi(
//       {required Map<String, dynamic> body}) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
//           SafehavenApiEndpoint.sendMoneyeConfirmAccountURL, body,
//           code: 200, showResult: true);
//       if (mapResponse != null) {
//         ValidatedBankUserModel validatedBankUserModel =
//             ValidatedBankUserModel.fromJson(mapResponse);
//         // CustomSnackBar.success(
//         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
//         return validatedBankUserModel;
//       }
//     } catch (e) {
//       log.e('err from send money flutter wave api service ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }

//   static Future<CommonSuccessModel?> sendMoneySafeHavenApi(
//       {required Map<String, dynamic> body}) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
//           SafehavenApiEndpoint.sendMoneyURL, body,
//           code: 200, showResult: true);
//       if (mapResponse != null) {
//         CommonSuccessModel sendMoneyCommonSuccessModel =
//             CommonSuccessModel.fromJson(mapResponse);
//         // CustomSnackBar.success(
//         //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
//         return sendMoneyCommonSuccessModel;
//       }
//     } catch (e) {
//       log.e('err from send money flutter wave api service ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }

//   static Future<WithdrawFlutterWaveInsertModel?> withdrawSafeHavenApi(
//       {required Map<String, dynamic> body}) async {
//     Map<String, dynamic>? mapResponse;
//     try {
//       mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
//           SafehavenApiEndpoint.withdrawURL, body,
//           code: 200, showResult: true);
//       if (mapResponse != null) {
//         WithdrawFlutterWaveInsertModel sendMoneyManualInsertModel =
//             WithdrawFlutterWaveInsertModel.fromJson(mapResponse);
//         // // CustomSnackBar.success(
//         //     sendMoneyManualInsertModel.message.success.first.toString());
//         return sendMoneyManualInsertModel;
//       }
//     } catch (e) {
//       log.e('err from money out manual api service ==> $e');
//       CustomSnackBar.error('Something went Wrong!');
//       return null;
//     }
//     return null;
//   }
// }

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_success_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/select_data_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/select_tv_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/tv_info_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/bill_pay_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_info_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/verfy_tv_model.dart';
import 'package:qrpay/backend/model/categories/deposit/add_money_flutter_wave_model.dart';
import 'package:qrpay/backend/model/categories/deposit/safehaven_web_model.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/billCountryModel.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/bll_response.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/ngn_bll_model.dart';
import 'package:qrpay/backend/model/categories/send_money/banlst.dart';
import 'package:qrpay/backend/model/categories/send_money/validated_bank_user_model.dart';
import 'package:qrpay/backend/model/categories/topup/ngn_topup_model.dart';
import 'package:qrpay/backend/model/categories/topup/topup_info_model.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/init_va_model.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
import 'package:qrpay/backend/model/common/common_success_model.dart';
import 'package:qrpay/backend/model/wallets/wallets_model.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/backend/services/safehaven/safehaven_api_endpoint.dart';
import 'package:qrpay/backend/utils/api_method.dart';
import 'package:qrpay/backend/utils/logger.dart';

import '../../model/categories/ngn_bll_model/verifyMeterModel.dart';
import '../../model/categories/withdraw/withdraw_flutterwave_insert_model.dart';
import '../../utils/custom_snackbar.dart';

final log = logger(SafehavenServices);

class SafehavenServices {
  static var client = http.Client();

  //virtualAccount

  static Future<VirtualAccountModel?> virtualAccountApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
          SafehavenApiEndpoint.ngnVirtualAccountUrl,
          code: 200,
          showResult: true);
      if (mapResponse != null) {
        VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
        // CustomSnackBar.success(loginModel.message.success.first.toString());
        print("::::::::::DSF::::$mapResponse");
        return vcModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
      return null;
    }
    return null;
  }

  static Future<InitVAModel?> initiateVirtualAccountApi(
      Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          SafehavenApiEndpoint.initiateNgnVirtualAccount, body,
          code: 200, showResult: true);
      if (mapResponse != null) {
        InitVAModel vcModel = InitVAModel.fromJson(mapResponse);
        // CustomSnackBar.success(loginModel.message.success.first.toString());
        print("::::::::::DSF::::$mapResponse");
        return vcModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
      return null;
    }
    return null;
  }

  static Future<VirtualAccountModel?> createVirtualAccountApi(
      Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          SafehavenApiEndpoint.createNgnVirtualAccountUrl, body,
          code: 200, showResult: true);
      if (mapResponse != null) {
        VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
        // CustomSnackBar.success(loginModel.message.success.first.toString());
        print("::::::::::DSF::::$mapResponse");
        return vcModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
      return null;
    }
    return null;
  }

  static Future<BillCountryModel?> billCountryApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
        SafehavenApiEndpoint.billPayCountryURL,
        code: 200,
      );
      if (mapResponse != null) {
        BillCountryModel countryModel = BillCountryModel.fromJson(mapResponse);
        // CustomSnackBar.success(loginModel.message.success.first.toString());
        print("::::::::::DSF::::$mapResponse");
        return countryModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from Country api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in BillCountryModel');
      return null;
    }
    return null;
  }

  static Future<NgnBillPayInfoModel?> ngnBillPayInfoAPi() async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayBillerURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .get(billPayInfoURL, showResult: false);
      if (mapResponse != null) {
        NgnBillPayInfoModel modelData =
            NgnBillPayInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<SelectDataModel?> ngnSelectDataAPi(
      Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayDataSelectURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .post(billPayInfoURL, body, code: 200, showResult: true);
      if (mapResponse != null) {
        SelectDataModel modelData = SelectDataModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<CommonSuccessModel?> ngnTVPayAPi(
      Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTVURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .post(billPayInfoURL, body, code: 200, showResult: true);
      if (mapResponse != null) {
        CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<VerifiedTvModel?> ngnVerifyTVAPi(
      Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTVVerifyURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .post(billPayInfoURL, body, code: 200, showResult: false);
      if (mapResponse != null) {
        VerifiedTvModel modelData = VerifiedTvModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<SelectTvModel?> ngnSelectTvAPi(
      Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTvSelectURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .post(billPayInfoURL, body, code: 200, showResult: true);
      if (mapResponse != null) {
        SelectTvModel modelData = SelectTvModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<DataSuccessModel?> ngnDataPayAPi(
      Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayDataURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .post(billPayInfoURL, body, code: 200, showResult: false);
      if (mapResponse != null) {
        DataSuccessModel modelData = DataSuccessModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<DataInfoModel?> ngnAllDataAPi() async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billAllDataInfoURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .get(billPayInfoURL, showResult: false);
      if (mapResponse != null) {
        DataInfoModel modelData = DataInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<TVInfoModel?> ngnTVInfoAPi() async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTVInfoURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .get(billPayInfoURL, showResult: false);
      if (mapResponse != null) {
        TVInfoModel modelData = TVInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::$mapResponse");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::$mapResponse");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<VerifyMeterModel?> ngnVerifyMeterApi(
      {required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .post(SafehavenApiEndpoint.billPayVerifyMeterURL, body, code: 200);
      if (mapResponse != null) {
        VerifyMeterModel modelData = VerifyMeterModel.fromJson(mapResponse);
        // CustomSnackBar.success(modelData.message.success.first.toString());
        return modelData;
      }
    } catch (e) {
      log.e('err from verifyMeter api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<BillResponseModel?> ngnBillPayApi(
      {required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          SafehavenApiEndpoint.billPayElectricURL, body,
          code: 200, showResult: false);
      if (mapResponse != null) {
        BillResponseModel modelData = BillResponseModel.fromJson(mapResponse);

        return modelData;
      }
    } catch (e) {
      log.e('err from electrc pay api serviceee ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  // static Future<TopupNgnInfoModel?> ngnTopupInfoApi() async {
  //   Map<String, dynamic>? mapResponse;
  //   try {
  //     mapResponse = await ApiMethod(isBasic: false, isSafe: true)
  //         .get(SafehavenApiEndpoint.topupInfoURL, code: 200, showResult: false);
  //     if (mapResponse != null) {
  //       TopupNgnInfoModel modelData = TopupNgnInfoModel.fromJson(mapResponse);
  //       // CustomSnackBar.success(modelData.message.success.first.toString());
  //       return modelData;
  //     }
  //   } catch (e) {
  //     log.e('err from top up api servicee ==> $e');
  //     CustomSnackBar.error('Something went Wrong!');
  //     return null;
  //   }
  //   return null;
  // }

//   static Future<TopupNgnInfoModel?> ngnTopupInfoApi() async {
//   Map<String, dynamic>? mapResponse;
//   try {
//     mapResponse = await ApiMethod(isBasic: false, isSafe: true)
//         .get(SafehavenApiEndpoint.topupInfoURL, code: 200, showResult: false);

//     if (mapResponse != null) {
//       TopupNgnInfoModel modelData = TopupNgnInfoModel.fromJson(mapResponse);

//       // Safe null check for message and success
//       if (modelData.message?.success != null &&
//           modelData.message!.success!.isNotEmpty) {
//         // Optionally show success message
//         // CustomSnackBar.success(modelData.message!.success!.first.toString());
//       }

//       return modelData;
//     }
//   } catch (e) {
//     // More detailed error logging
//     print('Error from top up api service: $e');
//     print('Response data: $mapResponse');

//     // Check if it's a parsing error
//     if (e.toString().contains('type') && e.toString().contains('subtype')) {
//       print('Type casting error - check model structure');
//     }

//     CustomSnackBar.error('Something went Wrong!');
//     return null;
//   }
//   return null;
// }

  static Future<TopupNgnInfoModel?> ngnTopupInfoApi() async {
    try {
      final response = await ApiMethod(isBasic: false, isSafe: true)
          .get(SafehavenApiEndpoint.topupInfoURL, code: 200, showResult: false);

      if (response != null) {
        return TopupNgnInfoModel.fromJson(response);
      }
      return null;
    } catch (e) {
      log.e('err from top up api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
  }

  static Future<CommonSuccessModel?> ngnTopupConfirmedApi(
      {required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true)
          .post(SafehavenApiEndpoint.topupConfirmedURL, body, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
        // CustomSnackBar.success(modelData.message.success.first.toString());
        return modelData;
      }
    } catch (e) {
      log.e('err from top up api serviceeee ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<SafeHavenDataModel?> depostInsertSafeHavenApi(
      {required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: false).post(
          SafehavenApiEndpoint.addMoneyInsertURL, body,
          code: 200, showResult: true);
      if (mapResponse != null) {
        SafeHavenDataModel sendMoneySafehavenInsertModel =
            SafeHavenDataModel.fromJson(mapResponse);
        // CustomSnackBar.success(
        //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
        return sendMoneySafehavenInsertModel;
      }
    } catch (e) {
      log.e('err from send money flutter wave api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<BankListModel?> getBansSafeHavenApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
          SafehavenApiEndpoint.sendMoneyBansURL,
          code: 200,
          showResult: true);
      if (mapResponse != null) {
        BankListModel bankListModel = BankListModel.fromJson(mapResponse);
        // CustomSnackBar.success(
        //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
        return bankListModel;
      }
    } catch (e) {
      log.e('err from get BankList api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<ValidatedBankUserModel?> confrmAccountSafeHavenApi(
      {required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          SafehavenApiEndpoint.sendMoneyeConfirmAccountURL, body,
          code: 200, showResult: true);
      if (mapResponse != null) {
        ValidatedBankUserModel validatedBankUserModel =
            ValidatedBankUserModel.fromJson(mapResponse);
        // CustomSnackBar.success(
        //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
        return validatedBankUserModel;
      }
    } catch (e) {
      log.e('err from send money flutter wave api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  // static Future<CommonSuccessModel?> sendMoneySafeHavenApi(
  //     {required Map<String, dynamic> body}) async {
  //   Map<String, dynamic>? mapResponse;
  //   try {
  //     mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
  //         SafehavenApiEndpoint.sendMoneyURL, body,
  //         code: 200, showResult: true);

  //     if (mapResponse != null) {
  //       CommonSuccessModel sendMoneyCommonSuccessModel =
  //           CommonSuccessModel.fromJson(mapResponse);
  //       // CustomSnackBar.success(
  //       //     sendMoneyFlutterWaveInsertModel.message.success.first.toString());
  //       return sendMoneyCommonSuccessModel;
  //     }
  //   } catch (e) {
  //     log.e('err from send money flutter wave api service ==> $e');
  //     CustomSnackBar.error('Something went Wrong! ${mapResponse!["data"]["message"]}');
  //     return null;
  //   }
  //   return null;
  // }
  static Future<CommonSuccessModel?> sendMoneySafeHavenApi(
      {required Map<String, dynamic> body}) async {
    try {
      // Use the new endpoint and form-urlencoded format
      const url = '${ApiEndpoint.mainDomain}/api/user/wallet/transfer';
      
      // Extract values from body
      final accountNumber = body['account_number'] ?? '';
      final bankCode = body['bank_code'] ?? '';
      final amount = body['amount'] ?? '';
      final remark = body['remark']?.isNotEmpty == true ? body['remark'] : 'Withdrawal';
      final pin = body['pin'] ?? '';
      
      // Create form-urlencoded body string
      final bodyString = 'account_number=${Uri.encodeComponent(accountNumber)}&bank_code=${Uri.encodeComponent(bankCode)}&amount=${Uri.encodeComponent(amount)}&remark=${Uri.encodeComponent(remark)}&pin=${Uri.encodeComponent(pin)}';
      
      print("Withdrawal request to: $url");
      print("Request body: ${bodyString.replaceAll(RegExp(r'pin=[^&]*'), 'pin=****')}");
      
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer ${LocalStorages.getToken()}',
        },
        body: bodyString,
      );
      
      print("Withdrawal response status: ${response.statusCode}");
      print("Withdrawal response body: ${response.body}");
      
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        return CommonSuccessModel.fromJson(responseData);
      } else {
        final errorData = json.decode(response.body);
        String errorMessage = errorData['error'] ?? errorData['message'] ?? 'Withdrawal failed';
        CustomSnackBar.error(errorMessage);
        throw Exception(errorMessage);
      }
    } catch (e) {
      log.e('err from withdrawal api service ==> $e');
      if (e.toString().contains('Incorrect Pin')) {
        CustomSnackBar.error('Incorrect Pin Inserted! Please try again.');
        throw Exception('Incorrect Pin Inserted! Please try again.');
      } else {
        CustomSnackBar.error('Something went Wrong!');
        throw Exception('Something went Wrong!');
      }
    }
  }

  static Future<WithdrawFlutterWaveInsertModel?> withdrawSafeHavenApi(
      {required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          SafehavenApiEndpoint.withdrawURL, body,
          code: 200, showResult: true);

      print("this is the reposense $mapResponse");
      if (mapResponse != null) {
        WithdrawFlutterWaveInsertModel sendMoneyManualInsertModel =
            WithdrawFlutterWaveInsertModel.fromJson(mapResponse);
        // // CustomSnackBar.success(
        //     sendMoneyManualInsertModel.message.success.first.toString());
        return sendMoneyManualInsertModel;
      }
    } catch (e) {
      print("this error comes from withdrawsafeheavenapi $e");
      log.e('err from money out manual api service ==> $e');
      CustomSnackBar.error(
          'Something went Wrong! ${mapResponse!["message"]["error"][0]}');
      return null;
    }
    return null;
  }
}
