// // ignore_for_file: unnecessary_to_list_in_spreads

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:qrpay/backend/utils/custom_snackbar.dart';
// import 'package:qrpay/controller/profile/update_profile_controller.dart';
// import 'package:qrpay/widgets/appbar/appbar_widget.dart';
// import 'package:qrpay/widgets/buttons/primary_button.dart';
// import 'package:qrpay/widgets/dropdown/input_dropdown.dart';

// import '../../backend/utils/custom_loading_api.dart';
// import '../../backend/utils/status_data_widget.dart';
// import '../../controller/profile/update_kyc_controller.dart';
// import '../../language/english.dart';
// import '../../routes/routes.dart';
// import '../../utils/custom_color.dart';
// import '../../utils/dimensions.dart';
// import '../../utils/size.dart';
// import '../../widgets/inputs/primary_input_filed.dart';
// import '../../widgets/text_labels/title_heading4_widget.dart';

// class UpdateKycScreen extends StatefulWidget {
//   UpdateKycScreen({super.key});

//   @override
//   State<UpdateKycScreen> createState() => _UpdateKycScreenState();
// }

// class _UpdateKycScreenState extends State<UpdateKycScreen> {
//   final controller = Get.put(UpdateKycController());

//   final UpdateProfileController profController =
//       Get.put(UpdateProfileController());

//   final formKey = GlobalKey<FormState>();

//   @override
//   void initState() {
//     Future.delayed(
//         Duration(seconds: 2), () => Get.bottomSheet(_KYCTypeSheet(context)));
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const AppBarWidget(text: Strings.updateKYC),
//       body: Obx(
//         () => controller.isLoading
//             ? const CustomLoadingAPI()
//             : _bodyWidget(context),
//       ),
//     );
//   }

//   _bodyWidget(BuildContext context) {
//     var data = controller.kycModelData.data.kycStatus;
//     return /* data == 2
//         ? const StatusDataWidget(
//             text: "Pending",
//             icon: Icons.hourglass_empty,
//           )
//         : data == 1
//             ? const StatusDataWidget(
//                 text: "Verified",
//                 icon: Icons.check_circle_outline,
//               )
//             :*/
//         Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: Dimensions.paddingSize * 0.8,
//         vertical: Dimensions.paddingSize * 0.6,
//       ),
//       child: ListView(
//         physics: const BouncingScrollPhysics(),
//         children: [
//           verticalSpace(
//             Dimensions.heightSize * 0.5,
//           ),
//           PrimaryInputWidget(
//             hint: Strings.enterIDNumber.tr,
//             label: Strings.iDNumber.tr,
//             controller: controller.idNumberController,
//           ),
//           verticalSpace(Dimensions.heightSize * 0.9),
//           TitleHeading4Widget(
//             text: Strings.iDtype.tr,
//             textAlign: TextAlign.left,
//             color: CustomColor.primaryLightTextColor,
//             fontSize: Dimensions.headingTextSize3,
//             fontWeight: FontWeight.w600,
//           ),
//           InputDropDown(
//             itemsList: ["BVN", "NIN"],
//             selectMethod: controller.selectedIDType,
//             onChanged: (v) => controller.selectedIDType.value = v!,
//           ),
//           verticalSpace(Dimensions.heightSize * 0.9),
//           Visibility(
//             visible: controller.inputFileFields.isNotEmpty,
//             child: SizedBox(
//               height: MediaQuery.of(context).size.height * 0.3,
//               child: GridView.builder(
//                   physics: const BouncingScrollPhysics(),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2, // Number of columns in the grid
//                     crossAxisSpacing: 10.0, // Spacing between columns
//                     mainAxisSpacing: 10.0, // Spacing between rows
//                   ),
//                   itemCount: controller.inputFileFields.length,
//                   // Number of items in the grid
//                   itemBuilder: (BuildContext context, int index) {
//                     return controller.inputFileFields[index];
//                   }),
//             ),
//           ),
//           Obx(() {
//             return Form(
//               key: formKey,
//               child: Column(
//                 children: [
//                   ...controller.inputFields.map((element) {
//                     return element;
//                   }).toList(),
//                 ],
//               ),
//             );
//           }),
//           _buttonWidget(context),
//         ],
//       ),
//     );
//   }

//   _buttonWidget(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(
//         top: Dimensions.marginSizeVertical * 2,
//       ),
//       child: Obx(
//         () => controller.isUpdateLoading.value
//             ? const CustomLoadingAPI()
//             : PrimaryButton(
//                 title: Strings.updateKYCForm.tr,
//                 onPressed: (() {
//                   if (formKey.currentState!.validate()) {
//                     // controller.kycSubmitProcess();
//                   }
//                 })),
//       ),
//     );
//   }

//   Widget _KYCTypeSheet(BuildContext context) {
//     return Material(
//         child: Padding(
//       padding: EdgeInsets.only(
//         left: Dimensions.marginSizeHorizontal,
//         right: Dimensions.marginSizeVertical,
//       ),
//       child: Column(
//           mainAxisSize: mainMin,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Container(
//                 width: Dimensions.widthSize * 4.5,
//                 height: Dimensions.heightSize * 0.55,
//                 margin: EdgeInsets.only(
//                   top: Dimensions.heightSize,
//                   bottom: Dimensions.heightSize * 1.5,
//                 ),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(
//                     Dimensions.radius,
//                   ),
//                   color: Colors.grey.shade400,
//                 ),
//               ),
//             ),

//             SizedBox(height: 12),
//             const Text(
//               'Kindly select the type of KYC verification you would like to do below.\n\n'
//               'Manual KYC requires that you enter your id number, type and upload images of your id, and its needed to perform transactions on the app. Auto KYC is for virtual account creation and requires that you enter your id number, type and an otp that will be sent to you',
//               style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//             ),

//             SizedBox(height: 20),
//             // profController.profileModel.data?.user.kycnfo == null
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
             
//                 ElevatedButton(
//                   onPressed: () {
//                     Get.back();
//                   },
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: CustomColor.whiteColor,
//                     backgroundColor: CustomColor.primaryLightColor,
//                   ),
//                   child: const Text("Manual KYC"),
//                 ),
//               ],
//             ),

//             SizedBox(height: 20),
//           ]),
//     ));
//   }
// }
