// ngn_insurance_widget.dart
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
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';

import 'package:qrpay/userProviders/insuranceProvider.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/drawer/pn/resetPinProv.dart' as resetPinPage;

class NgnInsuranceWidget extends StatefulWidget {
  final InsuranceProvider insuranceProvider;
  final TextEditingController phoneNumberController;
  final TextEditingController emailController;

  const NgnInsuranceWidget({
    super.key,
    required this.insuranceProvider,
    required this.phoneNumberController,
    required this.emailController,
  });

  @override
  State<NgnInsuranceWidget> createState() => _NgnInsuranceWidgetState();
}

class _NgnInsuranceWidgetState extends State<NgnInsuranceWidget> {
  final TextEditingController insuredNameController = TextEditingController();
  final TextEditingController chasisNumberController = TextEditingController();
  final TextEditingController plateNumberController = TextEditingController();
  final TextEditingController yearOfMakeController = TextEditingController();
  String _pin = '';

  String? selectedPackage;
  String? selectedVehicleMake;
  String? selectedVehicleModel;
  String? selectedColor;
  String? selectedState;
  String? selectedLga;
  String selectedAmount = '';

  @override
  void dispose() {
    insuredNameController.dispose();
    chasisNumberController.dispose();
    plateNumberController.dispose();
    yearOfMakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<InsuranceProvider>(
      builder: (context, provider, child) {
        final insuranceData = provider.insuranceData;

        if (insuranceData == null) {
          return const SizedBox();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(Dimensions.heightSize),

            // Insurance Package
            CustomTitleHeadingWidget(
              text: "Insurance Package",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),
            provider.isPackageLoading
                ? const CustomLoadingAPI()
                : InputDropDown(
                    itemsList: provider.insurancePackages
                        .map((package) =>
                            "${package.name} - ₦${package.variationAmount}")
                        .toList(),
                    selectMethod: RxString(selectedPackage ?? ''),
                    onChanged: (value) {
                      if (value != null) {
                        final package = provider.insurancePackages.firstWhere(
                          (p) => "${p.name} - ₦${p.variationAmount}" == value,
                        );
                        setState(() {
                          selectedPackage = value;
                          selectedAmount = package.variationAmount;
                        });
                      }
                    },
                  ),

            verticalSpace(Dimensions.heightSize),

            // Personal Information
            CustomTitleHeadingWidget(
              text: "Personal Information",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            // Insured Name
            PrimaryTextInputWidget(
              controller: insuredNameController,
              labelText: "Insured Name",
              // hintText: "Enter insured name",
            ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // Phone Number
            PrimaryTextInputWidget(
              controller: widget.phoneNumberController,
              labelText: "Phone Number",
              // hintText: "Enter phone number",
              keyboardType: TextInputType.phone,
            ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // Email
            PrimaryTextInputWidget(
              controller: widget.emailController,
              labelText: "Email Address",
              // hintText: "Enter email address",
              keyboardType: TextInputType.emailAddress,
            ),

            verticalSpace(Dimensions.heightSize),

            // Vehicle Information
            CustomTitleHeadingWidget(
              text: "Vehicle Information",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            // Vehicle Make
            CustomTitleHeadingWidget(
              text: "Vehicle Make",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.3),
            InputDropDown(
              itemsList: insuranceData.vehicleMakes
                  .map((make) => make.vehicleMakeName)
                  .toList(),
              selectMethod: RxString(selectedVehicleMake ?? ''),
              onChanged: (value) {
                if (value != null) {
                  final make = insuranceData.vehicleMakes.firstWhere(
                    (m) => m.vehicleMakeName == value,
                  );
                  setState(() {
                    selectedVehicleMake = value;
                    selectedVehicleModel = null; // Reset vehicle model
                  });
                  provider.getVehicleModels(make.vehicleMakeCode);
                }
              },
            ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // Vehicle Model
            CustomTitleHeadingWidget(
              text: "Vehicle Model",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.3),
            provider.isVehicleModelLoading
                ? const CustomLoadingAPI()
                : InputDropDown(
                    itemsList: provider.vehicleModels
                        .map((model) => model.vehicleModelName)
                        .toList(),
                    selectMethod: RxString(selectedVehicleModel ?? ''),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedVehicleModel = value;
                        });
                      }
                    },
                  ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // Vehicle Color
            CustomTitleHeadingWidget(
              text: "Vehicle Color",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.3),
            InputDropDown(
              itemsList: insuranceData.colors
                  .map((color) => color.colourName)
                  .toList(),
              selectMethod: RxString(selectedColor ?? ''),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedColor = value;
                  });
                }
              },
            ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // Year of Make
            PrimaryTextInputWidget(
              controller: yearOfMakeController,
              labelText: "Year of Make",
              // hintText: "Enter year of make",
              keyboardType: TextInputType.number,
            ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // Chassis Number
            PrimaryTextInputWidget(
              controller: chasisNumberController,
              labelText: "Chassis Number",
              // hintText: "Enter chassis number",
            ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // Plate Number
            PrimaryTextInputWidget(
              controller: plateNumberController,
              labelText: "Plate Number",
              // hintText: "Enter plate number",
            ),

            verticalSpace(Dimensions.heightSize),

            // Location Information
            CustomTitleHeadingWidget(
              text: "Location Information",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            // State
            CustomTitleHeadingWidget(
              text: "State",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.3),
            InputDropDown(
              itemsList:
                  insuranceData.states.map((state) => state.stateName).toList(),
              selectMethod: RxString(selectedState ?? ''),
              onChanged: (value) {
                if (value != null) {
                  final state = insuranceData.states.firstWhere(
                    (s) => s.stateName == value,
                  );
                  setState(() {
                    selectedState = value;
                    selectedLga = null; // Reset LGA
                  });
                  provider.getLgas(state.stateCode);
                }
              },
            ),

            verticalSpace(Dimensions.heightSize * 0.5),

            // LGA
            CustomTitleHeadingWidget(
              text: "Local Government Area (LGA)",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.3),
            provider.isLgaLoading
                ? const CustomLoadingAPI()
                : InputDropDown(
                    itemsList: provider.lgas.map((lga) => lga.lgaName).toList(),
                    selectMethod: RxString(selectedLga ?? ''),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedLga = value;
                        });
                      }
                    },
                  ),

            verticalSpace(Dimensions.heightSize),

            // Amount Display
            if (selectedAmount.isNotEmpty)
              Container(
                padding: EdgeInsets.all(Dimensions.paddingSize),
                decoration: BoxDecoration(
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkColor
                      : CustomColor.primaryLightColor,
                  borderRadius: BorderRadius.circular(Dimensions.radius),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Amount to Pay:",
                      style: CustomStyle.darkHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "₦$selectedAmount",
                      style: CustomStyle.darkHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        color: CustomColor.primaryTextColor,
                      ),
                    ),
                  ],
                ),
              ),

            verticalSpace(Dimensions.heightSize * 1.5),

            // Purchase Button
            provider.isPurchaseLoading
                ? const Center(child: CustomLoadingAPI())
                : PrimaryButton(
                    title: "Purchase Insurance".tr,
                    onPressed: _isFormValid()
                        ? () {
                            final insuranceData = provider.insuranceData!;
                            final selectedPackageObj =
                                provider.insurancePackages.firstWhere(
                              (p) =>
                                  "${p.name} - ₦${p.variationAmount}" ==
                                  selectedPackage,
                            );
                            final selectedVehicleMakeObj =
                                insuranceData.vehicleMakes.firstWhere(
                              (m) => m.vehicleMakeName == selectedVehicleMake,
                            );
                            final selectedVehicleModelObj =
                                provider.vehicleModels.firstWhere(
                              (m) => m.vehicleModelName == selectedVehicleModel,
                            );
                            final selectedColorObj =
                                insuranceData.colors.firstWhere(
                              (c) => c.colourName == selectedColor,
                            );
                            final selectedStateObj =
                                insuranceData.states.firstWhere(
                              (s) => s.stateName == selectedState,
                            );
                            final selectedLgaObj = provider.lgas.firstWhere(
                              (l) => l.lgaName == selectedLga,
                            );
                            _showPinBottomSheet(context, provider,
                                packageCode: selectedPackageObj.variationCode,
                                vehicleMakeCode:
                                    selectedVehicleMakeObj.vehicleMakeCode,
                                vehicleModelCode:
                                    selectedVehicleModelObj.vehicleModelCode,
                                colorCode: selectedColorObj.colourCode,
                                stateCode: selectedStateObj.stateCode,
                                lgaCode: selectedLgaObj.lgaCode);
                          }
                        : () {},
                    borderWidth: 1.75,
                  ),
                

            verticalSpace(Dimensions.heightSize * 2),
          ],
        );
      },
    );
  }

  bool _isFormValid() {
    return selectedPackage != null &&
        insuredNameController.text.isNotEmpty &&
        widget.phoneNumberController.text.isNotEmpty &&
        widget.emailController.text.isNotEmpty &&
        selectedVehicleMake != null &&
        selectedVehicleModel != null &&
        selectedColor != null &&
        yearOfMakeController.text.isNotEmpty &&
        chasisNumberController.text.isNotEmpty &&
        plateNumberController.text.isNotEmpty &&
        selectedState != null &&
        selectedLga != null;
  }

  void _purchaseInsurance(InsuranceProvider provider,
      {required String packageCode,
      required String vehicleMakeCode,
      required String vehicleModelCode,
      required String colorCode,
      required String stateCode,
      required String lgaCode,
      required String pin}) async {
    final result = await provider.purchaseInsurance(
      billType: 'ui-insure',
      phone: widget.phoneNumberController.text,
      packageCode: packageCode,
      insuredName: insuredNameController.text,
      chasisNumber: chasisNumberController.text,
      plateNumber: plateNumberController.text,
      vehicleMake: vehicleMakeCode,
      vehicleModel: vehicleModelCode,
      vehicleColor: colorCode,
      yearOfMake: yearOfMakeController.text,
      state: stateCode,
      lga: lgaCode,
      email: widget.emailController.text,
      amount: selectedAmount,
      pin: pin,
    );

    if (result != null) {
      StatusScreen.show(
        context: context,
        subTitle: "$result",
        onPressed: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
      );
    } else {
      StatusScreen.show(
        ifSuccess: false,
        context: context,
        subTitle: provider.errorMessage.isNotEmpty
            ? provider.errorMessage
            : "$result",
        onPressed: () {
          Navigator.of(context).pop();
        },
      );
    }
  }

  void _showPinBottomSheet(BuildContext context, InsuranceProvider provider,
      {required String packageCode,
      required String vehicleMakeCode,
      required String vehicleModelCode,
      required String colorCode,
      required String stateCode,
      required String lgaCode}) {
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
                    _purchaseInsurance(provider,
                        packageCode: packageCode,
                        vehicleMakeCode: vehicleMakeCode,
                        vehicleModelCode: vehicleModelCode,
                        colorCode: colorCode,
                        stateCode: stateCode,
                        lgaCode: lgaCode,
                        pin: _pin);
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
