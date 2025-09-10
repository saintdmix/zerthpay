import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';
import 'package:qrpay/views/drawer/pn/resetPinProv.dart' as resetPinPage;
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/dropdown/safehaven_banks_drop_down.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';

import '../../../controller/categories/withdraw_controller/withdraw_controller.dart';
import '../../../language/english.dart';
import '../../../utils/custom_color.dart';
import '../../../widgets/inputs/primary_input_filed.dart';
import '../../../widgets/others/congratulation_widget.dart';

class WithdrawSafeHavenScreen extends StatefulWidget {
  final bool autoFillAccount;
  
  const WithdrawSafeHavenScreen({super.key, this.autoFillAccount = false});

  @override
  State<WithdrawSafeHavenScreen> createState() => _WithdrawSafeHavenScreenState();
}

class _WithdrawSafeHavenScreenState extends State<WithdrawSafeHavenScreen> {
  final controller = Get.put(WithdrawController());
  PdfReceiptService receiptService = PdfReceiptService();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeScreen();
    });
  }

  void _initializeScreen() async {
    // Initialize SafeHaven banks without processing payment
    await controller.getSafeHavenBanks();
    
    // Auto-fill account number only if requested
    if (widget.autoFillAccount) {
      _autoFillAccountNumber();
    }
  }

  void _autoFillAccountNumber() async {
    try {
      final accountProvider = Provider.of<AccountProvider>(context, listen: false);
      await accountProvider.fetchAccountDetails();
      if (accountProvider.currentAccount != null) {
        controller.accountNumberController.text = accountProvider.currentAccount!.account;
      }
    } catch (e) {
      print('Error auto-filling account number: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: "Account Transfer"),
        body: /*Obx(
              () =>
          controller.isLoading
              ? const CustomLoadingAPI()
              :*/
            _bodyWidget(context),
        //    ),
        // bottomNavigationBar: _buttonWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.9),
        child: Column(
          children: [
            _inputWidget(context),
            _buttonWidget(context),
          ],
        ),
      ),
    );
  }

  _inputWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 1),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SafeHavenBanksDropDown(),
              PrimaryInputWidget(
                controller: controller.accountNumberController,
                hint: Strings.enterAccountNumber.tr,
                label: Strings.accountNumber.tr,
                keyboardType: TextInputType.number,
                onChanged: (val) {
                  controller.isButtonEnable.value = false;
                  if (val.length == 10) {
                    controller.validateAccountProcess().then((value) {
                      if (controller.validatedBankUserModel.data != null) {
                        controller.beneficiaryNameController.text = 
                            controller.validatedBankUserModel.data!.accountName ?? '';
                        controller.sessionId.value = 
                            controller.validatedBankUserModel.data!.sessionId ?? '';
                      }
                    }).catchError((error) {
                      print('Validation error: $error');
                    });
                  }
                },
              ),
              verticalSpace(Dimensions.heightSize * .8),
              controller.isInsertLoading
                  ? const CustomLoadingAPI()
                  : const SizedBox(),
              verticalSpace(Dimensions.heightSize * .8),
              PrimaryInputWidget(
                controller: controller.beneficiaryNameController,
                hint: '',
                label: Strings.beneficiaryName.tr,
                readOnly: true,
              ),
              verticalSpace(Dimensions.heightSize * .8),
              PrimaryInputWidget(
                controller: controller.amountPayableController,
                hint: Strings.enterAmount.tr,
                label: Strings.amount.tr,
                readOnly: true,
                onChanged: (value) {
                  controller.isButtonEnable.value = false;
                },
              ),
              verticalSpace(Dimensions.heightSize * .8),
              PrimaryInputWidget(
                controller: controller.remarTextController,
                hint: Strings.enterRemark.tr,
                label: Strings.remark.tr,
                onChanged: (value) {
                  controller.isButtonEnable.value = false;
                },
                  isValidator: false
              ),
              verticalSpace(Dimensions.heightSize * 5),
            ],
          ),
        ),
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Dimensions.paddingSize * .5),
      child: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    _authorzeSheet(context);
                  }
                }),
      ),
    );
  }

  _buttonProceedWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Dimensions.paddingSize * .5),
      child: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    controller.safeHavenWithdrawalProcess().then(
                      (value) {
                        if (context.mounted) {
                          StatusScreen.show(
                            context: context,
                            subTitle: controller
                                .safehavenSuccessModel.message.success.first,
                            onPressed: () {
                              controller.isButtonEnable.value = false;
                              Get.offAllNamed(Routes.bottomNavBarScreen);
                              // Get.offAllNamed(Routes.bottomNavBarScreen);
                            },
                            showrecept: true,
                            download: () async {
                              final receipt =
                                  await receiptService.downloadTransferReceipt(
                                      controller.safehavenSuccessModel,
                                      controller.accountNumberController.text,
                                      controller.amountTextController.text,
                                      controller.bankNameController.text,
                                      controller.remarTextController.text,
                                      controller
                                          .beneficiaryNameController.text);
                              receiptService.saveReceipt(
                                  'ZerthPay_${(Random().nextDouble() / 35).toStringAsFixed(7)}',
                                  receipt);
                            },
                          );
                        }
                      },
                    );
                  }
                }),
      ),
    );
  }

  _authorzeSheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return GetBuilder<WithdrawController>(builder: (controller) {
            return SizedBox(
                height: 500,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: Dimensions.marginSizeHorizontal,
                    right: Dimensions.marginSizeVertical,
                  ),
                  child: Column(
                      mainAxisSize: mainMin,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: Dimensions.widthSize * 4.5,
                            height: Dimensions.heightSize * 0.55,
                            margin: EdgeInsets.only(
                              top: Dimensions.heightSize,
                              bottom: Dimensions.heightSize * 1.5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                Dimensions.radius,
                              ),
                              color: Colors.grey.shade400,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Enter your transaction Pin to authorize ths transaction',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 16),
                        PinInputFieldWidget(
                          onChanged: (v) {
                            controller.setOtp(v);
                          },
                        ),
                        const SizedBox(height: 20),
                        InkWell(
                          onTap: () {
                            Get.toNamed(Routes.verEmalPinScreen);
                          },
                          child: const Text(
                            "Forgot PIN?, Reset here",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                        ),
                        const SizedBox(height: 20),

                         InkWell(
                           onTap: () {
                            Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) =>resetPinPage.ResetPinPage()));
                          },
                          child: const Text(
                            "Reset Pin",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                        ),
                        const SizedBox(height: 40),
                        _buttonProceedWidget(context)
                      ]),
                ));
          });
        });
  }
}
