import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/custom_style.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/userProviders/dataProvider.dart';
import 'package:qrpay/userProviders/educationProvider.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/drawer/pn/resetPinProv.dart' as resetPinPage;

class NgnEducationWidget extends StatefulWidget {
  final EducationProvider educationProvider;
  final TextEditingController phoneNumberController;
  final TextEditingController profileIdController;

  const NgnEducationWidget({
    super.key,
    required this.educationProvider,
    required this.phoneNumberController,
    required this.profileIdController,
  });

  @override
  State<NgnEducationWidget> createState() => _NgnEducationWidgetState();
}

class _NgnEducationWidgetState extends State<NgnEducationWidget> {
  String selectedEducationType = '';
  String selectedPaymentType = '';
  EducationPayment? selectedPayment;
  String _pin = '';
  
  bool _canPurchase() {
    return selectedPayment != null &&
        widget.phoneNumberController.text.isNotEmpty &&
        widget.profileIdController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<EducationProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(Dimensions.heightSize),

            // Education Type Selection
            CustomTitleHeadingWidget(
              text: "Select Education Type",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            provider.educationProviders.isEmpty
                ? const Center(child: Text('No education providers available'))
                : InputDropDown(
                    itemsList: provider.educationProviders
                        .map((provider) => provider.name)
                        .toList(),
                    selectMethod: RxString(selectedEducationType),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedEducationType = value;
                          selectedPaymentType = '';
                          selectedPayment = null;
                        });

                        // Find the selected provider key
                        final selectedProvider = provider.educationProviders
                            .firstWhere((provider) => provider.name == value);
                        print(
                            "this is the provider key ${selectedProvider.key}");
                        // Load payments for selected education type
                        provider.getEducationPayments(selectedProvider.key);
                      }
                    },
                  ),

            verticalSpace(Dimensions.heightSize),

            // Payment Type Selection (shows after education type is selected)
            if (selectedEducationType.isNotEmpty) ...[
              CustomTitleHeadingWidget(
                text: "Select Payment Type",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),
              provider.isPaymentLoading
                  ? const Center(child: CircularProgressIndicator())
                  : provider.educationPayments.isEmpty
                      ? const Center(
                          child: Text('No payment options available'))
                      : InputDropDown(
                          itemsList: provider.educationPayments
                              .map((payment) => payment.name)
                              .toList(),
                          selectMethod: RxString(selectedPaymentType),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedPaymentType = value;
                                selectedPayment = provider.educationPayments
                                    .firstWhere(
                                        (payment) => payment.name == value);
                              });
                            }
                          },
                        ),
            ],

            verticalSpace(Dimensions.heightSize),

            // Amount Display (shows selected payment amount)
            if (selectedPayment != null) ...[
              CustomTitleHeadingWidget(
                text: "Amount",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),
              Container(
                padding: EdgeInsets.all(Dimensions.paddingSize),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Get.isDarkMode
                        ? CustomColor.primaryDarkTextColor.withOpacity(0.2)
                        : CustomColor.primaryTextColor.withOpacity(0.2),
                  ),
                  borderRadius: BorderRadius.circular(Dimensions.radius),
                ),
                child: Text(
                  '₦${selectedPayment!.variationAmount}',
                  style: CustomStyle.darkHeading4TextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    color: CustomColor.primaryLightColor,
                  ),
                ),
              ),
            ],

            verticalSpace(Dimensions.heightSize),

            // Phone Number Input
            CustomTitleHeadingWidget(
              text: "Phone Number",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            PrimaryTextInputWidget(
              controller: widget.phoneNumberController,
              labelText: "Enter phone number",
              // hintText: "08012345678",
              keyboardType: TextInputType.phone,
            ),

            verticalSpace(Dimensions.heightSize),

            // Profile ID Input
            CustomTitleHeadingWidget(
              text: "Profile ID / Registration Number",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            PrimaryTextInputWidget(
              controller: widget.profileIdController,
              labelText: "Enter profile ID or registration number",
              // hintText: "e.g., Registration number, Profile ID",
            ),

            verticalSpace(Dimensions.heightSize * 2),

            // Purchase Button
            provider.isPurchasing
                ? const Center(child: CircularProgressIndicator())
                : PrimaryButton(
                    title: "Purchase Education Pin".tr,
                    onPressed: _canPurchase()
                        ? () {
                            final selectedProvider = provider.educationProviders
                                .firstWhere((p) => p.name == selectedEducationType);
                            _showPinBottomSheet(
                                context, provider, selectedProvider.key, selectedPayment!);
                          }
                        : () {},
                  ),

            // Error Message
            if (provider.errorMessage.isNotEmpty) ...[
              verticalSpace(Dimensions.heightSize),
              Container(
                padding: EdgeInsets.all(Dimensions.paddingSize),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(Dimensions.radius),
                  border: Border.all(color: Colors.red.withOpacity(0.3)),
                ),
                child: Text(
                  provider.errorMessage,
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: Dimensions.headingTextSize4,
                  ),
                ),
              ),
            ],

            // Success Message & PIN Display
            if (provider.purchaseResponse != null) ...[
              verticalSpace(Dimensions.heightSize),
              Container(
                padding: EdgeInsets.all(Dimensions.paddingSize),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(Dimensions.radius),
                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Purchase Successful!",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: Dimensions.headingTextSize3,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    verticalSpace(Dimensions.heightSize * 0.5),
                    Text(
                      "Product: ${provider.purchaseResponse!.productName}",
                      style: TextStyle(
                        color: Colors.green.shade700,
                        fontSize: Dimensions.headingTextSize4,
                      ),
                    ),
                    verticalSpace(Dimensions.heightSize * 0.3),
                    Text(
                      "Transaction ID: ${provider.purchaseResponse!.transactionId}",
                      style: TextStyle(
                        color: Colors.green.shade700,
                        fontSize: Dimensions.headingTextSize4,
                      ),
                    ),
                    verticalSpace(Dimensions.heightSize * 0.3),
                    Container(
                      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius:
                            BorderRadius.circular(Dimensions.radius * 0.5),
                      ),
                      child: Text(
                        provider.purchaseResponse!.pin,
                        style: TextStyle(
                          color: Colors.green.shade800,
                          fontSize: Dimensions.headingTextSize3,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Future<void> _purchaseEducation(EducationProvider provider, String billType,
      EducationPayment payment, String pin) async {
    final success = await provider.purchaseEducation(
      payment: payment.variationCode,
      billType: billType,
      amount: payment.variationAmount,
      phoneNumber: widget.phoneNumberController.text,
      profileId: widget.profileIdController.text,
      pin: pin,
    );

    if (success) {
      // Clear the form
      setState(() {
        selectedEducationType = '';
        selectedPaymentType = '';
        selectedPayment = null;
      });
      widget.phoneNumberController.clear();
      widget.profileIdController.clear();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Education purchase successful!'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showPinBottomSheet(BuildContext context, EducationProvider provider,
      String billType, EducationPayment payment) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext bottomSheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
            left: Dimensions.paddingSize,
            right: Dimensions.paddingSize,
            top: Dimensions.paddingSize,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    color: Colors.grey.shade400,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Enter your transaction PIN to authorize this purchase',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              PinInputFieldWidget(
                onChanged: (v) {
                  _pin = v;
                },
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.verEmalPinScreen);
                },
                child: const Text(
                  "Forgot PIN?, Reset here",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => resetPinPage.ResetPinPage()),
                  );
                },
                child: const Text(
                  "Reset Pin",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 40),
              PrimaryButton(
                title: "Complete Purchase",
                onPressed: () async {
                  if (_pin.length == 4) {
                    Navigator.pop(bottomSheetContext);
                    await _purchaseEducation(provider, billType, payment, _pin);
                  }
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
