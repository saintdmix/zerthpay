import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/custom_style.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/userProviders/electricityProvider.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/drawer/pn/resetPinProv.dart' as resetPinPage;

// class NgnElectricityWidget extends StatefulWidget {
//   final ElectricityProvider electricityProvider;
//   final TextEditingController meterNumberController;
//   final TextEditingController amountController;

//   const NgnElectricityWidget({
//     Key? key,
//     required this.electricityProvider,
//     required this.meterNumberController,
//     required this.amountController,
//   }) : super(key: key);

//   @override
//   State<NgnElectricityWidget> createState() => _NgnElectricityWidgetState();
// }

// class _NgnElectricityWidgetState extends State<NgnElectricityWidget> {
//   String selectedProvider = '';
//   String selectedMeterType = '';
//   bool meterVerified = false;
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

//   @override
//   void initState() {
//     super.initState();
//     selectedMeterType = 'prepaid';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ElectricityProvider>(
//       builder: (context, provider, child) {
//         return Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               verticalSpace(Dimensions.heightSize),

//               // Electricity Provider Dropdown
//               CustomTitleHeadingWidget(
//                 text: "Select Electricity Provider",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               provider.electricityProviders.isEmpty
//                   ? const CustomLoadingAPI()
//                   : InputDropDown(
//                       itemsList: provider.electricityProviders.values.toList(),
//                       selectMethod: RxString(selectedProvider),
//                       onChanged: (value) {
//                         if (value != null) {
//                           setState(() {
//                             selectedProvider = value;
//                             meterVerified = false;
//                           });
//                         }
//                       },
//                     ),

//               verticalSpace(Dimensions.heightSize),

//               // Meter Type Dropdown
//               CustomTitleHeadingWidget(
//                 text: "Meter Type",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               InputDropDown(
//                 itemsList: const ['Prepaid', 'Postpaid'],
//                 selectMethod: RxString(selectedMeterType.capitalize!),
//                 onChanged: (value) {
//                   if (value != null) {
//                     setState(() {
//                       selectedMeterType = value.toLowerCase();
//                       meterVerified = false;
//                     });
//                   }
//                 },
//               ),

//               verticalSpace(Dimensions.heightSize),

//               // Meter Number Input
//               CustomTitleHeadingWidget(
//                 text: "Meter Number",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               // PrimaryTextInputWidget(
//               //   controller: widget.meterNumberController,
//               //   labelText: "Meter Number",
//               //   suffixIcon: Container(
//               //     margin: EdgeInsets.all(Dimensions.heightSize * 0.5),
//               //     // child:
//               //   ),
//               // ),
//                             verticalSpace(Dimensions.heightSize * 0.5),

//                PrimaryTextInputWidget(
//                 controller: widget.meterNumberController,
//                 labelText: "Meter Number",
//               ),

//               PrimaryButton(
//                 title: provider.isVerifying ? "Verifying..." : "Verify",
//                 onPressed: () => provider.isVerifying
//                     ? null
//                     : () async {
//                         if (widget.meterNumberController.text.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please enter meter number",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         if (selectedProvider.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please select electricity provider",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         // Get provider key from selected provider name
//                         String providerKey = provider
//                             .electricityProviders.entries
//                             .firstWhere(
//                                 (entry) => entry.value == selectedProvider)
//                             .key;

//                         bool success = await provider.verifyMeterNumber(
//                           meterNumber: widget.meterNumberController.text,
//                           serviceCategoryId: providerKey,
//                           meterType: selectedMeterType,
//                         );

//                         if (success) {
//                           setState(() {
//                             meterVerified = true;
//                           });
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Meter verified successfully",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                         } else {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Failed to verify meter",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                         }
//                       },
//                 // borderRadiusSize: Dimensions.radius * 0.7,
//                 fontWeight: FontWeight.w600,
//               ),
//               // Customer Details (shown after verification)
//               if (meterVerified &&
//                   provider.meterVerificationData.isNotEmpty) ...[
//                 verticalSpace(Dimensions.heightSize),
//                 Container(
//                   padding: EdgeInsets.all(Dimensions.paddingSize),
//                   decoration: BoxDecoration(
//                     color: Get.isDarkMode
//                         ? CustomColor.primaryDarkScaffoldBackgroundColor
//                         : CustomColor.whiteColor,
//                     borderRadius: BorderRadius.circular(Dimensions.radius),
//                     border: Border.all(
//                       color: CustomColor.primaryLightColor.withOpacity(0.2),
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Customer Details",
//                         style: CustomStyle.darkHeading4TextStyle.copyWith(
//                           fontWeight: FontWeight.w600,
//                           color: CustomColor.primaryLightColor,
//                         ),
//                       ),
//                       verticalSpace(Dimensions.heightSize * 0.5),
//                       _buildDetailRow(
//                           "Customer Name",
//                           provider.meterVerificationData['Customer_Name'] ??
//                               'N/A'),
//                       _buildDetailRow(
//                           "Account Number",
//                           provider.meterVerificationData['Account_Number'] ??
//                               'N/A'),
//                       _buildDetailRow(
//                           "Meter Type",
//                           provider.meterVerificationData['Meter_Type'] ??
//                               'N/A'),
//                       _buildDetailRow("Address",
//                           provider.meterVerificationData['Address'] ?? 'N/A'),
//                       _buildDetailRow("District",
//                           provider.meterVerificationData['District'] ?? 'N/A'),
//                       if (provider.meterVerificationData['Outstanding'] != null)
//                         _buildDetailRow("Outstanding",
//                             "₦${provider.meterVerificationData['Outstanding'].toString()}"),
//                     ],
//                   ),
//                 ),
//               ],

//               verticalSpace(Dimensions.heightSize),

//               // Amount Input
//               CustomTitleHeadingWidget(
//                 text: "Amount",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               PrimaryTextInputWidget(
//                 controller: widget.amountController,
//                 labelText: "Amount",
//               ),

//               verticalSpace(Dimensions.heightSize * 1.5),

//               // Pay Bill Button
//               PrimaryButton(
//                 title: provider.isPaying ? "Processing..." : "Pay Bill",
//                 onPressed: () => provider.isPaying
//                     ? null
//                     : () async {
//                         if (widget.meterNumberController.text.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please enter meter number",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         if (widget.amountController.text.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please enter amount",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         if (!meterVerified) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please verify meter number first",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         // Get provider key from selected provider name
//                         String providerKey = provider
//                             .electricityProviders.entries
//                             .firstWhere(
//                                 (entry) => entry.value == selectedProvider)
//                             .key;

//                         bool success = await provider.payElectricityBill(
//                           serviceCategoryId: providerKey,
//                           amount: widget.amountController.text,
//                           meterNumber: widget.meterNumberController.text,
//                           vendType: selectedMeterType,
//                         );

//                         if (success) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Bill payment successful",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );

//                           // Clear form after successful payment
//                           widget.meterNumberController.clear();
//                           widget.amountController.clear();
//                           setState(() {
//                             meterVerified = false;
//                             selectedProvider = '';
//                           });
//                         } else {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Payment failed",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                         }
//                       },
//               ),

//               verticalSpace(Dimensions.heightSize * 2),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: Dimensions.heightSize * 0.3),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             flex: 2,
//             child: Text(
//               "$label:",
//               style: CustomStyle.darkHeading5TextStyle.copyWith(
//                 color: Get.isDarkMode
//                     ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                     : CustomColor.primaryTextColor.withOpacity(0.7),
//               ),
//             ),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               value,
//               style: CustomStyle.darkHeading5TextStyle.copyWith(
//                 fontWeight: FontWeight.w600,
//                 color: Get.isDarkMode
//                     ? CustomColor.primaryDarkTextColor
//                     : CustomColor.primaryTextColor,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class NgnElectricityWidget extends StatefulWidget {
  final ElectricityProvider electricityProvider;
  final TextEditingController meterNumberController;
  final TextEditingController amountController;

  const NgnElectricityWidget({
    super.key,
    required this.electricityProvider,
    required this.meterNumberController,
    required this.amountController,
  });

  @override
  State<NgnElectricityWidget> createState() => _NgnElectricityWidgetState();
}

class _NgnElectricityWidgetState extends State<NgnElectricityWidget> {
  String selectedProvider = '';
  String selectedMeterType = '';
  bool meterVerified = false;
  String _pin = '';
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    selectedMeterType = 'prepaid';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ElectricityProvider>(
      builder: (context, provider, child) {
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(Dimensions.heightSize),

              // Electricity Provider Dropdown
              CustomTitleHeadingWidget(
                text: "Select Electricity Provider",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),

              provider.electricityProviders.isEmpty
                  ? const CustomLoadingAPI()
                  : InputDropDown(
                      itemsList: provider.electricityProviders.values.toList(),
                      selectMethod: RxString(selectedProvider),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedProvider = value;
                            meterVerified = false;
                          });
                        }
                      },
                    ),

              verticalSpace(Dimensions.heightSize),

              // Meter Type Dropdown
              CustomTitleHeadingWidget(
                text: "Meter Type",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),

              InputDropDown(
                itemsList: const ['Prepaid', 'Postpaid'],
                selectMethod: RxString(selectedMeterType.capitalize!),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedMeterType = value.toLowerCase();
                      meterVerified = false;
                    });
                  }
                },
              ),

              verticalSpace(Dimensions.heightSize),

              // Meter Number Input
              CustomTitleHeadingWidget(
                text: "Meter Number",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),

              PrimaryTextInputWidget(
                controller: widget.meterNumberController,
                labelText: "Meter Number",
              ),

              verticalSpace(Dimensions.heightSize * 0.5),

              // FIXED: Verify Button
            // FIXED: Verify Button
PrimaryButton(
  title: provider.isVerifying ? "Verifying..." : "Verify",
  onPressed:  () async {
    if (widget.meterNumberController.text.isEmpty) {
      StatusScreen.show(
        ifSuccess: false,
        context: context,
        subTitle: "Please enter meter number",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
      return;
    }

    if (selectedProvider.isEmpty) {
      StatusScreen.show(
        ifSuccess: false,
        context: context,
        subTitle: "Please select electricity provider",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
      return;
    }

    // Get provider key from selected provider name
    String providerKey = provider
        .electricityProviders.entries
        .firstWhere(
            (entry) => entry.value == selectedProvider)
        .key;

    bool success = await provider.verifyMeterNumber(
      meterNumber: widget.meterNumberController.text,
      serviceCategoryId: providerKey,
      meterType: selectedMeterType,
    );

    if (success) {
      setState(() {
        meterVerified = true;
      });
      StatusScreen.show(
        context: context,
        subTitle: "Meter verified successfully",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
    } else {
      setState(() {
        meterVerified = false;
      });
      StatusScreen.show(
        ifSuccess: false,
        context: context,
        subTitle: provider.meterVerificationData['error'] ?? "Failed to verify meter",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
    }
  },
  fontWeight: FontWeight.w600,
),

              // Customer Details (shown after verification)
              if (meterVerified &&
                  provider.meterVerificationData.isNotEmpty) ...[
                verticalSpace(Dimensions.heightSize),
                Container(
                  padding: EdgeInsets.all(Dimensions.paddingSize),
                  decoration: BoxDecoration(
                    color: Get.isDarkMode
                        ? CustomColor.primaryDarkScaffoldBackgroundColor
                        : CustomColor.whiteColor,
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: CustomColor.primaryLightColor.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Customer Details",
                        style: CustomStyle.darkHeading4TextStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          color: CustomColor.primaryLightColor,
                        ),
                      ),
                      verticalSpace(Dimensions.heightSize * 0.5),
                      _buildDetailRow(
                          "Customer Name",
                          provider.meterVerificationData['Customer_Name'] ??
                              'N/A'),
                      _buildDetailRow(
                          "Account Number",
                          provider.meterVerificationData['Account_Number'] ??
                              'N/A'),
                      _buildDetailRow(
                          "Meter Type",
                          provider.meterVerificationData['Meter_Type'] ??
                              'N/A'),
                      _buildDetailRow("Address",
                          provider.meterVerificationData['Address'] ?? 'N/A'),
                      _buildDetailRow("District",
                          provider.meterVerificationData['District'] ?? 'N/A'),
                      if (provider.meterVerificationData['Outstanding'] != null)
                        _buildDetailRow("Outstanding",
                            "₦${provider.meterVerificationData['Outstanding'].toString()}"),
                    ],
                  ),
                ),
              ],

              verticalSpace(Dimensions.heightSize),

              // Amount Input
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

              PrimaryTextInputWidget(
                controller: widget.amountController,
                labelText: "Amount",
              ),

              verticalSpace(Dimensions.heightSize * 1.5),

            
PrimaryButton(
  title: provider.isPaying ? "Processing..." : "Pay Bill",
  onPressed: (!meterVerified || provider.isPaying) ? (){} : () {
    if (_canPayBill()) {
      _showPinBottomSheet(context, provider);
    }
  },
),
              verticalSpace(Dimensions.heightSize * 2),
            ],
          ),
        );
      },
    );
  }

  bool _canPayBill() {
    if (widget.meterNumberController.text.isEmpty) {
      StatusScreen.show(
        ifSuccess: false,
        context: context,
        subTitle: "Please enter meter number",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
      return false;
    }

    if (widget.amountController.text.isEmpty) {
      StatusScreen.show(
        ifSuccess: false,
        context: context,
        subTitle: "Please enter amount",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
      return false;
    }

    if (!meterVerified) {
      StatusScreen.show(
        ifSuccess: false,
        context: context,
        subTitle: "Please verify meter number first",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
      return false;
    }

    return true;
  }

  void _showPinBottomSheet(BuildContext context, ElectricityProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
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
                'Enter your transaction PIN to authorize this payment',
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
                title: "Complete Payment",
                onPressed: () async {
                  if (_pin.length == 4) {
                    Navigator.pop(context);
                    
                    // Get provider key from selected provider name
                    String providerKey = provider
                        .electricityProviders.entries
                        .firstWhere(
                            (entry) => entry.value == selectedProvider)
                        .key;

                    bool success = await provider.payElectricityBill(
                      serviceCategoryId: providerKey,
                      amount: widget.amountController.text,
                      meterNumber: widget.meterNumberController.text,
                      vendType: selectedMeterType,
                    );

                    if (success) {
                      StatusScreen.show(
                        context: context,
                        subTitle: "Bill payment successful",
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      );

                      // Clear form after successful payment
                      widget.meterNumberController.clear();
                      widget.amountController.clear();
                      setState(() {
                        meterVerified = false;
                        selectedProvider = '';
                      });
                    } else {
                      StatusScreen.show(
                        ifSuccess: false,
                        context: context,
                        subTitle: "Payment failed, Check Your Balance",
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      );
                    }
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

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: Dimensions.heightSize * 0.3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              "$label:",
              style: CustomStyle.darkHeading5TextStyle.copyWith(
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor.withOpacity(0.7),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: CustomStyle.darkHeading5TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor
                    : CustomColor.primaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
