// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/userProviders/airtimeProvider.dart';
import 'package:qrpay/userProviders/dataProvider.dart';
import 'package:qrpay/userProviders/educationProvider.dart';
import 'package:qrpay/userProviders/electricityProvider.dart';
import 'package:qrpay/userProviders/insuranceProvider.dart';
import 'package:qrpay/userProviders/tvProvider.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/views/categories/bill_pay/airtimeScreen.dart';
import 'package:qrpay/views/categories/bill_pay/dataScreen.dart';
import 'package:qrpay/views/categories/bill_pay/educationScreen.dart';
import 'package:qrpay/views/categories/bill_pay/electricityScreen.dart';
import 'package:qrpay/views/categories/bill_pay/insuranceScreen.dart';
import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';
import 'package:qrpay/widgets/admob/banner_ad_widget.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/widgets/inputs/primary_input_filed.dart';

import '../../../language/english.dart';
import '../../../merchantlib/widgets/others/custom_loading.dart';
import '../../../routes/routes.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/custom_style.dart';
import '../../../widgets/inputs/primary_text_input_widget.dart';
import '../../../widgets/others/congratulation_widget.dart';
import '../../../widgets/inputs/pn_nput_wdget.dart';
import '../../../widgets/text_labels/custom_title_heading_widget.dart';
import '../../drawer/pn/resetPinProv.dart' as resetPinPage;

class BillPayScreen extends StatefulWidget {
  const BillPayScreen({super.key});

  @override
  State<BillPayScreen> createState() => _BillPayScreenState();
}

class _BillPayScreenState extends State<BillPayScreen> {
  // Remove GetX controller and add these controllers
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController phoneNumberController =
      TextEditingController(); // Add this line
  final TextEditingController profileIdController =
      TextEditingController(); // Add this for education
  final TextEditingController emailController =
      TextEditingController(); // Add this line
  final TextEditingController meterNumberController =
      TextEditingController(); // Add this line

  PdfReceiptService receiptService = PdfReceiptService();
  String selectedCountry = '';
  String selectedBillType = '';
  @override
  void initState() {
    super.initState();
    selectedCountry = 'Nigeria';

    // Initialize providers when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final tvProvider = context.read<TvSubscriptionProvider>();
      tvProvider.getTvProviders();

      final dataProvider = context.read<DataTopupProvider>();

      final airtimeProvider = context.read<AirtimeProvider>();

      final educationProvider = context.read<EducationProvider>();

      final insuranceProvider = context.read<InsuranceProvider>();

      final electricityProvider =
          context.read<ElectricityProvider>(); // Add this line
      // Electricity providers will be loaded when electricity option is selected
    });
  }

// 3. Replace your build method with this (Change Consumer5 to Consumer6):
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.billPay),
        body: Consumer6<
            TvSubscriptionProvider,
            DataTopupProvider,
            AirtimeProvider,
            EducationProvider,
            InsuranceProvider,
            ElectricityProvider>(
          // Change Consumer5 to Consumer6
          builder: (context,
              tvProvider,
              dataProvider,
              airtimeProvider,
              educationProvider,
              insuranceProvider,
              electricityProvider,
              child) {
            // Add electricityProvider parameter
            return tvProvider.isProviderLoading ||
                    educationProvider.isLoading ||
                    insuranceProvider.isLoading ||
                    electricityProvider.isProviderLoading // Add this line
                ? const CustomLoadingAPI()
                : _bodyWidget(
                    context,
                    tvProvider,
                    dataProvider,
                    airtimeProvider,
                    educationProvider,
                    insuranceProvider,
                    electricityProvider); // Add electricityProvider parameter
          },
        ),
      ),
    );
  }

// 4. Replace your _bodyWidget method signature and the relevant parts:
  _bodyWidget(
      BuildContext context,
      TvSubscriptionProvider tvProvider,
      DataTopupProvider dataProvider,
      AirtimeProvider airtimeProvider,
      EducationProvider educationProvider,
      InsuranceProvider insuranceProvider,
      ElectricityProvider electricityProvider) {
    // Add electricityProvider parameter

    return RefreshIndicator(
      onRefresh: () async {
        await tvProvider.getTvProviders();
        if (selectedBillType == 'Data') {
          await dataProvider.getNetworks();
        } else if (selectedBillType == 'Airtime') {
          await airtimeProvider.getNetworks();
        } else if (selectedBillType == 'Education') {
          await educationProvider.getEducationProviders();
        } else if (selectedBillType == 'Insurance') {
          await insuranceProvider.getInsuranceProviders();
        } else if (selectedBillType == 'Electricity') {
          // Add this block
          await electricityProvider.getElectricityProviders();
        }
      },
      child: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal,
        ),
        children: [
          CustomTitleHeadingWidget(
            text: "Select Country",
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          InputDropDown(
            itemsList: const ['Nigeria'],
            selectMethod: RxString(selectedCountry),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedCountry = value;
                });
              }
            },
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          selectedCountry == 'Nigeria'
              ? CustomTitleHeadingWidget(
                  text: Strings.billType.tr,
                  style: CustomStyle.darkHeading4TextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Get.isDarkMode
                        ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                        : CustomColor.primaryTextColor,
                  ),
                )
              : const SizedBox(),
          verticalSpace(Dimensions.heightSize * 0.5),
          selectedCountry == 'Nigeria'
              ? InputDropDown(
                  itemsList: const [
                    'TV Subscription',
                    "Data",
                    "Airtime",
                    "Electricity",
                    "Education",
                    "Insurance"
                  ],
                  selectMethod: RxString(selectedBillType),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedBillType = value;
                      });
                      if (value == 'TV Subscription') {
                        tvProvider.getTvProviders();
                      } else if (value == 'Data') {
                        dataProvider.getNetworks();
                      } else if (value == 'Airtime') {
                        airtimeProvider.getNetworks();
                      } else if (value == 'Education') {
                        educationProvider.getEducationProviders();
                      } else if (value == 'Insurance') {
                        insuranceProvider.getInsuranceProviders();
                        insuranceProvider.getInsurancePackages('ui-insure');
                      } else if (value == 'Electricity') {
                        // Add this block
                        electricityProvider.getElectricityProviders();
                      }
                    }
                  },
                )
              : const SizedBox(),

          // TV Subscription Widget
          selectedCountry == 'Nigeria' && selectedBillType == 'TV Subscription'
              ? NgnTvSubscriptionWidget(
                  tvProvider: tvProvider,
                  cardNumberController: cardNumberController,
                  amountController: amountController,
                )
              : const SizedBox(),

          // Data Top-up Widget
          selectedCountry == 'Nigeria' && selectedBillType == 'Data'
              ? NgnDataTopupWidget(
                  phoneNumberController: phoneNumberController,
                )
              : const SizedBox(),

          // Airtime Top-up Widget
          selectedCountry == 'Nigeria' && selectedBillType == 'Airtime'
              ? NgnAirtimeTopupWidget(
                  phoneNumberController: phoneNumberController,
                  amountController: amountController,
                )
              : const SizedBox(),

          // Education Widget
          selectedCountry == 'Nigeria' && selectedBillType == 'Education'
              ? NgnEducationWidget(
                  educationProvider: educationProvider,
                  phoneNumberController: phoneNumberController,
                  profileIdController: profileIdController,
                )
              : const SizedBox(),

          // Insurance Widget
          selectedCountry == 'Nigeria' && selectedBillType == 'Insurance'
              ? NgnInsuranceWidget(
                  insuranceProvider: insuranceProvider,
                  phoneNumberController: phoneNumberController,
                  emailController: emailController,
                )
              : const SizedBox(),

          // Electricity Widget - ADD THIS BLOCK
          selectedCountry == 'Nigeria' && selectedBillType == 'Electricity'
              ? NgnElectricityWidget(
                  electricityProvider: electricityProvider,
                  meterNumberController: meterNumberController,
                  amountController: amountController,
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}

class NgnTvSubscriptionWidget extends StatefulWidget {
  final TvSubscriptionProvider tvProvider;
  final TextEditingController cardNumberController;
  final TextEditingController amountController;

  const NgnTvSubscriptionWidget({
    super.key,
    required this.tvProvider,
    required this.cardNumberController,
    required this.amountController,
  });

  @override
  State<NgnTvSubscriptionWidget> createState() =>
      _NgnTvSubscriptionWidgetState();
}

class _NgnTvSubscriptionWidgetState extends State<NgnTvSubscriptionWidget> {
  String _pin = '';
  @override
  Widget build(BuildContext context) {
    return Consumer<TvSubscriptionProvider>(
      builder: (context, tvProvider, child) {
        return Column(
          children: [
            _inputWidget(context, tvProvider),
            _buttonWidget(context, tvProvider),
            const BannerAdWidget(),
          ],
        );
      },
    );
  }

  _inputWidget(BuildContext context, TvSubscriptionProvider tvProvider) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Provider Selection
          CustomTitleHeadingWidget(
            text: 'Provider',
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),

          // TV Provider Dropdown
          if (tvProvider.tvProviders != null)
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingHorizontalSize,
                  vertical: Dimensions.paddingVerticalSize,
                ),
              ),
              hint: const Text('Select TV Provider'),
              value: tvProvider.selectedProvider,
              items: tvProvider.tvProviders!.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  tvProvider.setSelectedProvider(value);
                  tvProvider.getTvPackages(value);
                }
              },
            ),

          verticalSpace(Dimensions.heightSize),

          // Package Selection
          if (tvProvider.selectedProvider != null) ...[
            CustomTitleHeadingWidget(
              text: 'Package',
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),
            if (tvProvider.isPackageLoading)
              const CustomLoadingAPI()
            else if (tvProvider.tvPackages != null)
              DropdownButtonFormField<TvPackage>(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(Dimensions.radius * 0.5),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingHorizontalSize,
                    vertical: Dimensions.paddingVerticalSize,
                  ),
                ),
                hint: const Text('Select Package'),
                value: tvProvider.tvPackages!.firstWhereOrNull(
                  (pkg) => pkg.variationCode == tvProvider.selectedPackage,
                ),
                items: tvProvider.tvPackages!.map((package) {
                  return DropdownMenuItem<TvPackage>(
                    value: package,
                    child: Text(package.name),
                  );
                }).toList(),
                onChanged: (package) {
                  if (package != null) {
                    tvProvider.setSelectedPackage(
                      package.variationCode,
                      package.name,
                      package.variationAmount,
                    );
                    widget.amountController.text = package.variationAmount;
                  }
                },
              ),
            verticalSpace(Dimensions.heightSize),
          ],

          // Card Number Input
          if (tvProvider.selectedPackage != null) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PrimaryInputWidget(
                  controller: widget.cardNumberController,
                  hint: "Enter Card Number".tr,
                  label: Strings.cardNumber,
                  keyboardType: TextInputType.number,
                  // maxLength: 10, // Limit to 10 digits
                  onChanged: (value) {
                    // Auto-verify when user types 10 digits
                    if (value.length == 10 &&
                        tvProvider.selectedProvider != null) {
                      tvProvider.setCardNumber(value);
                      tvProvider.verifyCardNumber(
                          tvProvider.selectedProvider!, value);
                    } else if (value.length < 10) {
                      // Clear verification data if less than 10 digits
                      tvProvider.clearVerificationData();
                    }
                  },
                  onFieldSubmitted: (value) {
                    if (value.isNotEmpty &&
                        value.length == 10 &&
                        tvProvider.selectedProvider != null) {
                      tvProvider.setCardNumber(value);
                      tvProvider.verifyCardNumber(
                          tvProvider.selectedProvider!, value);
                    }
                  },
                ),

                // Customer name display (bottom right of card input)
                if (tvProvider.customerName != null &&
                    !tvProvider.isVerifyLoading)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: Dimensions.heightSize * 0.3,
                        right: Dimensions.paddingHorizontalSize * 0.5,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: CustomColor.primaryDarkColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color:
                                CustomColor.primaryDarkColor.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          tvProvider.customerName!,
                          style: TextStyle(
                            color: CustomColor.primaryDarkColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // Verification Loading
            if (tvProvider.isVerifyLoading)
              Padding(
                padding: EdgeInsets.only(
                  top: Dimensions.paddingVerticalSize * 0.35,
                ),
                child: CustomSwitchLoading(
                  color: CustomColor.primaryDarkColor,
                ),
              ),

            // Full Verification Result (keep existing code but move it after customer name)
            if (tvProvider.cardVerification != null &&
                !tvProvider.isVerifyLoading)
              Padding(
                padding: EdgeInsets.only(top: Dimensions.heightSize * 0.5),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: CustomColor.primaryDarkColor, width: 1.9),
                      borderRadius: BorderRadius.circular(5)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Customer Name: ${tvProvider.customerName}"),
                      if (tvProvider.cardVerification != null) ...[
                        verticalSpace(Dimensions.heightSize * 0.5),
                        Text("Status: ${tvProvider.cardVerification!.status}"),
                        verticalSpace(Dimensions.heightSize * 0.5),
                        Text(
                            "Current Bouquet: ${tvProvider.cardVerification!.currentBouquet}"),
                        verticalSpace(Dimensions.heightSize * 0.5),
                        Text(
                            "Customer Type: ${tvProvider.cardVerification!.customerType}"),
                      ],
                    ],
                  ),
                ),
              ),

            verticalSpace(Dimensions.heightSize),

            // Amount Input (keep existing)
            PrimaryTextInputWidget(
              controller: widget.amountController,
              hint: Strings.zero00,
              readOnly: true,
              labelText: Strings.amount,
              suffixIcon: Container(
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
                child: Text(
                  'NGN',
                  style: GoogleFonts.inter(
                    color: CustomColor.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],

          // Error Message
          if (tvProvider.errorMessage != null)
            Padding(
              padding: EdgeInsets.only(top: Dimensions.heightSize * 0.5),
              child: Text(
                tvProvider.errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ),
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context, TvSubscriptionProvider tvProvider) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 2,
      ),
      child: tvProvider.isSubscribeLoading
          ? const CustomLoadingAPI()
          : PrimaryButton(
              title: "Subscribe TV".tr,
              onPressed: _canSubscribe(tvProvider)
                  ? () {
                      _showPinBottomSheet(
                        context,
                        tvProvider,
                        currentBundle: tvProvider.currentBouquet ?? '',
                        serviceCategoryId: tvProvider.selectedProvider!,
                        bundle: tvProvider.selectedPackage!,
                        amount: widget.amountController.text,
                        cardNumber: widget.cardNumberController.text,
                      );
                    }
                  : null,
            ),
    );
  }

  void _showPinBottomSheet(
    BuildContext context,
    TvSubscriptionProvider tvProvider, {
    required String currentBundle,
    required String serviceCategoryId,
    required String bundle,
    required String amount,
    required String cardNumber,
  }) {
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
                'Enter your transaction PIN to authorize this subscription',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              PinInputFieldWidget(
                onChanged: (v) => _pin = v,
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
                    MaterialPageRoute(
                        builder: (_) => resetPinPage.ResetPinPage()),
                  );
                },
                child: const Text(
                  "Reset Pin",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 40),
              PrimaryButton(
                title: "Complete Subscription",
                onPressed: () async {
                  if (_pin.length == 4) {
                    Navigator.pop(bottomSheetContext);
                    await _handleSubscription(
                      tvProvider,
                      currentBundle: currentBundle,
                      serviceCategoryId: serviceCategoryId,
                      bundle: bundle,
                      amount: amount,
                      cardNumber: cardNumber,
                      pin: _pin,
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

  Future<void> _handleSubscription(
    TvSubscriptionProvider tvProvider, {
    required String currentBundle,
    required String serviceCategoryId,
    required String bundle,
    required String amount,
    required String cardNumber,
    required String pin,
  }) async {
    try {
      final success = await tvProvider.subscribeTvBundle(
        currentBundle: currentBundle,
        serviceCategoryId: serviceCategoryId,
        bundle: bundle,
        amount: amount,
        cardNumber: cardNumber,
        pin: pin, // Pass the PIN
      );

      if (success) {
        StatusScreen.show(
          context: context,
          subTitle: "TV Subscription Successful".tr,
          onPressed: () {
            Get.offAllNamed(Routes.hpNavBarScreen);
          },
        );
      } else {
        CustomSnackBar.error(
          tvProvider.errorMessage ?? 'Subscription failed',
        );
      }
    } catch (e) {
      debugPrint("Subscription Error: $e");
      CustomSnackBar.error('An error occurred: ${e.toString()}');
    }
  }
// Updated _canSubscribe method with better validation
  bool _canSubscribe(TvSubscriptionProvider tvProvider) {
    final canSubscribe = tvProvider.selectedProvider != null &&
        tvProvider.selectedPackage != null &&
        tvProvider.cardVerification != null &&
        widget.cardNumberController.text.isNotEmpty &&
        widget.cardNumberController.text.length == 10 &&
        widget.amountController.text.isNotEmpty &&
        !tvProvider.isVerifyLoading &&
        !tvProvider.isSubscribeLoading;

    // Debug print
    print("Can Subscribe: $canSubscribe");
    if (!canSubscribe) {
      print("Missing requirements:");
      print("- Provider: ${tvProvider.selectedProvider != null}");
      print("- Package: ${tvProvider.selectedPackage != null}");
      print("- Card Verification: ${tvProvider.cardVerification != null}");
      print(
          "- Card Number (10 digits): ${widget.cardNumberController.text.length == 10}");
      print("- Amount: ${widget.amountController.text.isNotEmpty}");
      print(
          "- Not Loading: ${!tvProvider.isVerifyLoading && !tvProvider.isSubscribeLoading}");
    }

    return canSubscribe;
  }
}



// extension ListExtension<T> on List<T> {
//   T? firstWhereOrNull(bool Function(T) test) {
//     for (T element in this) {
//       if (test(element)) return element;
//     }
//     return null;
//   }
// }


  // _bodyWidget(BuildContext context) {
  //   return RefreshIndicator(
  //     onRefresh: () async {
  //       final mainUserWallet = selectedWallet?.value;
  //       if (mainUserWallet != null) {
  //         await controller.updateBillPayInfoData();
  //       }
  //     },
  //     child: ListView(
  //       padding: EdgeInsets.symmetric(
  //         horizontal: Dimensions.marginSizeHorizontal,
  //       ),
  //       children: [
  //         CustomTitleHeadingWidget(
  //           text: "Select Country",
  //           style: CustomStyle.darkHeading4TextStyle.copyWith(
  //             fontWeight: FontWeight.w600,
  //             color: Get.isDarkMode
  //                 ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
  //                 : CustomColor.primaryTextColor,
  //           ),
  //         ),
  //         verticalSpace(Dimensions.heightSize * 0.5),
  //         CustomCountryDropDown(
  //           itemsList: controller.billCountryModelData?.data ?? <Country>[],
  //           selectMethod: RxString(selectedCountry ?? ""),
  //           onChanged: ((value) async {
  //             if (value != null) {
  //               if (value.name == 'Nigeria') {
  //                 //  await controller.updateNgnBillPayInfoData();
  //               } else {
  //                 await controller.updateBillPayInfoData();
  //               }

  //               setState(() {
  //                 selectedCountry = value.name ?? '';
  //                 selectedWallet = null;
  //               });
  //             }
  //           }),
  //         ),
  //         verticalSpace(Dimensions.heightSize * 0.5),
  //         selectedCountry == 'Nigeria'
  //             ? CustomTitleHeadingWidget(
  //                 text: Strings.billType.tr,
  //                 style: CustomStyle.darkHeading4TextStyle.copyWith(
  //                   fontWeight: FontWeight.w600,
  //                   color: Get.isDarkMode
  //                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
  //                       : CustomColor.primaryTextColor,
  //                 ),
  //               )
  //             : SizedBox(),
  //         verticalSpace(Dimensions.heightSize * 0.5),
  //         selectedCountry == 'Nigeria'
  //             ? InputDropDown(
  //                 itemsList: ['TV Subscription', "Data", "Electricity", "Education", "Insurance"],
  //                 selectMethod: controller.billTypeSelected,
  //                 onChanged: ((vd) {
  //                   final billType = vd;
  //                   if (billType != null) {
  //                     controller.billTypeSelected.value = vd!;
  //                     billType == 'TV Subscription'
  //                         ? controller.updateNgnTVInfoData()
  //                         : billType == 'Data'
  //                             ? controller.updateNgnDataInfoData()
  //                             : controller.updateNgnBillPayInfoData();
  //                   } else {}
  //                 }),
  //               )
  //             : SizedBox(),
  //         selectedCountry == 'Nigeria' && selectedWallet == null
  //             ? NgnBillPayListWidget(
  //                 selectedCountry: selectedCountry, context: context)
  //             : SizedBox(),
  //         verticalSpace(Dimensions.heightSize * 0.5),
  //         selectedCountry != 'Nigeria'
  //             ? CustomTitleHeadingWidget(
  //                 text: "Select Wallet",
  //                 style: CustomStyle.darkHeading4TextStyle.copyWith(
  //                   fontWeight: FontWeight.w600,
  //                   color: Get.isDarkMode
  //                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
  //                       : CustomColor.primaryTextColor,
  //                 ),
  //               )
  //             : SizedBox(),
  //         verticalSpace(Dimensions.heightSize * 0.5),
  //         selectedCountry != 'Nigeria'
  //             ? CustomMainWalletDropDown(
  //                 itemsList:
  //                     walletsController.walletsInfoModel.data?.userWallets ??
  //                         <MainUserWallet>[],
  //                 selectMethod: RxString(selectedWallet?.value?.title ?? " "),
  //                 onChanged: ((value) async {
  //                   if (value != null) {
  //                     final mainUserWallet = value;
  //                     print(value);
  //                     await controller.updateBillPayInfoData();
  //                     setState(() {
  //                       selectedWallet = Rx<MainUserWallet>(mainUserWallet);
  //                     });
  //                   }
  //                 }),
  //               )
  //             : SizedBox(),
  //         selectedCountry != 'Nigeria' && selectedWallet != null
  //             ? BillPayListWidget(selectedWallet: selectedWallet)
  //             : SizedBox(),
  //       ],
  //     ),
  //   );
  // }

//   Visibility NgnBillPayListWidget(
//       {String? selectedCountry, required BuildContext context}) {
//     final BillPayController controller = Get.put(BillPayController());

//     return Visibility(
//       visible: selectedCountry != null,
//       child: Column(
//         children: [
//           _inputWidget(context),
//           _buttonWidget(context),
//           const BannerAdWidget(),
//         ],
//       ),
//     );
//   }

//   // Drop down input, bill number input ,and amount input
//   _inputWidget(BuildContext context) {
//     int precision = LocalStorages.getFiatPrecision();
//     return Container(
//       margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.4),
//       child: Column(
//         crossAxisAlignment: crossStart,
//         children: [
//           if (selectedCountry != null &&
//               controller.billTypeSelected.value != '') ...[
//             CustomTitleHeadingWidget(
//               text: 'Provider',
//               style: CustomStyle.darkHeading4TextStyle.copyWith(
//                 fontWeight: FontWeight.w600,
//                 color: Get.isDarkMode
//                     ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                     : CustomColor.primaryTextColor,
//               ),
//             ),
//             //   verticalSpace(Dimensions.heightSize * 0.5),
//             if (controller.billTypeSelected.value == 'TV Subscription') ...[
//               CustomTvDropDown(
//                 itemsList: controller.tvInfoModel.data!,
//                 selectMethod: controller.billMethodselected,
//                 onChanged: ((vd) {
//                   final providerType = vd;
//                   if (providerType != null) {
//                     controller.billMethodselected.value = providerType.name!;
//                     controller.serv.value = providerType.sId!;
//                     controller.selectNgnTv();
//                   }
//                 }),
//               ),
//               verticalSpace(Dimensions.heightSize),
//               controller.selectTvData == null
//                   ? SizedBox()
//                   : CustomTitleHeadingWidget(
//                       text: 'Package',
//                       style: CustomStyle.darkHeading4TextStyle.copyWith(
//                         fontWeight: FontWeight.w600,
//                         color: Get.isDarkMode
//                             ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                             : CustomColor.primaryTextColor,
//                       ),
//                     ),
//               verticalSpace(Dimensions.heightSize * 0.5),
//               controller.selectTvData == null
//                   ? SizedBox()
//                   : CustomPackageDropDown(
//                       itemsList: controller.selectTvData!.data!,
//                       selectMethod: controller.billBundleselected,
//                       onChanged: ((vd) {
//                         final package = vd;
//                         if (package != null) {
//                           controller.billBundleselected.value =
//                               package.bundleCode!;
//                           controller.code.value = package.bundleCode!;
//                           controller.amountController.text =
//                               package.amount.toString();
//                         }
//                       }),
//                     ),
//               verticalSpace(Dimensions.heightSize),
//               PrimaryInputWidget(
//                   controller: controller.cardNumberController,
//                   hint: "enter Card Number".tr,
//                   label: Strings.cardNumber,
//                   keyboardType: TextInputType.number,
//                   onFieldSubmitted: (v) {
//                     controller.verfyNgnTVInfo().then((value) {
//                       setState(() {
//                         controller.cardName.value =
//                             value?.data?.data?.name ?? '';
//                         controller.cardSucess.value =
//                             value?.data?.message ?? 'An error occurred';
//                       });
//                     });
//                   }),
//               Text(
//                   "${controller.cardName.value}  ${controller.cardSucess.value}"),
//               //  verticalSpace(Dimensions.heightSize),
//               controller.isVerifyLoading
//                   ? Padding(
//                       padding: EdgeInsets.only(
//                         top: Dimensions.paddingVerticalSize * 0.35,
//                       ),
//                       child: CustomSwitchLoading(
//                         color: CustomColor.primaryDarkColor,
//                       ),
//                     )
//                   : SizedBox(),
//               //  verticalSpace(Dimensions.heightSize),
//               PrimaryTextInputWidget(
//                 controller: controller.amountController,
//                 hint: Strings.zero00,
//                 readOnly: true,
//                 labelText: Strings.amount,
//                 onChanged: (v) {
//                   controller.exchangeRateUpdate();
//                   controller.getAutomaticFee();
//                   controller.getFee(rate: controller.rate.value);
//                 },
//                 suffixIcon: Container(
//                   height: Dimensions.inputBoxHeight,
//                   alignment: Alignment.center,
//                   width: Dimensions.widthSize * 7.5,
//                   decoration: BoxDecoration(
//                     color: CustomColor.primaryLightColor,
//                     borderRadius: BorderRadius.only(
//                       topRight: Radius.circular(Dimensions.radius * 0.5),
//                       bottomRight: Radius.circular(Dimensions.radius * 0.5),
//                     ),
//                   ),
//                   child: Text(
//                     'NGN',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.whiteColor,
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//               Obx(
//                 () {
//                   return controller.isAutomatic.value
//                       ? LimitWidget(
//                           fee:
//                               '${controller.automaticTotalFee.value.toStringAsFixed(precision)} NGN',
//                           limit:
//                               '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} NGN')
//                       : LimitWidget(
//                           fee:
//                               '${controller.totalFee.value.toStringAsFixed(precision)} NGN',
//                           limit:
//                               '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} NGN',
//                         );
//                 },
//               ),
//             ] else if (controller.billTypeSelected.value == 'Data') ...[
//               CustomDataDropDown(
//                 itemsList: controller.dataInfoModel.data!.data!,
//                 selectMethod: controller.billMethodselected,
//                 onChanged: ((vd) {
//                   final providerType = vd;
//                   if (providerType != null) {
//                     controller.billMethodselected.value = providerType.name!;
//                     controller.serv.value = providerType.sId!;
//                     controller.selectNgnData();
//                   }
//                 }),
//               ),
//               verticalSpace(Dimensions.heightSize),
//               controller.selectDataModel == null
//                   ? SizedBox()
//                   : CustomTitleHeadingWidget(
//                       text: 'Bundle Plan',
//                       style: CustomStyle.darkHeading4TextStyle.copyWith(
//                         fontWeight: FontWeight.w600,
//                         color: Get.isDarkMode
//                             ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                             : CustomColor.primaryTextColor,
//                       ),
//                     ),
//               verticalSpace(Dimensions.heightSize * 0.5),
//               controller.selectDataModel == null
//                   ? SizedBox()
//                   : CustomBundleDropDown(
//                       itemsList: controller.selectDataModel!.data!,
//                       selectMethod: controller.billBundleselected,
//                       onChanged: ((vd) {
//                         final bundle = vd;
//                         if (bundle != null) {
//                           controller.billBundleselected.value =
//                               bundle.bundleCode!;
//                           controller.code.value = bundle.bundleCode!;
//                           controller.amountController.text = bundle.amount!;
//                         }
//                       }),
//                     ),
//               verticalSpace(Dimensions.heightSize),
//               PrimaryInputWidget(
//                 controller: controller.phoneNumberController,
//                 hint: Strings.enterPhoneNumber.tr,
//                 label: Strings.phoneNumber,
//               ),
//               verticalSpace(Dimensions.heightSize),
//               PrimaryTextInputWidget(
//                 controller: controller.amountController,
//                 hint: Strings.zero00,
//                 readOnly: true,
//                 labelText: Strings.amount,
//                 onChanged: (v) {
//                   controller.exchangeRateUpdate();
//                   controller.getAutomaticFee();
//                   controller.getFee(rate: controller.rate.value);
//                 },
//                 suffixIcon: Container(
//                   height: Dimensions.inputBoxHeight,
//                   alignment: Alignment.center,
//                   width: Dimensions.widthSize * 7.5,
//                   decoration: BoxDecoration(
//                     color: CustomColor.primaryLightColor,
//                     borderRadius: BorderRadius.only(
//                       topRight: Radius.circular(Dimensions.radius * 0.5),
//                       bottomRight: Radius.circular(Dimensions.radius * 0.5),
//                     ),
//                   ),
//                   child: Text(
//                     'NGN',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.whiteColor,
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//               Obx(
//                 () {
//                   return controller.isAutomatic.value
//                       ? LimitWidget(
//                           fee:
//                               '${controller.automaticTotalFee.value.toStringAsFixed(precision)} NGN',
//                           limit:
//                               '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} NGN')
//                       : LimitWidget(
//                           fee:
//                               '${controller.totalFee.value.toStringAsFixed(precision)} NGN',
//                           limit:
//                               '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} NGN',
//                         );
//                 },
//               ),
//             ] else if (controller.billTypeSelected.value == 'Electricity') ...[
//               CustomNgnBillDropDown(
//                 itemsList: controller.ngnBillPayInfoData!.data!,
//                 selectMethod: controller.billMethodselected,
//                 onChanged: ((vd) {
//                   final providerType = vd;
//                   if (providerType != null) {
//                     controller.billMethodselected.value = providerType.name!;
//                     controller.serv.value = providerType.sId!;
//                   }
//                 }),
//               ),
//               verticalSpace(Dimensions.heightSize),
//               _billMonthWidget(context),
//               PrimaryInputWidget(
//                   controller: controller.meterNumberController,
//                   hint: Strings.enterMeterNumber.tr,
//                   label: Strings.meterNumber,
//                   onFieldSubmitted: (v) {
//                     controller.billNumberController.text = v;
//                     controller.verifyMeterApiProcess(context).then((value) {
//                       setState(() {
//                         controller.cardName.value =
//                             value?.data?.data?.name ?? '';
//                         controller.cardSucess.value =
//                             value?.data?.message ?? 'An error occurred';
//                       });
//                     });
//                   }),
//               controller.isVerifyLoading
//                   ? Padding(
//                       padding: EdgeInsets.only(
//                         top: Dimensions.paddingVerticalSize * 0.35,
//                       ),
//                       child: CustomSwitchLoading(
//                         color: CustomColor.primaryDarkColor,
//                       ),
//                     )
//                   : SizedBox(),
//               verticalSpace(Dimensions.heightSize),
//               controller.verifyMeterModel != null ? Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   //  color: Colors.white,
//                     border: Border.all(color:  CustomColor.primaryDarkColor, width: 1.9),
//                     borderRadius: BorderRadius.circular(5)
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CustomTitleHeadingWidget(
//                       text: "Confirm your meter details below".tr,
//                       style: CustomStyle.darkHeading4TextStyle.copyWith(
//                         fontWeight: FontWeight.w600,
//                         color: Get.isDarkMode
//                             ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                             : CustomColor.primaryTextColor,
//                       ),
//                     ),
//                     verticalSpace(Dimensions.heightSize),
//                     Text(controller.cardSucess.value),
//                     verticalSpace(Dimensions.heightSize),
//                     Text("Name: ${controller.verifyMeterModel?.data?.data?.name}"),
//                     verticalSpace(Dimensions.heightSize),
//                     Text("Token: ${controller.verifyMeterModel?.data?.data?.meterNo}"),
//                     verticalSpace(Dimensions.heightSize),
//                     Text("Min amount: ${controller.verifyMeterModel?.data?.data?.minVendAmount}"),
//                     verticalSpace(Dimensions.heightSize),
//                     Text("Max amount: ${controller.verifyMeterModel?.data?.data?.maxVendAmount}"),
//                     verticalSpace(Dimensions.heightSize),
//                     Text("Owner address: ${controller.verifyMeterModel?.data?.data?.address}"),


//                   ],
//                 ),
//               ) : SizedBox(),

//               verticalSpace(Dimensions.heightSize),
//               PrimaryTextInputWidget(
//                 controller: controller.amountController,
//                 hint: Strings.zero00,
//                 readOnly: false,
//                 labelText: Strings.amount,
//                 onChanged: (v) {
//                   controller.exchangeRateUpdate();
//                   controller.getAutomaticFee();
//                   controller.getFee(rate: controller.rate.value);
//                 },
//                 suffixIcon: Container(
//                   height: Dimensions.inputBoxHeight,
//                   alignment: Alignment.center,
//                   width: Dimensions.widthSize * 7.5,
//                   decoration: BoxDecoration(
//                     color: CustomColor.primaryLightColor,
//                     borderRadius: BorderRadius.only(
//                       topRight: Radius.circular(Dimensions.radius * 0.5),
//                       bottomRight: Radius.circular(Dimensions.radius * 0.5),
//                     ),
//                   ),
//                   child: Text(
//                     'NGN',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.whiteColor,
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//               Obx(
//                 () {
//                   return controller.isAutomatic.value
//                       ? LimitWidget(
//                           fee:
//                               '${controller.automaticTotalFee.value.toStringAsFixed(precision)} NGN',
//                           limit:
//                               '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} NGN')
//                       : LimitWidget(
//                           fee:
//                               '${controller.totalFee.value.toStringAsFixed(precision)} NGN',
//                           limit:
//                               '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} NGN',
//                         );
//                 },
//               ),
//             ]
//           ]
//         ],
//       ),
//     );
//   }

//   _buttonWidget(BuildContext context) {
//     return Container(
//         margin: EdgeInsets.symmetric(
//           vertical: Dimensions.marginSizeVertical * 2,
//         ),
//         child: Obx(
//           () => controller.isInsertLoading.value
//               ? const CustomLoadingAPI()
//               : PrimaryButton(
//                   title: Strings.payBill.tr,
//                   onPressed: () async {
//                     controller.billTypeSelected.value == 'TV Subscription'
//                         ? controller.payNgnTV().then(
//                               (value) => StatusScreen.show(
//                                 context: context,
//                                 subTitle: Strings.yourTopUpSuccess.tr,
//                                 onPressed: () {
//                                   Get.offAllNamed(Routes.hpNavBarScreen);
//                                 },
//                                 showrecept: true,
//                                 download: () async {
//                                   final receipt =
//                                       await receiptService.downloadTvReceipt(
//                                           controller.billResponseModel);
//                                   receiptService.saveReceipt(
//                                       'ZerthPay_${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
//                                       receipt);
//                                 },
//                               ),
//                             )
//                         : controller.billTypeSelected.value == 'Data'
//                             ? controller.payNgnData().then(
//                                   (value) => StatusScreen.show(
//                                     context: context,
//                                     subTitle: Strings.yourTopUpSuccess.tr,
//                                     onPressed: () {
//                                       Get.offAllNamed(
//                                           Routes.bottomNavBarScreen);
//                                     },
//                                     showrecept: true,
//                                     download: () async {
//                                       final receipt = await receiptService
//                                           .downloadTvReceipt(
//                                               controller.billResponseModel);
//                                       receiptService.saveReceipt(
//                                           'ZerthPay_${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
//                                           receipt);
//                                     },
//                                   ),
//                                 )
//                             : controller
//                                 .ngnBillPayApiProcess(
//                                   context: context,
//                                   amount: controller.amountController.text,
//                                   billNumber:
//                                       controller.billNumberController.text,
//                                 )
//                                 .then((value) =>
//                                         Get.dialog(_bllSuccessDalog(context))
//                                     // onPressed: () {
//                                     //
//                                     //  },
//                                     );
//                   },
//                 ),
//         ));
//   }

//   _billMonthWidget(BuildContext context) {
//     return Column(
//       crossAxisAlignment: crossStart,
//       children: [
//         CustomTitleHeadingWidget(
//           text: Strings.billMonths.tr,
//           style: CustomStyle.darkHeading4TextStyle.copyWith(
//             fontWeight: FontWeight.w600,
//             color: Get.isDarkMode
//                 ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                 : CustomColor.primaryTextColor,
//           ),
//         ),
//         verticalSpace(Dimensions.heightSize * 0.5),
//         InputDropDown(
//           itemsList: [
//             'January',
//             'February',
//             'March',
//             'April',
//             'May',
//             'June',
//             'July',
//             'August',
//             'September',
//             'October',
//             'November',
//             'December'
//           ],
//           selectMethod: controller.selectedBillMonths,
//           onChanged: ((v) => controller.selectedBillMonths.value = v!),
//         ),
//         verticalSpace(Dimensions.heightSize),
//       ],
//     );
//   }

//   Widget _bllSuccessDalog(BuildContext context) {
//     return Material(
//       color: Colors.black.withOpacity(0.5),
//       child: Center(
//         child: Container(
//           height: 450,
//           width: 300,
//           decoration: BoxDecoration(
//               color: Colors.white, borderRadius: BorderRadius.circular(10)),
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Center(
//                   child: Text('Utility bill payment Details',
//                       style: GoogleFonts.inter(
//                         color: CustomColor.blackColor,
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.w500,
//                       )),
//                 ),
//                 verticalSpace(Dimensions.heightSize * 0.4),
//                 Center(
//                   child: Text('Copy and Save token for future reference',
//                       style: GoogleFonts.inter(
//                         color: CustomColor.blackColor,
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w500,
//                       )),
//                 ),
//                 verticalSpace(Dimensions.heightSize * 0.9),
//                 Text(
//                     'Status: ${controller.billResponseModel.data.billData?.status}',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.blackColor,
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w400,
//                     )),
//                 verticalSpace(Dimensions.heightSize * 0.6),
//                 Text(
//                     'Reference number: ${controller.billResponseModel.data.billData?.reference}',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.blackColor,
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w400,
//                     )),
//                 verticalSpace(Dimensions.heightSize * 0.6),
//                 Text(
//                     'Amount Paid: ${controller.billResponseModel.data.billData?.metaData?.totalAmountPaid}',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.blackColor,
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w400,
//                     )),
//                 verticalSpace(Dimensions.heightSize * 0.6),
//                 Text(
//                     'Units: ${controller.billResponseModel.data.billData?.metaData?.units}',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.blackColor,
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w400,
//                     )),
//                 verticalSpace(Dimensions.heightSize * 0.6),
//                 Text(
//                     'Receipt Number: ${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
//                     style: GoogleFonts.inter(
//                       color: CustomColor.blackColor,
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w400,
//                     )),
//                 verticalSpace(Dimensions.heightSize * 0.6),
//                 InkWell(
//                   onTap: () {
//                     Clipboard.setData(ClipboardData(
//                             text: controller.billResponseModel.data.billData
//                                     ?.metaData?.token ??
//                                 ''))
//                         .then(
//                       (value) => CustomSnackBar.success(
//                         'Copied',
//                       ),
//                     );
//                   },
//                   child: Text(
//                       'Token: ${controller.billResponseModel.data.billData?.metaData?.token}',
//                       style: GoogleFonts.inter(
//                         color: CustomColor.blackColor,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w500,
//                       )),
//                 ),
//                 verticalSpace(Dimensions.heightSize * 5),
//                 Center(
//                   child: Row(
//                     children: [
//                       ElevatedButton(
//                         onPressed: () async {
//                           final receipt = await receiptService
//                               .downloadEleReceipt(controller.billResponseModel);
//                           receiptService.saveReceipt(
//                               'ZerthPay_${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
//                               receipt);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           foregroundColor: CustomColor.whiteColor,
//                           backgroundColor: CustomColor.primaryLightColor,
//                         ),
//                         child: const Text("Download Receipt"),
//                       ),
//                       ElevatedButton(
//                         onPressed: () async {
//                           Get.offAllNamed(Routes.hpNavBarScreen);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           foregroundColor: CustomColor.whiteColor,
//                           backgroundColor: CustomColor.primaryLightColor,
//                         ),
//                         child: const Text("Go to Dashboard"),
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class BillPayListWidget extends StatelessWidget {
//   BillPayListWidget({
//     super.key,
//     required this.selectedWallet,
//   });

//   final Rx<MainUserWallet?>? selectedWallet;
//   final BillPayController controller = Get.find<BillPayController>();

//   @override
//   Widget build(BuildContext context) {
//     return Visibility(
//       visible: selectedWallet != null,
//       child: Column(
//         children: [
//           _inputWidget(context),
//           _buttonWidget(context),
//           const BannerAdWidget(),
//         ],
//       ),
//     );
//   }

//   // Drop down input, bill number input ,and amount input
//   _inputWidget(BuildContext context) {
//     int precision = controller.selectMainWallet.value?.currency.type == 'FIAT'
//         ? LocalStorages.getFiatPrecision()
//         : LocalStorages.getCryptoPrecision();
//     return Container(
//       margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.8),
//       child: Column(
//         crossAxisAlignment: crossStart,
//         children: [
//           if (selectedWallet != null) ...[
//             CustomTitleHeadingWidget(
//               text: Strings.billType.tr,
//               style: CustomStyle.darkHeading4TextStyle.copyWith(
//                 fontWeight: FontWeight.w600,
//                 color: Get.isDarkMode
//                     ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                     : CustomColor.primaryTextColor,
//               ),
//             ),
//             verticalSpace(Dimensions.heightSize * 0.5),
//             CustomInputDropDown(
//               itemsList: controller.billList,
//               selectMethod: controller.billMethodselected,
//               onChanged: ((vd) {
//                 final billType = vd;
//                 if (billType != null) {
//                   controller.billMethodselected.value = billType.name!;
//                   controller.automaticCharge.value =
//                       billType.localTransactionFee!;
//                   controller.automaticMin.value =
//                       billType.minLocalTransactionAmount!;
//                   controller.automaticMax.value =
//                       billType.maxLocalTransactionAmount!;
//                   // Rate & currency get
//                   controller.automaticRate.value =
//                       billType.receiverCurrencyRate!;
//                   controller.automaticSelectedCurrency.value =
//                       billType.receiverCurrencyCode!;
//                   controller.getExchangeRate(r: billType.receiverCurrencyRate);
//                   if (billType.itemType == "AUTOMATIC") {
//                     controller.isAutomatic.value = true;
//                     controller.exchangeRateUpdate();
//                     controller.getAutomaticFee();
//                   } else {
//                     controller.isAutomatic.value = false;
//                     controller.getFee(rate: controller.rate.value);
//                   }
//                 }
//               }),
//             ),
//             verticalSpace(Dimensions.heightSize),
//             _billMonthWidget(context),
//             //bill number input
//             PrimaryInputWidget(
//               controller: controller.billNumberController,
//               hint: Strings.enterBillNumber.tr,
//               label: Strings.billNumber,
//             ),
//             verticalSpace(Dimensions.heightSize),

//             PrimaryTextInputWidget(
//               controller: controller.amountController,
//               hint: Strings.zero00,
//               labelText: Strings.amount,
//               onChanged: (v) {
//                 if (controller.isAutomatic.value) {
//                   controller.exchangeRateUpdate();
//                   controller.getAutomaticFee();
//                 } else {
//                   controller.getFee(rate: controller.rate.value);
//                 }
//               },
//               suffixIcon: Container(
//                 height: Dimensions.inputBoxHeight,
//                 alignment: Alignment.center,
//                 width: Dimensions.widthSize * 7.5,
//                 decoration: BoxDecoration(
//                   color: CustomColor.primaryLightColor,
//                   borderRadius: BorderRadius.only(
//                     topRight: Radius.circular(Dimensions.radius * 0.5),
//                     bottomRight: Radius.circular(Dimensions.radius * 0.5),
//                   ),
//                 ),
//                 child: Obx(
//                   () => DropdownButton<MainUserWallet>(
//                     hint: Text(
//                       controller.selectMainWallet.value?.currency.code ?? 'NGN',
//                       style: GoogleFonts.inter(
//                         color: CustomColor.whiteColor,
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     iconEnabledColor: CustomColor.whiteColor,
//                     iconSize: Dimensions.heightSize * 1.5,
//                     dropdownColor: CustomColor.primaryLightColor,
//                     underline: Container(),
//                     items: controller.walletsList
//                         .map<DropdownMenuItem<MainUserWallet>>(
//                       (value) {
//                         return DropdownMenuItem<MainUserWallet>(
//                           value: value,
//                           child: Text(
//                             value.currency.code,
//                             style: GoogleFonts.inter(
//                               color: CustomColor.whiteColor,
//                               fontSize: 16.sp,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         );
//                       },
//                     ).toList(),
//                     onChanged: (MainUserWallet? value) {
//                       controller.selectMainWallet.value = value!;
//                       controller.rate.value = value.currency.rate;
//                       controller.exchangeRateUpdate();
//                       controller.getFee(rate: value.currency.rate);
//                       controller.getAutomaticFee();
//                     },
//                   ),
//                 ),
//               ),
//             ),

//             Obx(
//               () {
//                 return controller.isAutomatic.value
//                     ? LimitWidget(
//                         fee:
//                             '${controller.automaticTotalFee.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}',
//                         limit:
//                             '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}')
//                     : LimitWidget(
//                         fee:
//                             '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}',
//                         limit:
//                             '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}',
//                       );
//               },
//             ),
//           ]
//         ],
//       ),
//     );
//   }

//   _buttonWidget(BuildContext context) {
//     return Container(
//         margin: EdgeInsets.symmetric(
//           vertical: Dimensions.marginSizeVertical * 2,
//         ),
//         child: Obx(
//           () => controller.isInsertLoading.value
//               ? const CustomLoadingAPI()
//               : PrimaryButton(
//                   title: Strings.payBill.tr,
//                   onPressed: () async {
//                     controller.type.value = controller
//                             .getType(controller.billMethodselected.value) ??
//                         '';
//                     controller
//                         .billPayApiProcess(
//                             amount: controller.amountController.text,
//                             billNumber: controller.billNumberController.text,
//                             type: controller.type.value)
//                         .then(
//                           (value) => StatusScreen.show(
//                             context: context,
//                             subTitle: Strings.yourBillPaySuccess.tr,
//                             onPressed: () {
//                               Get.offAllNamed(Routes.hpNavBarScreen);
//                             },
//                           ),
//                         );
//                   },
//                 ),
//         ));
//   }

//   _billMonthWidget(BuildContext context) {
//     return Column(
//       crossAxisAlignment: crossStart,
//       children: [
//         CustomTitleHeadingWidget(
//           text: Strings.billMonths.tr,
//           style: CustomStyle.darkHeading4TextStyle.copyWith(
//             fontWeight: FontWeight.w600,
//             color: Get.isDarkMode
//                 ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                 : CustomColor.primaryTextColor,
//           ),
//         ),
//         verticalSpace(Dimensions.heightSize * 0.5),
//         InputDropDown(
//           itemsList: controller.billMonthsList,
//           selectMethod: controller.selectedBillMonths,
//           onChanged: ((v) => controller.selectedBillMonths.value = v!),
//         ),
//         verticalSpace(Dimensions.heightSize),
//       ],
//     );
  // }
// }
