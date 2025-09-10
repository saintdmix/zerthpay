import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/model/brand/brand_model.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/controller/categories/virtual_card/pay_scribe_virtual_card/pay_scribe_adfund_controller.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/others/customInput_widget.dart/pay_scribe_add_fund_keybaord.dart';

import '../../../../language/english.dart';

class PayScribeAddFundScreen extends StatefulWidget {
  const PayScribeAddFundScreen({super.key, required this.appBarTitle});

  final String appBarTitle;

  @override
  State<PayScribeAddFundScreen> createState() => _PayScribeAddFundScreenState();
}

class _PayScribeAddFundScreenState extends State<PayScribeAddFundScreen> {
  final controller = Get.put(PayScribeAddFundController());

  @override
  void initState() {
    super.initState();
    final virtualCardController =
        Get.find<PayScribeAddFundController>().virtualCardController;
    virtualCardController.fundAmountController.clear();
    virtualCardController.selectBrand = Rxn<BrandModel>();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBarWidget(text: widget.appBarTitle),
        body: _bodyWidget(context),
      ),
    );
  }

  bool checkFormFields() {
    final controller =
        Get.find<PayScribeAddFundController>().virtualCardController;
    final selectBrand = controller.selectBrand.value?.value;
    final fundAmount = controller.fundAmountController.text;
    final selectMainWallet = controller.selectMainWallet.value!.currency.code;

    final errorMessages = [
      if (fundAmount.isEmpty) "Amount cannot be empty",
      if (selectBrand == null) "Brand not selected",
      if (selectMainWallet.isEmpty) 'Wallet cannot be empty'
    ];
    if (errorMessages.isEmpty) {
      return true;
    } else {
      CustomSnackBar.error(errorMessages.first);
      return false;
    }
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        PayScribeAddFundCustomAmountWidget(
          buttonText: widget.appBarTitle,
          onTap: () {
            debugPrint(widget.appBarTitle);
            if (widget.appBarTitle == Strings.addFund) {
            } else {
              if (checkFormFields()) {
                controller.cardCreateProcess();
              }
            }
          },
        ),
      ],
    );
  }
}
