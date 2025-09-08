import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/drawer/pin_controller.dart';
import 'package:qrpay/controller/profile/update_kyc_controller.dart';
import 'package:qrpay/controller/profile/update_profile_controller.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';

import '../../../backend/utils/custom_loading_api.dart';
import '../../../backend/utils/custom_snackbar.dart';
import '../../../controller/categories/withdraw_controller/withdraw_controller.dart';
import '../../../language/english.dart';
import '../../../routes/routes.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/size.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/others/customInput_widget.dart/withdraw_keyboard_widget.dart';
import '../../../widgets/text_labels/title_heading4_widget.dart';

class WithdrawScreen extends StatelessWidget { 
   final bool autoFill;

  WithdrawScreen({super.key,this.autoFill = false });

  final controller = Get.put(WithdrawController());
  final pController = Get.put(PinController());
  final profController = Get.put(UpdateProfileController());
  final ycController = Get.put(UpdateKycController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.withdraw),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        WithdrawKeyboardWidget(
          isLoading: controller.isInsertLoading.obs,
          buttonText: Strings.withdraw,
          onTap: () {
            
            try {
              debugPrint('Withdraw button tapped');
              debugPrint('Amount: ${controller.amountTextController.text}');
              debugPrint('Selected Currency Alias: ${controller.selectedCurrencyAlias.value}');
              debugPrint('Selected Currency Type: ${controller.selectedCurrencyType.value}');
              
              if (controller.amountTextController.text.isEmpty || controller.amountTextController.text == '0.0') {
                CustomSnackBar.error('Please enter an amount');
                return;
              }
              
              double? amount = double.tryParse(controller.amountTextController.text);
              if (amount == null || amount <= 0) {
                CustomSnackBar.error('Please enter a valid amount');
                return;
              }
              
              if (controller.selectedCurrencyAlias.value.isEmpty) {
                CustomSnackBar.error('Please select a withdrawal method');
                return;
              }
              
              if (controller.selectedCurrencyType.value.contains("AUTOMATIC")) {
                if (controller.selectedCurrencyAlias.value.contains('flutterwave')) {
                  controller.automaticPaymentFlutterwaveInsertProcess(autoFill);
                } else if (controller.selectedCurrencyAlias.value.contains('zerth')) {
                  // Check if KYC data is available
                  try {
                    final kycStatus = ycController.kycModelData.data?.kycStatus;
                    if (kycStatus == 0) {
                      CustomSnackBar.error("Please submit kyc information!");
                      Get.toNamed(Routes.updateKycScreen);
                    } else if (kycStatus == 2) {
                      CustomSnackBar.error("Kyc information is not yet verified!");
                    } else if (profController.profileModel.data?.user.pin != null) {
                      controller.automaticPaymentSafeHavenInsertProcess(autoFill);
                    } else {
                      _createPinSheet(context);
                    }
                  } catch (e) {
                    // KYC data not initialized, assume need to create PIN
                    debugPrint('KYC data not available: $e');
                    if (profController.profileModel.data?.user.pin != null) {
                      controller.automaticPaymentSafeHavenInsertProcess(autoFill);
                    } else {
                      _createPinSheet(context);
                    }
                  }
                } else {
                  CustomSnackBar.error('Unsupported automatic payment method');
                }
              } else {
                controller.manualPaymentGetGatewaysProcess(autoFill);
              }
            } catch (e) {
              debugPrint('Error in withdraw button onTap: $e');
              CustomSnackBar.error('An error occurred. Please try again.');
            }
          },
        ),
      ],
    );
  }

  _createPinSheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return SingleChildScrollView(
            child: SizedBox(
              height: 750,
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
                        'Create transaction PIN',
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'You need to create a transaction PIN to authorize your transactions, Enter your 4-digit PIN to continue. Please this PIN will be used for all future withdrawals. Keep it safe!',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 16),
                      const TitleHeading4Widget(
                        text: 'New PIN',
                        fontWeight: FontWeight.w600,
                      ),
                      verticalSpace(7),
                      PinInputFieldWidget(
                        onChanged: (v) {
                          pController.setNewPin(v);
                        },
                      ),
                      verticalSpace(Dimensions.heightSize),
                      const TitleHeading4Widget(
                        text: 'Confirm PIN',
                        fontWeight: FontWeight.w600,
                      ),
                      verticalSpace(7),
                      PinInputFieldWidget(
                        onChanged: (v) {
                          pController.setConfirmPin(v);
                        },
                      ),
                      const SizedBox(height: 20),
                      _buttonWidget(context, pController)
                    ]),
              ),
            ),
          );
        });
  }

  _buttonWidget(BuildContext context, PinController controller) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 2),
      child: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                onPressed: () {
                  if (controller.newPin != controller.confirmPin) {
                    CustomSnackBar.error(
                        'New PIN and confirm PIN does not match');
                  } else {
                    controller.createPinProcess().then((value) {
                      if (context.mounted) {
                        CustomSnackBar.success(
                            controller.pnSuccess.success!.first);
                      }

                      profController.getProfileData();
                    });
                  }
                  Navigator.pop(context);
                },
                title: "Create PIN",
              ),
      ),
    );
  }
}
