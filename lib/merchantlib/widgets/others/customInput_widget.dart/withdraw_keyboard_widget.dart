import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/merchantlib/backend/model/wallets/wallets_model.dart';
import 'package:qrpay/merchantlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/merchantlib/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/merchantlib/controller/categories/withdraw_controller/withdraw_controller.dart';
import 'package:qrpay/merchantlib/utils/custom_color.dart';
import 'package:qrpay/merchantlib/utils/custom_style.dart';
import 'package:qrpay/merchantlib/utils/dimensions.dart';
import 'package:qrpay/merchantlib/utils/strings.dart';
import 'package:qrpay/merchantlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/merchantlib/widgets/others/limit_with_exchange_rate_widget.dart';
import 'package:qrpay/merchantlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/merchantlib/widgets/text_labels/title_heading4_widget.dart';

class WithdrawKeyboardWidget extends StatelessWidget {
  WithdrawKeyboardWidget({
    super.key,
    required this.buttonText,
    required this.onTap,
    required this.isLoading,
  });
  final String buttonText;
  final VoidCallback onTap;
  final controller = Get.put(WithdrawController());
  final appSettingController = Get.put(MerchantAppSettingsController());
  final RxBool isLoading;

  @override
  Widget build(BuildContext context) {
    return _bodyWidget(context);
  }

  _bodyWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _inputFieldWidget(context),
        _minMaxWidget(),
        _walletDropDownWidget(context),
        _customNumKeyBoardWidget(context),
        _buttonWidget(context)
      ],
    );
  }

  _inputFieldWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        right: Dimensions.marginSizeHorizontal * 0.5,
        top: Dimensions.marginSizeVertical,
      ),
      alignment: Alignment.topCenter,
      height: Dimensions.inputBoxHeight,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.45,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: Dimensions.widthSize * 0.7),
                  Expanded(
                    child: TextFormField(
                      style: Get.isDarkMode
                          ? CustomStyle.lightHeading2TextStyle.copyWith(
                              fontSize: Dimensions.headingTextSize3 * 2,
                            )
                          : CustomStyle.darkHeading2TextStyle.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontSize: Dimensions.headingTextSize3 * 2,
                            ),
                      readOnly: true,
                      controller: controller.amountTextController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.allow(
                            RegExp(r'(^-?\d*\.?\d*)')),
                        LengthLimitingTextInputFormatter(
                          6,
                        ), //max length of 12 characters
                      ],
                      validator: (String? value) {
                        if (value!.isEmpty) {
                          return null;
                        } else {
                          return Strings.pleaseFillOutTheField;
                        }
                      },
                      decoration: const InputDecoration(
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: Dimensions.widthSize * 0.5,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: Dimensions.widthSize * 0.7),
          _currencyDropDownWidget(context),
        ],
      ),
    );
  }

  _customNumKeyBoardWidget(BuildContext context) {
    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 10.0,
      mainAxisSpacing: 10.0,
      childAspectRatio: 3 / 1.7,
      shrinkWrap: true,
      children: List.generate(
        controller.keyboardItemList.length,
        (index) {
          return controller.inputItem(index);
        },
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: Dimensions.marginSizeHorizontal * 0.8,
        right: Dimensions.marginSizeHorizontal * 0.8,
        top: Platform.isAndroid ? Dimensions.marginSizeVertical * 1.8 : 0.0,
      ),
      child: Row(
        children: [
          Expanded(
            child: isLoading.value
                ? const CustomLoadingAPI()
                : PrimaryButton(
                    title: buttonText,
                    onPressed: onTap,
                    borderColor: Theme.of(context).primaryColor,
                    buttonColor: Theme.of(context).primaryColor,
                  ),
          ),
        ],
      ),
    );
  }

  _walletDropDownWidget(BuildContext context) {
    bool isTablet() {
      return MediaQuery.of(context).size.shortestSide >= 600;
    }

    return Obx(() {
      return Container(
        width: MediaQuery.of(context).size.width * 0.50,
        height: isTablet()
            ? Dimensions.buttonHeight * 0.9
            : Dimensions.buttonHeight * 0.6,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(
            horizontal: Dimensions.marginSizeHorizontal * 3,
            vertical: Dimensions.marginSizeVertical * 1.5),
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * .4,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius * 3),
          color: Theme.of(context).primaryColor,
        ),
        child: FittedBox(
          child: Row(
            children: [
              DropdownButton(
                menuMaxHeight: MediaQuery.sizeOf(context).height * 0.6,
                underline: Container(),
                hint: TitleHeading4Widget(
                  text: controller.selectedCurrencyName.value,
                  fontSize: isTablet()
                      ? Dimensions.headingTextSize3
                      : Dimensions.headingTextSize2,
                  color: CustomColor.whiteColor,
                  fontWeight: FontWeight.w500,
                ),
                icon: Icon(
                  Icons.arrow_drop_down_rounded,
                  color: CustomColor.whiteColor,
                  size: isTablet()
                      ? Dimensions.iconSizeLarge * 1.4
                      : Dimensions.iconSizeLarge,
                ),
                items: controller.currencyList
                    .map<DropdownMenuItem<String>>((value) {
                  return DropdownMenuItem<String>(
                    onTap: () {
                      controller.selectedCurrencyAlias.value = value.alias;
                      controller.selectedCurrencyType.value = value.type;
                      controller.selectedCurrencyId.value = value.id;
                      controller.currencyWalletCode.value = value.currencyCode;
                      controller.crypto.value = value.crypto;
                      controller.gateWayCurrencyRate.value =
                          double.parse(value.rate);

                      /// Wrong Function
                      // controller.fee.value = value.fixedCharge.toDouble();
                      // controller.min.value = value.minLimit.toDouble() /
                      //     controller.gateWayCurrencyRate.value;
                      // controller.max.value = value.maxLimit.toDouble() /
                      //     controller.gateWayCurrencyRate.value;

                      controller.fixedCharge.value =
                          double.parse(value.fixedCharge);

                      controller.min.value = double.parse(value.minLimit);
                      controller.max.value = double.parse(value.maxLimit);

                      controller.percentCharge.value =
                          double.parse(value.percentCharge);
                      controller.updateExchangeRate();
                    },
                    value: value.name,
                    child: Container(
                      alignment: Alignment.center,
                      height: 40.h,
                      child: Text(
                        value.name,
                        style: TextStyle(
                          color: controller.selectedCurrencyName.value ==
                                  value.name
                              ? Theme.of(context).primaryColor
                              : Theme.of(context).primaryColor,
                          fontSize: Dimensions.headingTextSize4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? value) {
                  controller.selectedCurrencyName.value = value!;
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  _currencyDropDownWidget(BuildContext context) {
    bool isTablet() {
      return MediaQuery.of(context).size.shortestSide >= 600;
    }

    return Obx(() {
      return Container(
        width: MediaQuery.of(context).size.width * 0.33,
        height: isTablet()
            ? Dimensions.buttonHeight * 0.9
            : Dimensions.buttonHeight * 0.6,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(
            horizontal: Dimensions.marginSizeHorizontal * 0.1,
            vertical: Dimensions.marginSizeVertical * 0.2),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radius * 3),
            color: CustomColor.primaryLightColor),
        child: DropdownButton(
          underline: Container(),
          hint: TitleHeading4Widget(
            text: controller.selectMainWallet.value!.currency.code,
            fontSize: isTablet()
                ? Dimensions.headingTextSize3
                : Dimensions.headingTextSize2,
            color: CustomColor.whiteColor,
            fontWeight: FontWeight.w500,
          ),
          icon: Icon(
            Icons.arrow_drop_down_rounded,
            color: CustomColor.whiteColor,
            size: isTablet()
                ? Dimensions.iconSizeLarge * 1.4
                : Dimensions.iconSizeLarge,
          ),
          items:
              controller.walletsList.map<DropdownMenuItem<UserWallet>>((value) {
            return DropdownMenuItem<UserWallet>(
              value: value,
              child: Container(
                alignment: Alignment.centerLeft,
                height: 40.h,
                child: CustomTitleHeadingWidget(
                  text: value.currency.code,
                  style: GoogleFonts.inter(
                    color: controller.selectMainWallet.value == value
                        ? CustomColor.primaryLightColor
                        : CustomColor.primaryLightColor,
                    fontSize: Dimensions.headingTextSize3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
          onChanged: (UserWallet? value) {
            controller.selectMainWallet.value = value!;
            controller.updateExchangeRate();
          },
        ),
      );
    });
  }

  _minMaxWidget() {
    // int precision = controller.p
    return Obx(
      () => Center(
        child: LimitWithExchangeRateWidget(
          exchangeRate:
              "1 ${controller.baseCurrency.value} = ${(controller.crypto.value == 1 ? controller.exchangeRate.value.toStringAsFixed(appSettingController.cryptoValue.value) : controller.exchangeRate.value.toStringAsFixed(appSettingController.fiatValue.value))} ${controller.currencyWalletCode.value}",
          fee:
              "${controller.fee.value} + ${controller.percentCharge.value}% ${controller.currencyWalletCode.value}",
          limit:
              "${(controller.crypto.value == 1 ? controller.minLimit.value.toStringAsFixed(appSettingController.cryptoValue.value) : controller.minLimit.value.toStringAsFixed(appSettingController.fiatValue.value))} ~ ${(controller.crypto.value == 1 ? controller.maxLimit.value.toStringAsFixed(appSettingController.cryptoValue.value) : controller.maxLimit.value.toStringAsFixed(appSettingController.fiatValue.value))} ${controller.currencyCode.value}",
        ),
      ),
    );
  }
}

// _minMaxWidget() {
//   return Obx(() => LimitWithExchangeRateWidget(
//         exchangeRate:
//             "1 ${controller.selectMainWallet.value!.currency.code} = ${controller.exchangeRate.value.toStringAsFixed(2)} ${controller.currencyWalletCode.value}",
//         fee:
//             "${controller.fee.value.toStringAsFixed(4)} + ${controller.percentCharge.value}% ${controller.selectMainWallet.value!.currency.code}",
//         limit:
//             "${controller.minLimit.value.toStringAsFixed(2)} ~ ${controller.maxLimit.value.toStringAsFixed(2)} ${controller.selectMainWallet.value!.currency.code}",
//       ));
// }
