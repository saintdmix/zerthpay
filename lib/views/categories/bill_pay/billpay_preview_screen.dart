import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';

import '../../../controller/categories/bill_pay/bill_pay_controller.dart';
import '../../../language/english.dart';
import '../../../utils/dimensions.dart';
import '../../../widgets/buttons/primary_button.dart';

class BillPayPreviewScreen extends StatefulWidget {
  const BillPayPreviewScreen({super.key});

  @override
  State<BillPayPreviewScreen> createState() => _BillPayPreviewScreenState();
}

class _BillPayPreviewScreenState extends State<BillPayPreviewScreen> {
  final controller = Get.put(BillPayController());
  String _pin = '';

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.preview),
        body: _bodyWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 2,
      ),
      child: Obx(
        () => controller.isInsertLoading.value
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  _showPinBottomSheet(context);
                },
              ),
      ),
    );
  }

  void _showPinBottomSheet(BuildContext context) {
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
                'Enter your transaction PIN to authorize this payment',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              PinInputFieldWidget(
                onChanged: (v) => _pin = v,
              ),
              const SizedBox(height: 40),
              PrimaryButton(
                title: "Confirm Payment",
                onPressed: () async {
                  if (_pin.length == 4) {
                    Navigator.pop(bottomSheetContext);
                    await controller.billPayApiProcess(
                      type: controller.billMethodselected.value,
                      amount: controller.amountController.text,
                      billNumber: controller.billNumberController.text,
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
}



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:qrpay/backend/utils/custom_loading_api.dart';
// import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
// import 'package:qrpay/utils/responsive_layout.dart';
// import 'package:qrpay/widgets/appbar/appbar_widget.dart';
// import 'package:qrpay/widgets/others/preview/amount_preview_widget.dart';
// import 'package:qrpay/widgets/others/preview/billing_info.dart';
// import 'package:qrpay/widgets/others/preview/billing_info_amount.dart';

// import '../../../controller/categories/bill_pay/bill_pay_controller.dart';
// import '../../../language/english.dart';
// import '../../../routes/routes.dart';
// import '../../../utils/dimensions.dart';
// import '../../../widgets/buttons/primary_button.dart';
// import '../../../widgets/others/congratulation_widget.dart';

// class BillPayPreviewScreen extends StatelessWidget {
//   BillPayPreviewScreen({super.key});
// class BillPayPreviewScreen extends StatefulWidget {
//   const BillPayPreviewScreen({super.key});

//   @override
//   State<BillPayPreviewScreen> createState() => _BillPayPreviewScreenState();
// }

// class _BillPayPreviewScreenState extends State<BillPayPreviewScreen> {
//   final controller = Get.put(BillPayController());
//   String _pin = '';

//   @override
//   Widget build(BuildContext context) {
//     return ResponsiveLayout(
//         mobileScaffold: Scaffold(
//       appBar: const AppBarWidget(text: Strings.preview),
//       body: _bodyWidget(context),
//     ));
//   }

//   _bodyWidget(BuildContext context) {
//     return ListView(
//       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.8),
//       physics: const BouncingScrollPhysics(),
//       children: [
//         _amountWidget(context),
//         _recipientWidget(context),
//         _amountInformationWidget(context),
//         _buttonWidget(context),
//       ],
//     );
//   }

//   _amountWidget(BuildContext context) {
//     return previewAmount(
//         amount:
//             "${controller.amountController.text} ${controller.baseCurrency.value}");
//   }

//   _recipientWidget(BuildContext context) {
//     return billingInfo(
//       recipient: Strings.billingInformation,
//       billType: controller.billMethodselected.value,
//       billNumber: controller.billNumberController.text,
//       billMonth: controller.selectedBillMonths.value,
//     );
//   }

//   _amountInformationWidget(BuildContext context) {
//     return billingInformationWidget(
//       enterAmount:
//           "${controller.amountController.text} ${controller.automaticSelectedCurrency.value}",
//       exchangeRate:
//           '1 ${controller.automaticSelectedCurrency.value} ${controller.exchangeRate.value.toStringAsFixed(8)}',
//       conversionAmount: (double.parse(controller.amountController.text) *
//               controller.exchangeRate.value)
//           .toStringAsFixed(4),
//       totalCharge: '',
//       totalPayable: '',
//     );
//   }

//   _buttonWidget(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(
//         top: Dimensions.marginSizeVertical * 2,
//       ),
//       child: PrimaryButton(
//         title: Strings.confirm,
//         onPressed: () {
//           StatusScreen.show(
//             context: context,
//             subTitle: Strings.yourBillHasBeenPaid.tr,
//             onPressed: () {
//               Get.toNamed(Routes.hpNavBarScreen);
//             },
//           );
//         },
//       child: Obx(
//         () => controller.isLoading.value
//             ? const CustomLoadingAPI()
//             : PrimaryButton(
//                 title: Strings.confirm,
//                 onPressed: () {
//                   _showPinBottomSheet(context);
//                 },
//               ),
//       ),
//     );
//   }

//   void _showPinBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (BuildContext bottomSheetContext) {
//         return Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
//             left: Dimensions.paddingSize,
//             right: Dimensions.paddingSize,
//             top: Dimensions.paddingSize,
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Container(
//                   width: Dimensions.widthSize * 4.5,
//                   height: Dimensions.heightSize * 0.55,
//                   margin: EdgeInsets.only(
//                     top: Dimensions.heightSize,
//                     bottom: Dimensions.heightSize * 1.5,
//                   ),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(Dimensions.radius),
//                     color: Colors.grey.shade400,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Enter your transaction PIN to authorize this payment',
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//               ),
//               const SizedBox(height: 16),
//               PinInputFieldWidget(
//                 onChanged: (v) => _pin = v,
//               ),
//               const SizedBox(height: 40),
//               PrimaryButton(
//                 title: "Confirm Payment",
//                 onPressed: () async {
//                   if (_pin.length == 4) {
//                     Navigator.pop(bottomSheetContext);
//                     await controller.billPayProcess(pin: _pin);
//                   }
//                 },
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
