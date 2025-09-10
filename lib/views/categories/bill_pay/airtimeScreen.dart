// Add this widget to your BillPayScreen file

import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';

import 'package:qrpay/agentlib/backend/utils/custom_snackbar.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/widgets/others/congratulation_widget.dart';
import 'package:qrpay/userProviders/airtimeProvider.dart';
import 'package:qrpay/widgets/admob/banner_ad_widget.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
import 'package:qrpay/views/drawer/pn/resetPinProv.dart' as resetPinPage;

class NgnAirtimeTopupWidget extends StatefulWidget {
  final TextEditingController phoneNumberController;
  final TextEditingController amountController;

  const NgnAirtimeTopupWidget({
    super.key,
    required this.phoneNumberController,
    required this.amountController,
  });

  @override
  State<NgnAirtimeTopupWidget> createState() => _NgnAirtimeTopupWidgetState();
}

class _NgnAirtimeTopupWidgetState extends State<NgnAirtimeTopupWidget> {
  String _pin = '';

  @override
  Widget build(BuildContext context) {
    return Consumer<AirtimeProvider>(
      builder: (context, airtimeProvider, child) {
        return Column(
          children: [
            _inputWidget(context, airtimeProvider),
            _buttonWidget(context, airtimeProvider),
            const BannerAdWidget(),
          ],
        );
      },
    );
  }

  _inputWidget(BuildContext context, AirtimeProvider airtimeProvider) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Network Provider Selection
          CustomTitleHeadingWidget(
            text: 'Network Provider',
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),

          // Network Provider Dropdown
          if (airtimeProvider.networks != null)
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
              hint: const Text('Select Network Provider'),
              value: airtimeProvider.selectedNetwork,
              items: airtimeProvider.networks!.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  airtimeProvider.setSelectedNetwork(value);
                }
              },
            ),

          verticalSpace(Dimensions.heightSize),

          // Phone Number Input
          if (airtimeProvider.selectedNetwork != null) ...[
            PrimaryInputWidget(
              controller: widget.phoneNumberController,
              hint: "Enter Phone Number".tr,
              label: Strings.phoneNumber,
              keyboardType: TextInputType.phone,
            ),

            verticalSpace(Dimensions.heightSize),

            // Amount Input
            PrimaryTextInputWidget(
              controller: widget.amountController,
              hint: Strings.zero00,
              labelText: Strings.amount,
              keyboardType: TextInputType.number,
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
          if (airtimeProvider.errorMessage != null)
            Padding(
              padding: EdgeInsets.only(top: Dimensions.heightSize * 0.5),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 1.5),
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.red.withOpacity(0.1),
                ),
                child: Text(
                  airtimeProvider.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ),
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context, AirtimeProvider airtimeProvider) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 2,
      ),
      child: airtimeProvider.isPurchaseLoading
          ? const CustomLoadingAPI()
          : PrimaryButton(
              title: "Buy Airtime".tr,
              onPressed: () {
                if (_canPurchase(airtimeProvider)) {
                  _showPinBottomSheet(context, airtimeProvider, airtimeProvider.selectedNetwork!);
                }
              },
            ),
    );
  }

  bool _canPurchase(AirtimeProvider airtimeProvider) {
    return airtimeProvider.selectedNetwork != null &&
        widget.phoneNumberController.text.isNotEmpty &&
        widget.amountController.text.isNotEmpty &&
        double.tryParse(widget.amountController.text) != null &&
        double.parse(widget.amountController.text) > 0;
  }

  void _showPinBottomSheet(
      BuildContext context, AirtimeProvider airtimeProvider, String serviceId) {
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
                                      final success = await airtimeProvider.purchaseAirtime(
                    serviceCategoryId: serviceId,
                    amount: widget.amountController.text,
                    phoneNumber: widget.phoneNumberController.text,
                    pin: _pin,
                  );

                    if (success) {
                      StatusScreen.show(
                        context: context,
                        subTitle: "Airtime Purchase Successful".tr,
                        onPressed: () {
                          Get.offAllNamed(Routes.hpNavBarScreen);
                        },
                      );
                    } else {
                      CustomSnackBar.error(
                        airtimeProvider.errorMessage ?? 'Purchase failed',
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
}