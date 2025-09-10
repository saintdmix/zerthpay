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
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/drawer/pn/resetPinProv.dart' as resetPinPage;

class NgnDataTopupWidget extends StatefulWidget {
  final TextEditingController phoneNumberController;

  const NgnDataTopupWidget({
    super.key,
    required this.phoneNumberController,
  });

  @override
  State<NgnDataTopupWidget> createState() => _NgnDataTopupWidgetState();
}

class _NgnDataTopupWidgetState extends State<NgnDataTopupWidget> {
  String _pin = '';
  bool _hasPhoneNumber = false;

  @override
  void initState() {
    super.initState();
    // Load networks when widget initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DataTopupProvider>().getNetworks();
    });
    
    // Listen to phone number changes
    widget.phoneNumberController.addListener(_onPhoneNumberChanged);
    _hasPhoneNumber = widget.phoneNumberController.text.isNotEmpty;
  }

  @override
  void dispose() {
    widget.phoneNumberController.removeListener(_onPhoneNumberChanged);
    super.dispose();
  }

  void _onPhoneNumberChanged() {
    setState(() {
      _hasPhoneNumber = widget.phoneNumberController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DataTopupProvider>(
      builder: (context, dataProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(Dimensions.heightSize),

            // Network Selection
            CustomTitleHeadingWidget(
              text: "Select Network",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            dataProvider.isNetworksLoading
                ? const CustomLoadingAPI()
                : InputDropDown(
                    itemsList: dataProvider.networks.values.toList(),
                    selectMethod: RxString(dataProvider.selectedNetworkName),
                    onChanged: (value) {
                      if (value != null) {
                        // Find the network ID for the selected name
                        final networkId = dataProvider.networks.entries
                            .firstWhere((entry) => entry.value == value)
                            .key;
                        dataProvider.selectNetwork(networkId, value);
                      }
                    },
                  ),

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
              keyboardType: TextInputType.phone,
            ),

            // Data Bundles Selection
            if (dataProvider.selectedNetworkId.isNotEmpty) ...[
              verticalSpace(Dimensions.heightSize),
              CustomTitleHeadingWidget(
                text: "Select Data Bundle",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),
              dataProvider.isBundlesLoading
                  ? const CustomLoadingAPI()
                  : dataProvider.bundles.isEmpty
                      ? Text(
                          "No bundles available for selected network",
                          style: CustomStyle.darkHeading4TextStyle.copyWith(
                            color: Colors.red,
                          ),
                        )
                      : Column(
                          children: [
                            InputDropDown(
                              itemsList: dataProvider.bundles
                                  .map((bundle) => bundle.name)
                                  .toList(),
                              selectMethod: RxString(
                                dataProvider.selectedBundle?.name ?? '',
                              ),
                              onChanged: (value) {
                                if (value != null) {
                                  final bundle = dataProvider.bundles
                                      .firstWhere((b) => b.name == value);
                                  dataProvider.selectBundle(bundle);
                                }
                              },
                            ),

                            // Show selected bundle details
                            if (dataProvider.selectedBundle != null) ...[
                              verticalSpace(Dimensions.heightSize * 0.5),
                              Container(
                                padding: EdgeInsets.all(Dimensions.paddingSize),
                                decoration: BoxDecoration(
                                  color: Get.isDarkMode
                                      ? CustomColor
                                          .primaryDarkScaffoldBackgroundColor
                                      : CustomColor.whiteColor,
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radius,
                                  ),
                                  border: Border.all(
                                    color: CustomColor.primaryLightColor
                                        .withOpacity(0.2),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Bundle Details",
                                      style: CustomStyle.darkHeading4TextStyle
                                          .copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Get.isDarkMode
                                            ? CustomColor.primaryDarkTextColor
                                            : CustomColor.primaryTextColor,
                                      ),
                                    ),
                                    verticalSpace(Dimensions.heightSize * 0.3),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Amount:",
                                          style: CustomStyle
                                              .lightHeading4TextStyle
                                              .copyWith(
                                            color: Get.isDarkMode
                                                ? CustomColor
                                                    .primaryDarkTextColor
                                                    .withOpacity(0.7)
                                                : CustomColor.primaryTextColor
                                                    .withOpacity(0.7),
                                          ),
                                        ),
                                        Text(
                                          "₦${dataProvider.selectedBundle!.variationAmount}",
                                          style: CustomStyle
                                              .darkHeading4TextStyle
                                              .copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: CustomColor.primaryTextColor
                                            
                                      ,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
            ],

            // Error Message
            if (dataProvider.errorMessage.isNotEmpty) ...[
              verticalSpace(Dimensions.heightSize * 0.5),
              Container(
                padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
                ),
                child: Text(
                  dataProvider.errorMessage,
                  style: CustomStyle.lightHeading4TextStyle.copyWith(
                    color: Colors.red,
                  ),
                ),
              ),
            ],

            // Purchase Button
            if (dataProvider.selectedBundle != null && _hasPhoneNumber) ...[
              verticalSpace(Dimensions.heightSize),
              PrimaryButton(
                title: dataProvider.isPurchasing
                    ? "Processing..."
                    : "Purchase Data",
                onPressed: dataProvider.isPurchasing
                    ? () {}
                    : () => _showPinBottomSheet(
                          context,
                          dataProvider,
                          phoneNumber: widget.phoneNumberController.text,
                        ),
              ),
            ],

            verticalSpace(Dimensions.heightSize * 2),
          ],
        );
      },
    );
  }

  void _handlePurchase(DataTopupProvider dataProvider,
      {required String pin, required String phoneNumber}) async {
    final result = await dataProvider.purchaseBundle(
      phoneNumber,
      pin: pin,
    );

    if (result != null) {
      _showSuccessDialog(result);
    } else {
      _showSnackBar(
        dataProvider.errorMessage.isNotEmpty
            ? dataProvider.errorMessage
            : "Purchase failed",
        isError: true,
      );
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessDialog(PurchaseResponse response) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Purchase Successful"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Transaction ID: ${response.requestId}"),
            Text("Amount: ₦${response.amount}"),
            Text("Status: ${response.responseDescription}"),
            Text("Date: ${response.transactionDate}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Clear form
              widget.phoneNumberController.clear();
              context.read<DataTopupProvider>().clearSelection();
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void _showPinBottomSheet(BuildContext context, DataTopupProvider dataProvider,
      {required String phoneNumber}) {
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
                    _handlePurchase(dataProvider,
                        pin: _pin, phoneNumber: phoneNumber);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter a valid 4-digit PIN"),
                        backgroundColor: Colors.red,
                      ),
                    );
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
