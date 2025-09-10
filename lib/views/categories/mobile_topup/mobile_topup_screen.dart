// // ignore_for_file: use_build_context_synchronously

// import 'package:google_fonts/google_fonts.dart';
// import 'package:qrpay/controller/wallets/wallets_controller.dart';
// import 'package:qrpay/utils/custom_switch_loading_api.dart';
// import 'package:qrpay/utils/responsive_layout.dart';
// import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';
// import 'package:qrpay/widgets/admob/banner_ad_widget.dart';
// import 'package:qrpay/widgets/appbar/appbar_widget.dart';
// import 'package:qrpay/widgets/dropdown/custom_mainwallets_input_drop_down.dart';
// import 'package:qrpay/widgets/dropdown/custom_topup_dropdown.dart';
// import 'package:qrpay/widgets/others/limit_widget.dart';

// import '../../../backend/local_storage/local_storage.dart';
// import '../../../backend/model/wallets/wallets_model.dart';
// import '../../../backend/utils/custom_loading_api.dart';
// import '../../../controller/categories/mobile_topup/mobile_topup_controller.dart';
// import '../../../routes/routes.dart';
// import '../../../utils/basic_screen_imports.dart';
// import '../../../widgets/dropdown/input_dropdown.dart';
// import '../../../widgets/inputs/input_with_text.dart';
// import '../../../widgets/inputs/primary_text_input_widget.dart';
// import '../../../widgets/inputs/top_up_phone_number_with_contry_code_input.dart';
// import '../../../widgets/others/congratulation_widget.dart';

// class MobileTopUpScreen extends StatefulWidget {
//   const MobileTopUpScreen({super.key});

//   @override
//   State<MobileTopUpScreen> createState() => _MobileTopUpScreenState();
// }

// class _MobileTopUpScreenState extends State<MobileTopUpScreen> {
//   final controller = Get.put(MobileTopupController());
//   PdfReceiptService receiptService = PdfReceiptService();
//   Rx<MainUserWallet?>? selectedWallet;

//   @override
//   void initState() {
//     super.initState();
//     selectedWallet = null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ResponsiveLayout(
//       mobileScaffold: Scaffold(
//         appBar: const AppBarWidget(text: Strings.mobileTopUp),
//         body: Obx(
//           () => controller.isLoading
//               ? const CustomLoadingAPI()
//               : _bodyWidget(context),
//         ),
//       ),
//     );
//   }

//   _bodyWidget(BuildContext context) {
//     return ListView(
//       padding: EdgeInsets.symmetric(
//         horizontal: Dimensions.marginSizeHorizontal,
//       ),
//       physics: const BouncingScrollPhysics(),
//       children: [
//         CustomTitleHeadingWidget(
//           text: "Select Wallet",
//           style: CustomStyle.darkHeading4TextStyle.copyWith(
//             fontWeight: FontWeight.w600,
//             color: Get.isDarkMode
//                 ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                 : CustomColor.primaryTextColor,
//           ),
//         ),
//         verticalSpace(Dimensions.heightSize * 0.5),
//         CustomMainWalletDropDown(
//           itemsList: controller.userWallets ?? <MainUserWallet>[],
//           selectMethod: RxString(selectedWallet?.value?.title ?? ""),
//           onChanged: ((value) async {
//             if (value != null) {
//               final mainUserWallet = value;
//               value.currency.code == 'NGN'
//                   ? await controller.updateNgnTopUpInfoData()
//                   : await controller.updateTopUpInfoData(
//                       mainUserWallet: mainUserWallet);
//               setState(() {
//                 selectedWallet = Rx<MainUserWallet>(mainUserWallet);
//               });
//             }
//           }),
//         ),
//         const SizedBox(height: 10),
//         if (selectedWallet != null) ...[
//           _automaticInputWidget(context),
//           /*_selectedTopUpType(context),
//           if (controller.selectTopUpType.value == "AUTOMATIC") ...[
//             _automaticInputWidget(context),
//           ] else if (controller.selectTopUpType.value == "MANUAL") ...[
//             _inputWidget(context),
//           ],*/
//           if (controller.selectTopUpType.value == "MANUAL" ||
//               controller.selectTopUpType.value == "AUTOMATIC") ...[
//             _buttonWidget(context),
//           ],
//           const BannerAdWidget(),
//         ],
//       ],
//     );
//   }

//   _buttonWidget(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(
//         vertical: Dimensions.marginSizeVertical * 2,
//       ),
//       child: Obx(
//         () => controller.isInsertLoading
//             ? const CustomLoadingAPI()
//             : PrimaryButton(
//                 title: Strings.topUpNow,
//                 disable: controller.selectTopUpType.value == "AUTOMATIC" &&
//                     controller.isGettingOperator.value == false,
//                 onPressed: () {
//                   if (selectedWallet!.value!.currency.code == 'NGN') {
//                     print('"::::::::::memmeme');
//                     controller.ngnTopUpApiProcess().then(
//                           (value) => StatusScreen.show(
//                             context: context,
//                             subTitle: Strings.yourTopUpSuccess.tr,
//                             onPressed: () {
//                               Get.offAllNamed(Routes.bottomNavBarScreen);
//                             },
//                             showrecept: true,
//                             download: () async {
//                               final receipt =
//                                   await receiptService.downloadTopupReceipt(
//                                 controller.successDatya,
//                                 controller.amountController.text,
//                                 controller.mobileNumberController.text,
//                               );
//                               receiptService.saveReceipt(
//                                   'ZerthPay_${controller.successDatya.message.success.first}',
//                                   receipt);
//                             },
//                           ),
//                         );
//                   }
//                   if (selectedWallet!.value!.currency.code != 'NGN' &&
//                       controller.selectTopUpType.value == "AUTOMATIC" &&
//                       controller.isGettingOperator.value == true) {
//                     controller.mobileTopUpAutomaticProcess().then(
//                           (value) => StatusScreen.show(
//                             context: context,
//                             subTitle: Strings.yourTopUpSuccess.tr,
//                             onPressed: () {
//                               Get.offAllNamed(Routes.bottomNavBarScreen);
//                             },
//                           ),
//                         );
//                   } else if (selectedWallet!.value!.currency.code != 'NGN' &&
//                       controller.selectTopUpType.value == "MANUAL") {
//                     controller.type.value = controller
//                         .getType(controller.billMethodselected.value)!;
//                     controller
//                         .topUpApiProcess(
//                             amount: controller.amountController.text,
//                             number: controller.mobileNumberController.text,
//                             type: controller.type.value)
//                         .then(
//                           (value) => StatusScreen.show(
//                             context: context,
//                             subTitle: Strings.yourTopUpSuccess.tr,
//                             onPressed: () {
//                               Get.offAllNamed(Routes.bottomNavBarScreen);
//                             },
//                           ),
//                         );
//                   }
//                 },
//               ),
//       ),
//     );
//   }

//   _inputWidget(BuildContext context) {
//     int precision = controller.selectMainWallet.value!.currency.type == 'FIAT'
//         ? LocalStorages.getFiatPrecision()
//         : LocalStorages.getCryptoPrecision();
//     return Container(
//       margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.5),
//       child: Column(
//         crossAxisAlignment: crossStart,
//         children: [
//           CustomTitleHeadingWidget(
//             text: Strings.mobileTopUp,
//             style: CustomStyle.darkHeading4TextStyle.copyWith(
//               fontWeight: FontWeight.w600,
//               color: Get.isDarkMode
//                   ? CustomColor.primaryDarkTextColor
//                   : CustomColor.primaryTextColor,
//             ),
//           ),
//           verticalSpace(Dimensions.heightSize * 0.5),
//           InputDropDown(
//             itemsList: controller.billList,
//             selectMethod: controller.billMethodselected,
//             onChanged: ((p0) => controller.billMethodselected.value = p0!),
//           ),
//           verticalSpace(Dimensions.heightSize),
//           TopUpPhoneNumberInputWidget(
//             isoCode: controller.isoCode,
//             countryCode: controller.countryCode,
//             controller: controller.mobileNumberController,
//             hint: Strings.xxx,
//             label: Strings.phoneNumber,
//             keyBoardType: TextInputType.number,
//           ),
//           verticalSpace(Dimensions.heightSize),
//           PrimaryTextInputWidget(
//             controller: controller.amountController,
//             hint: Strings.zero00,
//             labelText: Strings.amount,
//             onChanged: (v) {
//               controller.getFee(
//                 rate: controller.selectMainWallet.value!.currency.rate,
//               );
//             },
//             suffixIcon: _walletsWidget(context),
//           ),
//           Obx(
//             () {
//               return LimitWidget(
//                 fee:
//                     '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value!.currency.code}',
//                 limit:
//                     '${controller.limitMin.toStringAsFixed(precision)} - ${controller.limitMax.toStringAsFixed(precision)} ${controller.selectMainWallet.value!.currency.code}',
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   _selectedTopUpType(BuildContext context) {
//     return Column(
//       crossAxisAlignment: crossStart,
//       children: [
//         CustomTitleHeadingWidget(
//           text: Strings.selectTopUpType,
//           style: CustomStyle.darkHeading4TextStyle.copyWith(
//             fontWeight: FontWeight.w600,
//             color: Get.isDarkMode
//                 ? CustomColor.primaryDarkTextColor
//                 : CustomColor.primaryTextColor,
//           ),
//         ),
//         verticalSpace(Dimensions.heightSize * 0.5),
//         InputDropDown(
//             itemsList: controller.topUpTypeList,
//             selectMethod: controller.selectTopUpType,
//             onChanged: selectedWallet!.value!.currency.code == 'NGN'
//                 ? (p0) {}
//                 : (p0) {
//                     controller.selectTopUpType.value = p0!;
//                   }),
//       ],
//     );
//   }

//   _automaticInputWidget(BuildContext context) {
//     return Obx(
//       () => Column(
//         crossAxisAlignment: crossStart,
//         children: [
//           verticalSpace(Dimensions.heightSize * 0.5),
//           TopUpPhoneNumberInputWidget(
//             isoCode: controller.isoCode,
//             countryCode: controller.countryCode,
//             controller: controller.mobileNumberController,
//             hint: Strings.xxx,
//             label: Strings.phoneNumber,
//             keyBoardType: TextInputType.number,
//             onTapOutside: (v) {
//               controller.getDetectOperator();
//             },
//             onFieldSubmitted: (v) {
//               controller.getDetectOperator();
//             },
//           ),
//           if (controller.isDetectLoading) ...[
//             Padding(
//               padding: EdgeInsets.only(
//                 top: Dimensions.paddingVerticalSize * 0.35,
//               ),
//               child: CustomSwitchLoading(
//                 color: CustomColor.primaryDarkColor,
//               ),
//             )
//           ],
//           verticalSpace(Dimensions.heightSize * 0.5),
//           selectedWallet!.value!.currency.code == 'NGN'
//               ? CustomTitleHeadingWidget(
//                   text: 'Operator',
//                   style: CustomStyle.darkHeading4TextStyle.copyWith(
//                     fontWeight: FontWeight.w600,
//                     color: Get.isDarkMode
//                         ? CustomColor.primaryDarkTextColor
//                         : CustomColor.primaryTextColor,
//                   ),
//                 )
//               : SizedBox(),
//           selectedWallet!.value!.currency.code == 'NGN'
//               ? verticalSpace(Dimensions.heightSize * 0.5)
//               : SizedBox(),
//           selectedWallet!.value!.currency.code == 'NGN'
//               ? CustomTopupDropDown(
//                   itemsList: controller.topupNgnInfoModel.data!.billType!,
//                   selectMethod: controller.operatorSelected,
//                   onChanged: (v) {
//                     if (v != null) {
//                       final operator = v;
//                       controller.operatorSelected.value = operator.name!;
//                       controller.serv.value = operator.sId!;
//                     }
//                   },
//                 )
//               : SizedBox(),
//           selectedWallet!.value!.currency.code == 'NGN'
//               ? verticalSpace(Dimensions.heightSize * 0.5)
//               : SizedBox(),
//           if (controller.isGettingOperator.value) ...[
//             verticalSpace(Dimensions.heightSize * 0.5),
//             if (controller.detectOperatorModel.data.data!.denominationType !=
//                 'FIXED')
//               Column(
//                 children: [
//                   InputWithText(
//                     controller: controller.amountController,
//                     hint: Strings.zero00,
//                     label: Strings.amount,
//                     suffixText: controller.operatorCurrency.value,
//                     onChanged: (v) {
//                       controller.getFee(rate: controller.rate.value);
//                     },
//                   ),
//                   verticalSpace(Dimensions.heightSize),
//                 ],
//               ),
//             const TitleHeading4Widget(
//               text: Strings.amount,
//               fontWeight: FontWeight.w600,
//             ),
//             verticalSpace(Dimensions.heightSize * 0.7),
//             if (controller.detectOperatorModel.data.data!.denominationType ==
//                 'FIXED') ...[
//               Wrap(
//                 children: List.generate(
//                   controller
//                       .detectOperatorModel.data.data!.localFixedAmounts!.length,
//                   (index) {
//                     var amount = double.parse(controller.detectOperatorModel
//                         .data.data!.localFixedAmounts![index]
//                         .toString());
//                     return InkWell(
//                       highlightColor: Colors.transparent,
//                       hoverColor: Colors.transparent,
//                       splashColor: Colors.transparent,
//                       onTap: () {
//                         controller.selectedAmount.value = index;
//                         controller.amountController.text = amount.toString();
//                         controller.getFee(rate: controller.rate.value);
//                       },
//                       child: Container(
//                         width: MediaQuery.sizeOf(context).width * 0.18,
//                         padding: EdgeInsets.all(Dimensions.paddingSize * 0.4),
//                         margin: EdgeInsets.only(
//                           right: Dimensions.marginSizeHorizontal * 0.4,
//                           bottom: Dimensions.marginSizeVertical * 0.4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: controller.selectedAmount.value == index
//                               ? CustomColor.primaryLightColor
//                               : CustomColor.kDarkBlue,
//                           borderRadius:
//                               BorderRadius.circular(Dimensions.radius),
//                         ),
//                         child: Center(
//                           child: TitleHeading4Widget(
//                             text: amount.toString(),
//                             color: controller.selectedAmount.value != index
//                                 ? CustomColor.primaryLightColor
//                                 : Colors.white,
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//             Obx(
//               () {
//                 var data = controller.detectOperatorModel.data.data!;
//                 bool isNotLocalLimit = controller.detectOperatorModel.data.data!
//                             .supportsLocalAmounts ==
//                         true &&
//                     data.destinationCurrencyCode == data.senderCurrencyCode &&
//                     data.localMinAmount == 0.0 &&
//                     data.localMaxAmount == 0.0;

//                 return LimitWidget(
//                     showLimit: controller
//                             .detectOperatorModel.data.data!.denominationType !=
//                         'FIXED',
//                     fee:
//                         '${controller.totalFee.value.toStringAsFixed(4)} ${controller.operatorCurrency.value}',
//                     limit: isNotLocalLimit
//                         ? '${controller.operatorLimitMin} - ${controller.operatorLimitMax} ${controller.operatorCurrency.value}'
//                         : '${controller.operatorLocalLimitMin} - ${controller.operatorLocalLimitMax} ${controller.operatorCurrency.value}');
//               },
//             ),
//           ]
//         ],
//       ),
//     );
//   }

//   _walletsWidget(BuildContext context) {
//     return Container(
//       height: Dimensions.inputBoxHeight,
//       alignment: Alignment.center,
//       width: Dimensions.widthSize * 7.5,
//       decoration: BoxDecoration(
//         color: CustomColor.primaryLightColor,
//         borderRadius: BorderRadius.only(
//           topRight: Radius.circular(Dimensions.radius * 0.5),
//           bottomRight: Radius.circular(Dimensions.radius * 0.5),
//         ),
//       ),
//       child: Obx(
//         () => DropdownButton<MainUserWallet>(
//           hint: Text(
//             controller.selectMainWallet.value!.currency.code,
//             style: GoogleFonts.inter(
//               color: CustomColor.whiteColor,
//               fontSize: 16.sp,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           iconEnabledColor: CustomColor.whiteColor,
//           iconSize: Dimensions.heightSize * 1.5,
//           dropdownColor: CustomColor.primaryLightColor,
//           underline: Container(),
//           items: controller.walletsList.map<DropdownMenuItem<MainUserWallet>>(
//             (value) {
//               return DropdownMenuItem<MainUserWallet>(
//                 value: value,
//                 child: Text(
//                   value.currency.code,
//                   style: GoogleFonts.inter(
//                     color: CustomColor.whiteColor,
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               );
//             },
//           ).toList(),
//           onChanged: (MainUserWallet? value) {
//             controller.selectMainWallet.value = value;
//             if (controller.selectTopUpType.value == "AUTOMATIC") {
//               controller.exchangeRate.value =
//                   controller.operatorRate.value / value!.currency.rate;
//               controller.getAutomaticFee(rate: value.currency.rate);
//               controller.operatorLimitMin.value =
//                   controller.detectOperatorModel.data.data!.minAmount! /
//                       controller.exchangeRate.value;
//               controller.operatorLimitMax.value =
//                   (controller.detectOperatorModel.data.data!.maxAmount! /
//                       controller.exchangeRate.value);
//             } else {
//               controller.getFee(rate: value!.currency.rate);
//               controller.limitMin.value =
//                   controller.topUpInfoData.data.topupCharge.minLimit *
//                       value.currency.rate;
//               controller.limitMax.value =
//                   controller.topUpInfoData.data.topupCharge.maxLimit *
//                       value.currency.rate;
//             }
//           },
//         ),
//       ),
//     );
//   }
// }
// ignore_for_file: use_build_context_synchronously

import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/controller/wallets/wallets_controller.dart';
import 'package:qrpay/utils/custom_switch_loading_api.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';
import 'package:qrpay/widgets/admob/banner_ad_widget.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/dropdown/custom_mainwallets_input_drop_down.dart';
import 'package:qrpay/widgets/dropdown/custom_topup_dropdown.dart';
import 'package:qrpay/widgets/others/limit_widget.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/wallets/wallets_model.dart';
import '../../../backend/utils/custom_loading_api.dart';
import '../../../controller/categories/mobile_topup/mobile_topup_controller.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';
import '../../../widgets/dropdown/input_dropdown.dart';
import '../../../widgets/inputs/input_with_text.dart';
import '../../../widgets/inputs/primary_text_input_widget.dart';
import '../../../widgets/inputs/top_up_phone_number_with_contry_code_input.dart';
import '../../../widgets/others/congratulation_widget.dart';

class MobileTopUpScreen extends StatefulWidget {
  const MobileTopUpScreen({super.key});

  @override
  State<MobileTopUpScreen> createState() => _MobileTopUpScreenState();
}

class _MobileTopUpScreenState extends State<MobileTopUpScreen> {
  final controller = Get.put(MobileTopupController());
  PdfReceiptService receiptService = PdfReceiptService();
  Rx<MainUserWallet?>? selectedWallet;

  @override
  void initState() {
    super.initState();
    selectedWallet = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
      // Load initial data when screen first loads
      controller
          .getBasicData(); // or getNgnBasicData() depending on your default
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.mobileTopUp),
        body: Obx(
              () => controller.isLoading ? const CustomLoadingAPI() : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.marginSizeHorizontal,
      ),
      physics: const BouncingScrollPhysics(),
      children: [
        CustomTitleHeadingWidget(
          text: "Select Wallet",
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: Get.isDarkMode ? CustomColor.primaryDarkTextColor.withOpacity(0.7) : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        CustomMainWalletDropDown(
          itemsList: controller.userWallets ?? <MainUserWallet>[],
          selectMethod: RxString(selectedWallet?.value?.title ?? ""),
          onChanged: ((value) async {
            if (value != null) {
              final mainUserWallet = value;
              value.currency.code == 'NGN' ?
              await controller.updateNgnTopUpInfoData() :
              await controller.updateTopUpInfoData(mainUserWallet: mainUserWallet);
              setState(() {
                selectedWallet = Rx<MainUserWallet>(mainUserWallet);
              });
            }
          }),
        ),
        const SizedBox(height: 10),
        if (selectedWallet != null) ...[
          _automaticInputWidget(context),
          /*_selectedTopUpType(context),
          if (controller.selectTopUpType.value == "AUTOMATIC") ...[
            _automaticInputWidget(context),
          ] else if (controller.selectTopUpType.value == "MANUAL") ...[
            _inputWidget(context),
          ],*/
          if (controller.selectTopUpType.value == "MANUAL" || controller.selectTopUpType.value == "AUTOMATIC") ...[
            _buttonWidget(context),
          ],
          const BannerAdWidget(),
        ],
      ],
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 2,
      ),
      child: Obx(
            () => controller.isInsertLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
          title: Strings.topUpNow,
          disable: controller.selectTopUpType.value == "AUTOMATIC" && controller.isGettingOperator.value == false,
          onPressed: () {
            if (selectedWallet!.value!.currency.code == 'NGN') {
               if (controller.serv.value.isEmpty) {
                      CustomSnackBar.error('Please select an operator');
                      return;
                    }
              print('"::::::::::memmeme');
              controller.ngnTopUpApiProcess()
                  .then(
                    (value) => StatusScreen.show(
                  context: context,
                  subTitle: Strings.yourTopUpSuccess.tr,
                  onPressed: () {
                    Get.offAllNamed(Routes.bottomNavBarScreen);
                  },
                  showrecept: true,
                  download: () async {
                    final receipt = await receiptService
                        .downloadTopupReceipt(controller.successDatya, controller.amountController.text,
                      controller.mobileNumberController.text, );
                    receiptService.saveReceipt(
                        'Paycom_${controller.successDatya.message.success.first}', receipt);
                  },
                ),
              );
            }
            if (selectedWallet!.value!.currency.code != 'NGN' && controller.selectTopUpType.value == "AUTOMATIC" && controller.isGettingOperator.value == true) {
              controller.mobileTopUpAutomaticProcess().then(
                    (value) => StatusScreen.show(
                  context: context,
                  subTitle: Strings.yourTopUpSuccess.tr,
                  onPressed: () {
                    Get.offAllNamed(Routes.bottomNavBarScreen);
                  },
                ),
              );
            } else if (selectedWallet!.value!.currency.code != 'NGN' && controller.selectTopUpType.value == "MANUAL") {
              controller.type.value = controller.getType(controller.billMethodselected.value)!;
              controller
                  .topUpApiProcess(
                  amount: controller.amountController.text, number: controller.mobileNumberController.text, type: controller.type.value)
                  .then(
                    (value) => StatusScreen.show(
                  context: context,
                  subTitle: Strings.yourTopUpSuccess.tr,
                  onPressed: () {
                    Get.offAllNamed(Routes.bottomNavBarScreen);
                  },
                ),
              );
            }
          },
        ),
      ),
    );
  }

  _inputWidget(BuildContext context) {
    int precision =
    controller.selectMainWallet.value!.currency.type == 'FIAT' ? LocalStorages.getFiatPrecision() : LocalStorages.getCryptoPrecision();
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.5),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          CustomTitleHeadingWidget(
            text: Strings.mobileTopUp,
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode ? CustomColor.primaryDarkTextColor : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          InputDropDown(
            itemsList: controller.billList,
            selectMethod: controller.billMethodselected,
            onChanged: ((p0) => controller.billMethodselected.value = p0!),
          ),
          verticalSpace(Dimensions.heightSize),
          TopUpPhoneNumberInputWidget(
            isoCode: controller.isoCode,
            countryCode: controller.countryCode,
            controller: controller.mobileNumberController,
            // hint: Strings.xxx,
            hint: Strings.phoneNumber,
            label: Strings.phoneNumber,
            keyBoardType: TextInputType.number,
          ),
          verticalSpace(Dimensions.heightSize),
          PrimaryTextInputWidget(
            controller: controller.amountController,
            hint: Strings.zero00,
            labelText: Strings.amount,
            onChanged: (v) {
              controller.getFee(
                rate: controller.selectMainWallet.value!.currency.rate,
              );
            },
            suffixIcon: _walletsWidget(context),
          ),
          Obx(
                () {
              return LimitWidget(
                fee: '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value!.currency.code}',
                limit:
                '${controller.limitMin.toStringAsFixed(precision)} - ${controller.limitMax.toStringAsFixed(precision)} ${controller.selectMainWallet.value!.currency.code}',
              );
            },
          ),
        ],
      ),
    );
  }

  _selectedTopUpType(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        CustomTitleHeadingWidget(
          text: Strings.selectTopUpType,
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: Get.isDarkMode ? CustomColor.primaryDarkTextColor : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        InputDropDown(
            itemsList: controller.topUpTypeList,
            selectMethod: controller.selectTopUpType,
            onChanged: selectedWallet!.value!.currency.code == 'NGN' ? (p0) {} : (p0) {
              controller.selectTopUpType.value = p0!;
            }
        ),
      ],
    );
  }

  _automaticInputWidget(BuildContext context) {
    return Obx(
          () => Column(
        crossAxisAlignment: crossStart,
        children: [
          verticalSpace(Dimensions.heightSize * 0.5),
          TopUpPhoneNumberInputWidget(
            isoCode: controller.isoCode,
            countryCode: controller.countryCode,
            controller: controller.mobileNumberController,
            // hint: Strings.xxx,
            hint: Strings.phoneNumber,
            label: Strings.phoneNumber,
            keyBoardType: TextInputType.number,
            onTapOutside: (v) {
              controller.getDetectOperator();
            },
            onFieldSubmitted: (v) {
              controller.getDetectOperator();
            },
          ),
          if (controller.isDetectLoading) ...[
            Padding(
              padding: EdgeInsets.only(
                top: Dimensions.paddingVerticalSize * 0.35,
              ),
              child: CustomSwitchLoading(
                color: CustomColor.primaryDarkColor,
              ),
            )
          ],
          selectedWallet!.value!.currency.code == 'NGN' ?   CustomTitleHeadingWidget(
            text: 'Operator',
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode ? CustomColor.primaryDarkTextColor : CustomColor.primaryTextColor,
            ),
          ) : const SizedBox(),
          selectedWallet!.value!.currency.code == 'NGN' ? verticalSpace(Dimensions.heightSize * 0.5) : const SizedBox(),
          selectedWallet!.value!.currency.code == 'NGN' ? CustomTopupDropDown(
            // itemsList: controller.topupNgnInfoModel.data!.billType!,
            // selectMethod: controller.operatorSelected,
            // onChanged: (v){
            //   if ( v != null){
            //     final operator = v;
            //     controller.operatorSelected.value = operator.name!;
            //     controller.serv.value = operator.sId!;
            //   }
            // },

            itemsList: controller.operatorNames,
                  selectMethod: controller.selectedOperatorKey,
                  onChanged: (v) {
                    if (v != null) {
                      controller.selectedOperatorKey.value = v;
                      // Set the serviceCategoryId based on selected operator
                      controller.serv.value = v; // Or use a mapping if needed
                      // If you need the operator name:
                      final operatorName = controller.billTypes[v];
                      // Do something with the operator name if needed
                    }
                  },
          ): const SizedBox(),
          selectedWallet!.value!.currency.code == 'NGN' ? verticalSpace(Dimensions.heightSize * 0.5) : const SizedBox(),
          if (controller.isGettingOperator.value) ...[
            verticalSpace(Dimensions.heightSize * 0.5),
            if (controller.detectOperatorModel.data.data!.denominationType != 'FIXED')
              Column(
                children: [
                  InputWithText(
                    controller: controller.amountController,
                    hint: Strings.zero00,
                    label: Strings.amount,
                    suffixText: controller.operatorCurrency.value,
                    onChanged: (v) {
                      controller.getFee(rate: controller.rate.value);
                    },
                  ),
                  verticalSpace(Dimensions.heightSize),
                ],
              ),
            const TitleHeading4Widget(
              text: Strings.amount,
              fontWeight: FontWeight.w600,
            ),
            verticalSpace(Dimensions.heightSize * 0.7),
            if (controller.detectOperatorModel.data.data!.denominationType == 'FIXED') ...[
              Wrap(
                children: List.generate(
                  controller.detectOperatorModel.data.data!.localFixedAmounts!.length,
                      (index) {
                    var amount = double.parse(controller.detectOperatorModel.data.data!.localFixedAmounts![index].toString());
                    return InkWell(
                      highlightColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      onTap: () {
                        controller.selectedAmount.value = index;
                        controller.amountController.text = amount.toString();
                        controller.getFee(rate: controller.rate.value);
                      },
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 0.18,
                        padding: EdgeInsets.all(Dimensions.paddingSize * 0.4),
                        margin: EdgeInsets.only(
                          right: Dimensions.marginSizeHorizontal * 0.4,
                          bottom: Dimensions.marginSizeVertical * 0.4,
                        ),
                        decoration: BoxDecoration(
                          color: controller.selectedAmount.value == index ? CustomColor.primaryLightColor : CustomColor.kDarkBlue,
                          borderRadius: BorderRadius.circular(Dimensions.radius),
                        ),
                        child: Center(
                          child: TitleHeading4Widget(
                            text: amount.toString(),
                            color: controller.selectedAmount.value != index ? CustomColor.primaryLightColor : Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
            Obx(
                  () {
                var data = controller.detectOperatorModel.data.data!;
                bool isNotLocalLimit = controller.detectOperatorModel.data.data!.supportsLocalAmounts == true &&
                    data.destinationCurrencyCode == data.senderCurrencyCode &&
                    data.localMinAmount == 0.0 &&
                    data.localMaxAmount == 0.0;

                return LimitWidget(
                    showLimit: controller.detectOperatorModel.data.data!.denominationType != 'FIXED',
                    fee: '${controller.totalFee.value.toStringAsFixed(4)} ${controller.operatorCurrency.value}',
                    limit: isNotLocalLimit
                        ? '${controller.operatorLimitMin} - ${controller.operatorLimitMax} ${controller.operatorCurrency.value}'
                        : '${controller.operatorLocalLimitMin} - ${controller.operatorLocalLimitMax} ${controller.operatorCurrency.value}');
              },
            ),
          ]
        ],
      ),
    );
  }



  _walletsWidget(BuildContext context) {
    return Container(
      height: Dimensions.inputBoxHeight,
      alignment: Alignment.center,
      width: Dimensions.widthSize * 7.5,
      decoration: BoxDecoration(
        color: CustomColor.primaryLightColor,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(Dimensions.radius * 0.5),
          bottomRight: Radius.circular(Dimensions.radius * 0.5),
        ),
      ),
      child: Obx(
            () => DropdownButton<MainUserWallet>(
          hint: Text(
            controller.selectMainWallet.value!.currency.code,
            style: GoogleFonts.inter(
              color: CustomColor.whiteColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          iconEnabledColor: CustomColor.whiteColor,
          iconSize: Dimensions.heightSize * 1.5,
          dropdownColor: CustomColor.primaryLightColor,
          underline: Container(),
          items: controller.walletsList.map<DropdownMenuItem<MainUserWallet>>(
                (value) {
              return DropdownMenuItem<MainUserWallet>(
                value: value,
                child: Text(
                  value.currency.code,
                  style: GoogleFonts.inter(
                    color: CustomColor.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            },
          ).toList(),
          onChanged: (MainUserWallet? value) {
            controller.selectMainWallet.value = value;
            if (controller.selectTopUpType.value == "AUTOMATIC") {
              controller.exchangeRate.value = controller.operatorRate.value / value!.currency.rate;
              controller.getAutomaticFee(rate: value.currency.rate);
              controller.operatorLimitMin.value = controller.detectOperatorModel.data.data!.minAmount! / controller.exchangeRate.value;
              controller.operatorLimitMax.value = (controller.detectOperatorModel.data.data!.maxAmount! / controller.exchangeRate.value);
            } else {
              controller.getFee(rate: value!.currency.rate);
              controller.limitMin.value = controller.topUpInfoData.data.topupCharge.minLimit * value.currency.rate;
              controller.limitMax.value = controller.topUpInfoData.data.topupCharge.maxLimit * value.currency.rate;
            }
          },
        ),
      ),
    );
  }
}
