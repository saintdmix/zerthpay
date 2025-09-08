// // main_kyc_screen.dart
// import 'dart:io';
// import 'dart:typed_data';

import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:qrpay/backend/utils/custom_loading_api.dart';
// // import 'package:flutter_liveness_detection/flutter_liveness_detection.dart';
import 'dart:io';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
// import 'package:get/get.dart';
// import 'package:qrpay/controller/profile/update_kyc_controller.dart';
// import 'package:qrpay/utils/basic_screen_imports.dart';
// import 'package:qrpay/views/advKYC/idCaptureScreen.dart';
// import 'package:qrpay/widgets/dropdown/input_dropdown.dart';

// class MultiStepKycScreen extends StatefulWidget {
//   const MultiStepKycScreen({super.key});

//   @override
//   State<MultiStepKycScreen> createState() => _MultiStepKycScreenState();
// }

// class _MultiStepKycScreenState extends State<MultiStepKycScreen> {
//   final PageController _pageController = PageController();
//   final controller = Get.put(UpdateKycController());
//   final FlutterTts flutterTts = FlutterTts();
//   int currentStep = 0;

//   @override
//   void initState() {
//     super.initState();
//     _initializeTTS();
//     Future.delayed(
//         const Duration(seconds: 1), () => Get.bottomSheet(_KYCTypeSheet(context)));
//   }

//   _initializeTTS() async {
//     await flutterTts.setLanguage("en-US");
//     await flutterTts.setSpeechRate(0.8);
//     await flutterTts.setVolume(0.8);
//     await flutterTts.setPitch(1.0);
//   }

//   void _nextStep() {
//     if (currentStep < 2) {
//       setState(() {
//         currentStep++;
//       });
//       _pageController.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   void _previousStep() {
//     if (currentStep > 0) {
//       setState(() {
//         currentStep--;
//       });
//       _pageController.previousPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Update KYC"),
//         backgroundColor: CustomColor.primaryLightColor,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: currentStep > 0 ? _previousStep : () => Get.back(),
//         ),
//       ),
//       body: Column(
//         children: [
//           _buildStepIndicator(),
//           Expanded(
//             child: PageView(
//               controller: _pageController,
//               physics: const NeverScrollableScrollPhysics(),
//               children: [
//                 Step1PersonalDetailsScreen(
//                   controller: controller,
//                   onNext: _nextStep,
//                 ),
//                 Step2IdVerificationScreen(
//                   controller: controller,
//                   onNext: _nextStep,
//                   onPrevious: _previousStep,
//                 ),
//                 Step3LivenessDetectionScreen(
//                   controller: controller,
//                   flutterTts: flutterTts,
//                   onPrevious: _previousStep,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStepIndicator() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           _buildStepCircle(0, "Personal\nDetails"),
//           Expanded(child: _buildStepLine(currentStep > 0)),
//           _buildStepCircle(1, "ID\nVerification"),
//           Expanded(child: _buildStepLine(currentStep > 1)),
//           _buildStepCircle(2, "Face\nVerification"),
//         ],
//       ),
//     );
//   }

//   Widget _buildStepCircle(int step, String label) {
//     bool isActive = currentStep >= step;
//     bool isCurrent = currentStep == step;

//     return Column(
//       children: [
//         Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: isActive ? CustomColor.primaryLightColor : Colors.grey.shade300,
//             border: Border.all(
//               color: isCurrent ? CustomColor.primaryLightColor : Colors.transparent,
//               width: 2,
//             ),
//           ),
//           child: Center(
//             child: isActive
//                 ? const Icon(Icons.check, color: Colors.white, size: 20)
//                 : Text('${step + 1}', style: TextStyle(color: Colors.grey.shade600)),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             fontSize: 10,
//             color: isActive ? CustomColor.primaryLightColor : Colors.grey,
//             fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStepLine(bool isCompleted) {
//     return Container(
//       height: 2,
//       margin: const EdgeInsets.symmetric(horizontal: 8),
//       color: isCompleted ? CustomColor.primaryLightColor : Colors.grey.shade300,
//     );
//   }

//   Widget _KYCTypeSheet(BuildContext context) {
//     return Material(
//       child: Padding(
//         padding: EdgeInsets.only(
//           left: Dimensions.marginSizeHorizontal,
//           right: Dimensions.marginSizeVertical,
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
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
//                   borderRadius: BorderRadius.circular(Dimensions.radius),
//                   color: Colors.grey.shade400,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Complete your KYC verification in 3 simple steps:\n\n'
//               '1. Personal Details\n'
//               '2. ID Document Upload\n'
//               '3. Face Verification\n\n'
//               'This process ensures secure transactions on the app.',
//               style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//             ),
//             const SizedBox(height: 20),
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
//                   child: const Text("Start KYC Process"),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // step1_personal_details.dart
// class Step1PersonalDetailsScreen extends StatefulWidget {
//   final UpdateKycController controller;
//   final VoidCallback onNext;

//   const Step1PersonalDetailsScreen({super.key,
//     required this.controller,
//     required this.onNext,
//   });

//   @override
//   State<Step1PersonalDetailsScreen> createState() => _Step1PersonalDetailsScreenState();
// }

// class _Step1PersonalDetailsScreenState extends State<Step1PersonalDetailsScreen> {
//   final formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: Dimensions.paddingSize * 0.8,
//         vertical: Dimensions.paddingSize * 0.6,
//       ),
//       child: Form(
//         key: formKey,
//         child: ListView(
//           physics: const BouncingScrollPhysics(),
//           children: [
//             verticalSpace(Dimensions.heightSize * 0.5),

//             const Text(
//               "Personal Information",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: CustomColor.primaryLightTextColor,
//               ),
//             ),

//             verticalSpace(Dimensions.heightSize * 0.5),

//             Text(
//               "Please provide your personal details below. All fields are required.",
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade600,
//               ),
//             ),

//             verticalSpace(Dimensions.heightSize),

//             // Add all personal detail fields here (excluding ID fields)
//             Obx(() {
//               return Column(
//                 children: [
//                   ...widget.controller.personalDetailsFields.map((element) {
//                     return Column(
//                       children: [
//                         element,
//                         verticalSpace(Dimensions.heightSize * 0.9),
//                       ],
//                     );
//                   }),
//                 ],
//               );
//             }),

//             verticalSpace(Dimensions.heightSize * 2),

//             Obx(
//               () => widget.controller.isUpdateLoading
//                   ? const CustomLoadingAPI()
//                   : PrimaryButton(
//                       title: "Continue to ID Verification",
//                       onPressed: () {
//                         if (formKey.currentState!.validate()) {
//                           widget.onNext();
//                         }
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // step2_id_verification.dart
// class Step2IdVerificationScreen extends StatefulWidget {
//   final UpdateKycController controller;
//   final VoidCallback onNext;
//   final VoidCallback onPrevious;

//   const Step2IdVerificationScreen({super.key,
//     required this.controller,
//     required this.onNext,
//     required this.onPrevious,
//   });

//   @override
//   State<Step2IdVerificationScreen> createState() => _Step2IdVerificationScreenState();
// }

// class _Step2IdVerificationScreenState extends State<Step2IdVerificationScreen> {
//   final formKey = GlobalKey<FormState>();
//   File? frontImage;
//   File? backImage;
//   bool isDetectingCard = false;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: Dimensions.paddingSize * 0.8,
//         vertical: Dimensions.paddingSize * 0.6,
//       ),
//       child: Form(
//         key: formKey,
//         child: ListView(
//           physics: const BouncingScrollPhysics(),
//           children: [
//             verticalSpace(Dimensions.heightSize * 0.5),

//             const Text(
//               "ID Document Verification",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: CustomColor.primaryLightTextColor,
//               ),
//             ),

//             verticalSpace(Dimensions.heightSize * 0.5),

//             Text(
//               "Please provide your ID details and upload clear photos of your ID document.",
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade600,
//               ),
//             ),

//             verticalSpace(Dimensions.heightSize),

//             PrimaryInputWidget(
//               hint: Strings.enterIDNumber.tr,
//               label: Strings.iDNumber.tr,
//               controller: widget.controller.idNumberController,
//             ),

//             verticalSpace(Dimensions.heightSize * 0.9),

//             TitleHeading4Widget(
//               text: Strings.iDtype.tr,
//               textAlign: TextAlign.left,
//               color: CustomColor.primaryLightTextColor,
//               fontSize: Dimensions.headingTextSize3,
//               fontWeight: FontWeight.w600,
//             ),

//             InputDropDown(
//               itemsList: ["BVN", "NIN", "Driver's License", "Voter's Card", "Passport"],
//               selectMethod: widget.controller.selectedIDType,
//               onChanged: (v) => widget.controller.selectedIDType.value = v!,
//             ),

//             verticalSpace(Dimensions.heightSize),

//             _buildIdCaptureSection(),

//             verticalSpace(Dimensions.heightSize * 2),

//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: widget.onPrevious,
//                     child: const Text("Previous"),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Obx(
//                     () => widget.controller.isUpdateLoading
//                         ? const CustomLoadingAPI()
//                         : PrimaryButton(
//                             title: "Submit & Continue",
//                             onPressed: () {
//                               if (_validateIdDocuments()) {
//                                 _submitIdDetails();
//                               }
//                             },
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildIdCaptureSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "ID Document Photos",
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: CustomColor.primaryLightTextColor,
//           ),
//         ),

//         verticalSpace(Dimensions.heightSize * 0.5),

//         Row(
//           children: [
//             Expanded(
//               child: _buildIdCaptureCard(
//                 title: "Front Side",
//                 image: frontImage,
//                 onTap: () => _captureIdImage(true),
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: _buildIdCaptureCard(
//                 title: "Back Side",
//                 image: backImage,
//                 onTap: () => _captureIdImage(false),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildIdCaptureCard({
//     required String title,
//     File? image,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 120,
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: image != null ? CustomColor.primaryLightColor : Colors.grey.shade300,
//             width: 2,
//             style: BorderStyle.solid,
//           ),
//           borderRadius: BorderRadius.circular(12),
//           color: image != null ? CustomColor.primaryLightColor.withOpacity(0.1) : Colors.grey.shade50,
//         ),
//         child: image != null
//             ? Stack(
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.file(
//                       image,
//                       width: double.infinity,
//                       height: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     top: 4,
//                     right: 4,
//                     child: Container(
//                       decoration: const BoxDecoration(
//                         color: Colors.green,
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(
//                         Icons.check,
//                         color: Colors.white,
//                         size: 16,
//                       ),
//                     ),
//                   ),
//                 ],
//               )
//             : Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.camera_alt,
//                     size: 32,
//                     color: Colors.grey.shade400,
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey.shade600,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     "Tap to capture",
//                     style: TextStyle(
//                       fontSize: 10,
//                       color: Colors.grey.shade500,
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }

//   Future<void> _captureIdImage(bool isFront) async {
//     setState(() {
//       isDetectingCard = true;
//     });

//     try {
//       // Navigate to ID capture screen with rectangle overlay
//       final result = await Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => IdCaptureScreen(
//             title: isFront ? "Capture ID Front" : "Capture ID Back",
//             instructions: isFront
//                 ? "Position the front of your ID within the frame"
//                 : "Position the back of your ID within the frame",
//           ),
//         ),
//       );

//       if (result != null && result is File) {
//         setState(() {
//           if (isFront) {
//             frontImage = result;
//           } else {
//             backImage = result;
//           }
//         });

//         // Validate if it's actually an ID card
//         bool isValidId = await _validateIdCard(result);
//         if (!isValidId) {
//           Get.snackbar(
//             "Invalid Document",
//             "Please make sure you're capturing a valid ID document",
//             snackPosition: SnackPosition.TOP,
//             backgroundColor: Colors.red,
//             colorText: Colors.white,
//           );
//         }
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Failed to capture image: $e",
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       setState(() {
//         isDetectingCard = false;
//       });
//     }
//   }

//   Future<bool> _validateIdCard(File imageFile) async {
//     // Add your ID validation logic here
//     // This could involve calling an ML model or API to detect if the image contains an ID
//     // For now, we'll just return true
//     await Future.delayed(const Duration(seconds: 1));
//     return true;
//   }

//   bool _validateIdDocuments() {
//     if (formKey.currentState?.validate() != true) {
//       return false;
//     }

//     if (frontImage == null) {
//       Get.snackbar(
//         "Missing Document",
//         "Please capture the front side of your ID",
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: Colors.orange,
//         colorText: Colors.white,
//       );
//       return false;
//     }

//     if (backImage == null) {
//       Get.snackbar(
//         "Missing Document",
//         "Please capture the back side of your ID",
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: Colors.orange,
//         colorText: Colors.white,
//       );
//       return false;
//     }

//     return true;
//   }

//   Future<void> _submitIdDetails() async {
//     try {
//       // widget.controller.isUpdateLoading.value = true;

//       // Create form data with ID details and images
//       Map<String, dynamic> formData = {
//         'id_number': widget.controller.idNumberController.text,
//         'id_type': widget.controller.selectedIDType.value,
//         'front_image': frontImage,
//         'back_image': backImage,
//       };

//       // Submit to your API endpoint
//       bool success = await widget.controller.submitIdDetails(formData);

//       if (success) {
//         Get.snackbar(
//           "Success",
//           "ID details submitted successfully",
//           snackPosition: SnackPosition.TOP,
//           backgroundColor: Colors.green,
//           colorText: Colors.white,
//         );
//         widget.onNext();
//       } else {
//         Get.snackbar(
//           "Error",
//           "Failed to submit ID details",
//           snackPosition: SnackPosition.TOP,
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "An error occurred: $e",
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       // widget.controller.isUpdateLoading.value = false;
//     }
//   }
// }

// // step3_liveness_detection.dart
// class Step3LivenessDetectionScreen extends StatefulWidget {
//   final UpdateKycController controller;
//   final FlutterTts flutterTts;
//   final VoidCallback onPrevious;

//   const Step3LivenessDetectionScreen({super.key,
//     required this.controller,
//     required this.flutterTts,
//     required this.onPrevious,
//   });

//   @override
//   State<Step3LivenessDetectionScreen> createState() => _Step3LivenessDetectionScreenState();
// }

// class _Step3LivenessDetectionScreenState extends State<Step3LivenessDetectionScreen> {
//   bool isProcessing = false;
//   bool hasStarted = false;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: Dimensions.paddingSize * 0.8,
//         vertical: Dimensions.paddingSize * 0.6,
//       ),
//       child: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               physics: const BouncingScrollPhysics(),
//               children: [
//                 verticalSpace(Dimensions.heightSize * 0.5),

//                 const Text(
//                   "Face Verification",
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: CustomColor.primaryLightTextColor,
//                   ),
//                 ),

//                 verticalSpace(Dimensions.heightSize * 0.5),

//                 Text(
//                   "Complete the final step by following the facial verification instructions. This ensures the security of your account.",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey.shade600,
//                   ),
//                 ),

//                 verticalSpace(Dimensions.heightSize),

//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: CustomColor.primaryLightColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: CustomColor.primaryLightColor.withOpacity(0.3),
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       Icon(
//                         Icons.face,
//                         size: 64,
//                         color: CustomColor.primaryLightColor,
//                       ),
//                       const SizedBox(height: 16),
//                       const Text(
//                         "Instructions:",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: CustomColor.primaryLightTextColor,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildInstructionItem("• Position your face in the center of the screen"),
//                           _buildInstructionItem("• Follow the voice prompts carefully"),
//                           _buildInstructionItem("• Ensure good lighting on your face"),
//                           _buildInstructionItem("• Keep your face visible throughout"),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 verticalSpace(Dimensions.heightSize * 2),
//               ],
//             ),
//           ),

//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: widget.onPrevious,
//                   child: const Text("Previous"),
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: isProcessing
//                     ? const CustomLoadingAPI()
//                     : PrimaryButton(
//                         title: hasStarted ? "Start Verification" : "Begin Face Verification",
//                         onPressed: _startLivenessDetection,
//                       ),
//               ),
//             ],
//           ),

//           verticalSpace(Dimensions.heightSize),
//         ],
//       ),
//     );
//   }

//   Widget _buildInstructionItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 4),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: 13,
//           color: Colors.grey.shade700,
//         ),
//       ),
//     );
//   }

//   Future<void> _startLivenessDetection() async {
//     setState(() {
//       isProcessing = true;
//       hasStarted = true;
//     });

//     try {
//       await widget.flutterTts.speak("Please follow the instructions for face verification");
//       await Future.delayed(const Duration(seconds: 2));

//       // final result = await Navigator.push(
//         // context,
//         // MaterialPageRoute(
//         //   builder: (context) => LivenessDetectionScreen(
//         //     flutterTts: widget.flutterTts,
//         //   ),
//         // ),
//       // );

//       // if (result != null && result is Map<String, dynamic>) {
//       //   await _submitLivenessResult(result);
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Face verification failed: $e",
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       setState(() {
//         isProcessing = false;
//       });
//     }
//   }

//   Future<void> _submitLivenessResult(Map<String, dynamic> result) async {
//     try {
//       // Submit the face photo to the passive liveness API
//       bool success = await widget.controller.submitPassiveLiveness(result['face_photo']);

//       if (success) {
//         await widget.flutterTts.speak("Congratulations! Your KYC has been successfully updated.");

//         Get.dialog(
//           AlertDialog(
//             title: const Text("KYC Updated Successfully!"),
//             content: const Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(
//                   Icons.check_circle,
//                   size: 64,
//                   color: Colors.green,
//                 ),
//                 SizedBox(height: 16),
//                 Text(
//                   "Your KYC verification has been completed successfully. You can now enjoy full access to all app features.",
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   Get.back(); // Close dialog
//                   Get.back(); // Go back to previous screen
//                 },
//                 child: const Text("Continue"),
//               ),
//             ],
//           ),
//           barrierDismissible: false,
//         );
//       } else {
//         Get.snackbar(
//           "Verification Failed",
//           "Face verification could not be completed. Please try again.",
//           snackPosition: SnackPosition.TOP,
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Failed to submit verification: $e",
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     }
//   }
// }

import 'dart:convert';

// import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_liveness_detection/flutter_liveness_detection.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/controller/profile/update_profile_controller.dart';
import 'package:qrpay/widgets/dropdown/input_dropdown.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';

import '../../backend/utils/custom_loading_api.dart';
import '../../controller/profile/update_kyc_controller.dart';
import '../../language/english.dart';
import '../../routes/routes.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../utils/size.dart';
import '../../widgets/inputs/primary_input_filed.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class UpdateKycScreenn extends StatefulWidget {
  const UpdateKycScreenn({super.key});

  @override
  State<UpdateKycScreenn> createState() => _UpdateKycScreennState();
}

class _UpdateKycScreennState extends State<UpdateKycScreenn> {
  final controller = Get.put(UpdateKycController());
  final UpdateProfileController profController =
      Get.put(UpdateProfileController());
  final formKey = GlobalKey<FormState>();
  final PageController pageController = PageController();
  final RxInt currentStep = 0.obs;
  final FlutterTts flutterTts = FlutterTts();
  // CameraController? cameraController;
  // RxBool isCameraInitialized = false.obs;
  // RxBool isCapturingID = false.obs;
  // RxString capturedIDImagePath = "".obs;
  // RxString idCaptureStep = "front".obs; // front, back, complete
  // List<String> capturedImages = [];
  
  // Form controllers
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController bvnController = TextEditingController();
  final TextEditingController ninController = TextEditingController();
  
  // Countries list
  List<Map<String, dynamic>> countries = [];
  String selectedCountryIso3 = '';
  
  // KYC fields from API
  RxBool isLoadingKycFields = false.obs;
  Map<String, dynamic> kycFieldsData = {};

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2),
        () => Get.bottomSheet(_KYCTypeSheet(context)));
    _initializeTTS();
    _loadKycFields();
    super.initState();
  }

  _initializeTTS() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(0.5);
    await flutterTts.setPitch(1.0);
  }

  @override
  void dispose() {
    dateOfBirthController.dispose();
    bvnController.dispose();
    ninController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(Strings.updateKYC),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : Column(
                children: [
                  _buildStepIndicator(),
                  Expanded(
                    child: PageView(
                      controller: pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: (index) => currentStep.value = index,
                      children: [
                        _bodyWidget(context), // Step 1: Date of birth
                        // _buildIDVerificationStep(), // Commented out - ID verification
                        _buildLivenessStep(), // Step 2: Face verification
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Obx(() => Container(
          padding: EdgeInsets.all(Dimensions.paddingSize),
          child: Row(
            children: List.generate(2, (index) {
              bool isActive = currentStep.value >= index;
              bool isCompleted = currentStep.value > index;
              
              List<String> stepLabels = ['Date of Birth', 'Face Verification'];

              return Expanded(
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isCompleted
                                ? Colors.green
                                : isActive
                                    ? CustomColor.primaryLightColor
                                    : Colors.grey.shade300,
                          ),
                          child: Icon(
                            isCompleted ? Icons.check : Icons.circle,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          stepLabels[index],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                            color: isActive ? CustomColor.primaryLightColor : Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    if (index < 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.only(bottom: 20),
                          color: currentStep.value > index
                              ? Colors.green
                              : Colors.grey.shade300,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ));
  }

  _bodyWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * 0.8,
        vertical: Dimensions.paddingSize * 0.6,
      ),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const SizedBox(height: 20),
          const Text(
            'Personal Information',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.primaryLightTextColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Please provide your personal details to continue. You must provide either your BVN or NIN along with your date of birth.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          Form(
            key: formKey,
            child: Column(
              children: [
                // Date of Birth Field
                GestureDetector(
                  onTap: _selectDateOfBirth,
                  child: AbsorbPointer(
                    child: PrimaryInputWidget(
                      hint: 'Select your date of birth',
                      label: 'Date of Birth *',
                      controller: dateOfBirthController,
                      readOnly: true,
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                  ),
                ),
                verticalSpace(Dimensions.heightSize * 0.9),
                
                // BVN Field
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: bvnController.text.isNotEmpty 
                          ? Colors.green.shade300 
                          : Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                  child: PrimaryInputWidget(
                    hint: 'Enter your 11-digit BVN',
                    label: 'BVN (provide either BVN or NIN)',
                    controller: bvnController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [LengthLimitingTextInputFormatter(11)],
                    onChanged: (value) => setState(() {}),
                  ),
                ),
                verticalSpace(Dimensions.heightSize * 0.9),
                
                // OR divider
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey.shade400)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'OR',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey.shade400)),
                  ],
                ),
                verticalSpace(Dimensions.heightSize * 0.9),
                
                // NIN Field
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: ninController.text.isNotEmpty 
                          ? Colors.green.shade300 
                          : Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                  child: PrimaryInputWidget(
                    hint: 'Enter your 11-digit NIN',
                    label: 'NIN (provide either BVN or NIN)',
                    controller: ninController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [LengthLimitingTextInputFormatter(11)],
                    onChanged: (value) => setState(() {}),
                  ),
                ),
                
                verticalSpace(Dimensions.heightSize * 0.5),
                
                // Status indicator
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (bvnController.text.isNotEmpty || ninController.text.isNotEmpty)
                        ? Colors.green.shade50
                        : Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: (bvnController.text.isNotEmpty || ninController.text.isNotEmpty)
                          ? Colors.green.shade200
                          : Colors.orange.shade200,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        (bvnController.text.isNotEmpty || ninController.text.isNotEmpty)
                            ? Icons.check_circle
                            : Icons.info,
                        color: (bvnController.text.isNotEmpty || ninController.text.isNotEmpty)
                            ? Colors.green.shade600
                            : Colors.orange.shade600,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          (bvnController.text.isNotEmpty || ninController.text.isNotEmpty)
                              ? 'ID verification details provided ✓'
                              : 'Please provide either your BVN or NIN to continue',
                          style: TextStyle(
                            fontSize: 12,
                            color: (bvnController.text.isNotEmpty || ninController.text.isNotEmpty)
                                ? Colors.green.shade700
                                : Colors.orange.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Obx(() => controller.isUpdateLoading.value
              ? const CustomLoadingAPI()
              : _buildNavigationButton(
                  'Continue to Face Verification',
                  () => _submitKycAndProceed(),
                )),
          verticalSpace(Dimensions.heightSize),
        ],
      ),
    );
  }

  // Widget _buildIDVerificationStep() {
  //   return Container(
  //     margin: EdgeInsets.symmetric(
  //       horizontal: Dimensions.paddingSize * 0.8,
  //       vertical: Dimensions.paddingSize * 0.6,
  //     ),
  //     child: ListView(
  //       physics: const BouncingScrollPhysics(),
  //       children: [
  //         const SizedBox(height: 20),
  //         const Text(
  //           'Identity Verification',
  //           style: TextStyle(
  //             fontSize: 24,
  //             fontWeight: FontWeight.bold,
  //             color: CustomColor.primaryLightTextColor,
  //           ),
  //         ),
  //         const SizedBox(height: 10),
  //         Text(
  //           'Please provide your ID details and capture clear photos of your ID card.',
  //           style: TextStyle(
  //             fontSize: 14,
  //             color: Colors.grey.shade600,
  //           ),
  //         ),
  //         const SizedBox(height: 30),

  //         // ID Number Input
  //         PrimaryInputWidget(
  //           hint: Strings.enterIDNumber.tr,
  //           label: Strings.iDNumber.tr,
  //           controller: controller.idNumberController,
  //         ),
  //         verticalSpace(Dimensions.heightSize * 0.9),

  //         // ID Type Selection
  //         TitleHeading4Widget(
  //           text: Strings.iDtype.tr,
  //           textAlign: TextAlign.left,
  //           color: CustomColor.primaryLightTextColor,
  //           fontSize: Dimensions.headingTextSize3,
  //           fontWeight: FontWeight.w600,
  //         ),
  //         InputDropDown(
  //           itemsList: const ["BVN", "NIN"],
  //           selectMethod: controller.selectedIDType,
  //           onChanged: (v) => controller.selectedIDType.value = v!,
  //         ),
  //         verticalSpace(Dimensions.heightSize * 0.9),

  //         // ID Card Capture Section
  //         _buildIDCaptureSection(),

  //         const SizedBox(height: 40),
  //         Obx(() => controller.isUpdateLoading
  //             ? const CustomLoadingAPI()
  //             : _buildIDNavigationButton()),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildIDNavigationButton() {
  //   final bool canProceed = capturedImages.length >= 2;

  //   return SizedBox(
  //     width: double.infinity,
  //     height: 50,
  //     child: ElevatedButton(
  //       onPressed: canProceed
  //           ? () => _submitIDAndProceed()
  //           : () {
  //               Get.snackbar(
  //                 'Incomplete',
  //                 'Please capture both sides of your ID card first',
  //                 backgroundColor: Colors.orange.shade100,
  //                 colorText: Colors.orange.shade800,
  //               );
  //             },
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor:
  //             canProceed ? CustomColor.primaryLightColor : Colors.grey.shade400,
  //         foregroundColor: Colors.white,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(12),
  //         ),
  //         elevation: 0,
  //       ),
  //       child: Text(
  //         canProceed ? 'Submit ID Details' : 'Complete ID Capture First',
  //         style: const TextStyle(
  //           fontSize: 16,
  //           fontWeight: FontWeight.w600,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildIDCaptureSection() {
  //   return Obx(() => Container(
  //         decoration: BoxDecoration(
  //           color: Colors.grey.shade50,
  //           borderRadius: BorderRadius.circular(12),
  //           border: Border.all(color: Colors.grey.shade300),
  //         ),
  //         padding: const EdgeInsets.all(20),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               'ID Card Photos',
  //               style: TextStyle(
  //                 fontSize: 18,
  //                 fontWeight: FontWeight.w600,
  //                 color: CustomColor.primaryLightTextColor,
  //               ),
  //             ),
  //             const SizedBox(height: 10),
  //             Text(
  //               'Capture clear photos of both sides of your ID card',
  //               style: TextStyle(
  //                 fontSize: 14,
  //                 color: Colors.grey.shade600,
  //               ),
  //             ),
  //             const SizedBox(height: 20),

  //             // Progress indicator
  //             Row(
  //               children: [
  //                 _buildCaptureProgressItem(
  //                     "Front Side", capturedImages.isNotEmpty, 0),
  //                 const SizedBox(width: 20),
  //                 Container(
  //                     width: 30,
  //                     height: 2,
  //                     color: capturedImages.isNotEmpty
  //                         ? Colors.green
  //                         : Colors.grey.shade300),
  //                 const SizedBox(width: 20),
  //                 _buildCaptureProgressItem(
  //                     "Back Side", capturedImages.length >= 2, 1),
  //               ],
  //             ),

  //             const SizedBox(height: 30),

  //             // Camera view or captured images
  //             if (isCapturingID.value)
  //               _buildCameraView()
  //             else
  //               _buildCapturePreview(),

  //             const SizedBox(height: 20),

  //             // Action buttons
  //             if (!isCapturingID.value) ...[
  //               Row(
  //                 children: [
  //                   Expanded(
  //                     child: ElevatedButton.icon(
  //                       onPressed: capturedImages.isEmpty
  //                           ? () => _startIDCapture("front")
  //                           : capturedImages.length == 1
  //                               ? () => _startIDCapture("back")
  //                               : null,
  //                       icon: Icon(Icons.camera_alt),
  //                       label: Text(
  //                         capturedImages.isEmpty
  //                             ? 'Capture Front Side'
  //                             : capturedImages.length == 1
  //                                 ? 'Capture Back Side'
  //                                 : 'Capture Complete',
  //                       ),
  //                       style: ElevatedButton.styleFrom(
  //                         backgroundColor: capturedImages.length >= 2
  //                             ? Colors.green
  //                             : CustomColor.primaryLightColor,
  //                         foregroundColor: Colors.white,
  //                         padding: const EdgeInsets.symmetric(vertical: 12),
  //                       ),
  //                     ),
  //                   ),
  //                   if (capturedImages.isNotEmpty) ...[
  //                     const SizedBox(width: 10),
  //                     ElevatedButton.icon(
  //                       onPressed: _clearCapturedImages,
  //                       icon: Icon(Icons.refresh),
  //                       label: Text('Retake'),
  //                       style: ElevatedButton.styleFrom(
  //                         backgroundColor: Colors.orange,
  //                         foregroundColor: Colors.white,
  //                         padding: const EdgeInsets.symmetric(vertical: 12),
  //                       ),
  //                     ),
  //                   ],
  //                 ],
  //               ),
  //             ],
  //           ],
  //         ),
  //       ));
  // }

  // Widget _buildCaptureProgressItem(String title, bool isCompleted, int step) {
  //   return Row(
  //     children: [
  //       Container(
  //         width: 24,
  //         height: 24,
  //         decoration: BoxDecoration(
  //           shape: BoxShape.circle,
  //           color: isCompleted ? Colors.green : Colors.grey.shade300,
  //         ),
  //         child: Icon(
  //           isCompleted ? Icons.check : Icons.circle,
  //           color: Colors.white,
  //           size: 16,
  //         ),
  //       ),
  //       const SizedBox(width: 8),
  //       Text(
  //         title,
  //         style: TextStyle(
  //           fontSize: 12,
  //           fontWeight: isCompleted ? FontWeight.w600 : FontWeight.normal,
  //           color: isCompleted ? Colors.green : Colors.grey.shade600,
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildCameraView() {
  //   return Container(
  //     height: 250,
  //     width: double.infinity,
  //     decoration: BoxDecoration(
  //       color: Colors.black,
  //       borderRadius: BorderRadius.circular(12),
  //     ),
  //     child: Obx(() => isCameraInitialized.value
  //         ? ClipRRect(
  //             borderRadius: BorderRadius.circular(12),
  //             child: Stack(
  //               children: [
  //                 // Camera preview
  //                 Positioned.fill(
  //                   child: AspectRatio(
  //                     aspectRatio: cameraController!.value.aspectRatio,
  //                     child: CameraPreview(cameraController!),
  //                   ),
  //                 ),
  //                 // ID Card overlay guide
  //                 _buildIDCardOverlay(),
  //                 // Instructions overlay
  //                 Positioned(
  //                   top: 20,
  //                   left: 20,
  //                   right: 20,
  //                   child: Container(
  //                     padding: const EdgeInsets.symmetric(
  //                         horizontal: 16, vertical: 8),
  //                     decoration: BoxDecoration(
  //                       color: Colors.black.withOpacity(0.7),
  //                       borderRadius: BorderRadius.circular(20),
  //                     ),
  //                     child: Text(
  //                       idCaptureStep.value == "front"
  //                           ? "Position the FRONT of your ID card within the rectangle"
  //                           : "Position the BACK of your ID card within the rectangle",
  //                       style: const TextStyle(
  //                         color: Colors.white,
  //                         fontSize: 12,
  //                         fontWeight: FontWeight.w500,
  //                       ),
  //                       textAlign: TextAlign.center,
  //                     ),
  //                   ),
  //                 ),
  //                 // Capture button
  //                 Positioned(
  //                   bottom: 20,
  //                   left: 0,
  //                   right: 0,
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                     children: [
  //                       // Cancel button
  //                       CircleAvatar(
  //                         radius: 25,
  //                         backgroundColor: Colors.red.withOpacity(0.8),
  //                         child: IconButton(
  //                           onPressed: _cancelIDCapture,
  //                           icon: const Icon(Icons.close, color: Colors.white),
  //                         ),
  //                       ),
  //                       // Capture button
  //                       CircleAvatar(
  //                         radius: 35,
  //                         backgroundColor: Colors.white,
  //                         child: IconButton(
  //                           onPressed: _captureIDImage,
  //                           icon: const Icon(
  //                             Icons.camera,
  //                             color: Colors.black,
  //                             size: 30,
  //                           ),
  //                         ),
  //                       ),
  //                       // Flash toggle
  //                       CircleAvatar(
  //                         radius: 25,
  //                         backgroundColor: Colors.grey.withOpacity(0.8),
  //                         child: IconButton(
  //                           onPressed: _toggleFlash,
  //                           icon: const Icon(Icons.flash_auto,
  //                               color: Colors.white),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           )
  //         : const Center(
  //             child: CircularProgressIndicator(color: Colors.white),
  //           )),
  //   );
  // }

  // Widget _buildIDCardOverlay() {
  //   return CustomPaint(
  //     size: Size.infinite,
  //     painter: IDCardOverlayPainter(),
  //   );
  // }

  // Widget _buildCapturePreview() {
  //   if (capturedImages.isEmpty) {
  //     return Container(
  //       height: 200,
  //       decoration: BoxDecoration(
  //         color: Colors.grey.shade100,
  //         borderRadius: BorderRadius.circular(12),
  //         border:
  //             Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
  //       ),
  //       child: Center(
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             Icon(
  //               Icons.credit_card,
  //               size: 48,
  //               color: Colors.grey.shade400,
  //             ),
  //             const SizedBox(height: 10),
  //             Text(
  //               'No ID photos captured yet',
  //               style: TextStyle(
  //                 color: Colors.grey.shade500,
  //                 fontSize: 14,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     );
  //   }

  //   return Column(
  //     children: [
  //       // Front side preview
  //       if (capturedImages.isNotEmpty) ...[
  //         _buildImagePreviewCard("Front Side", capturedImages[0], 0),
  //         const SizedBox(height: 15),
  //       ],
  //       // Back side preview
  //       if (capturedImages.length >= 2)
  //         _buildImagePreviewCard("Back Side", capturedImages[1], 1),
  //     ],
  //   );
  // }

  // Widget _buildImagePreviewCard(String title, String imagePath, int index) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(8),
  //       border: Border.all(color: Colors.grey.shade300),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.all(8.0),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Text(
  //                 title,
  //                 style: const TextStyle(
  //                   fontWeight: FontWeight.w600,
  //                   fontSize: 14,
  //                 ),
  //               ),
  //               IconButton(
  //                 onPressed: () => _retakeImage(index),
  //                 icon: const Icon(Icons.refresh, size: 18),
  //                 padding: EdgeInsets.zero,
  //                 constraints: const BoxConstraints(),
  //               ),
  //             ],
  //           ),
  //         ),
  //         ClipRRect(
  //           borderRadius: const BorderRadius.only(
  //             bottomLeft: Radius.circular(8),
  //             bottomRight: Radius.circular(8),
  //           ),
  //           child: Image.file(
  //             File(imagePath),
  //             width: double.infinity,
  //             height: 120,
  //             fit: BoxFit.cover,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Future<void> _startIDCapture(String side) async {
  //   try {
  //     idCaptureStep.value = side;
  //     isCapturingID.value = true;

  //     // Initialize camera
  //     final cameras = await availableCameras();
  //     if (cameras.isEmpty) {
  //       Get.snackbar('Error', 'No camera available');
  //       return;
  //     }

  //     cameraController = CameraController(
  //       cameras.first,
  //       ResolutionPreset.high,
  //       enableAudio: false,
  //     );

  //     await cameraController!.initialize();
  //     isCameraInitialized.value = true;
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to initialize camera: $e');
  //     _cancelIDCapture();
  //   }
  // }

  // Future<void> _captureIDImage() async {
  //   if (cameraController == null || !cameraController!.value.isInitialized) {
  //     return;
  //   }

  //   try {
  //     final XFile image = await cameraController!.takePicture();
  //     capturedImages.add(image.path);

  //     await cameraController!.dispose();
  //     cameraController = null;
  //     isCameraInitialized.value = false;
  //     isCapturingID.value = false;

  //     // Show success feedback
  //     Get.snackbar(
  //       'Success',
  //       '${idCaptureStep.value.toUpperCase()} side captured successfully',
  //       backgroundColor: Colors.green.shade100,
  //       colorText: Colors.green.shade800,
  //     );

  //     // Auto-start back side capture if front is complete
  //     if (idCaptureStep.value == "front" && capturedImages.length == 1) {
  //       await Future.delayed(const Duration(seconds: 1));
  //       _startIDCapture("back");
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to capture image: $e');
  //   }
  // }

  // void _cancelIDCapture() async {
  //   if (cameraController != null) {
  //     await cameraController!.dispose();
  //     cameraController = null;
  //   }
  //   isCameraInitialized.value = false;
  //   isCapturingID.value = false;
  // }

  // Future<void> _toggleFlash() async {
  //   if (cameraController != null && cameraController!.value.isInitialized) {
  //     final flashMode = cameraController!.value.flashMode == FlashMode.off
  //         ? FlashMode.torch
  //         : FlashMode.off;
  //     await cameraController!.setFlashMode(flashMode);
  //   }
  // }

  // void _clearCapturedImages() {
  //   capturedImages.clear();
  //   idCaptureStep.value = "front";
  // }

  // void _retakeImage(int index) async {
  //   if (index == 0) {
  //     // Retake front - clear all and start over
  //     capturedImages.clear();
  //     _startIDCapture("front");
  //   } else {
  //     // Retake back - remove only back image
  //     if (capturedImages.length >= 2) {
  //       capturedImages.removeAt(1);
  //     }
  //     _startIDCapture("back");
  //   }
  // }

  Widget _buildLivenessStep() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * 0.8,
        vertical: Dimensions.paddingSize * 0.6,
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Face Verification',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: CustomColor.primaryLightTextColor,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Please complete the face verification to finish your KYC process.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            _buildAnimatedFaceIcon(),
            const SizedBox(height: 30),
            Text(
              'Face Verification Instructions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.blue.shade800,
              ),
            ),
            const SizedBox(height: 20),
            _buildInstructionsWithTTS(),
            const SizedBox(height: 40),
            _buildNavigationButton(
              'Start Face Verification',
              () => _startLivenessDetection(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedFaceIcon() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.8, end: 1.2),
      duration: const Duration(seconds: 2),
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(
              Icons.face_outlined,
              size: 80,
              color: Colors.blue.shade600,
            ),
          ),
        );
      },
      onEnd: () => setState(() {}), // Restart animation
    );
  }

  Widget _buildInstructionsWithTTS() {
    final instructions = [
      'Step 1: Look directly at the camera',
      'Step 2: Follow the on-screen instructions',
      'Step 3: Ensure good lighting on your face',
      'Step 4: Remove glasses if wearing any',
      'Step 5: Stay still during verification',
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Instructions:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => _speakInstructions(instructions),
                icon: const Icon(Icons.volume_up),
                tooltip: 'Listen to instructions',
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...instructions.map((instruction) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.only(top: 6, right: 10),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade600,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        instruction,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue.shade700,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Future<void> _speakInstructions(List<String> instructions) async {
    for (String instruction in instructions) {
      await flutterTts.speak(instruction);
      await Future.delayed(const Duration(seconds: 3));
    }
  }

  Widget _buildNavigationButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: CustomColor.primaryLightColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Future<void> _loadKycFields() async {
    try {
      isLoadingKycFields.value = true;
      final response = await http.get(
        Uri.parse('${ApiEndpoint.baseUrl}/user/kyc'),
        headers: {
          'Authorization': 'Bearer ${LocalStorages.getToken()}',
          'Content-Type': 'application/json',
        },
      );
      
      if (response.statusCode == 200) {
        kycFieldsData = jsonDecode(response.body);
        print('KYC Fields loaded: $kycFieldsData');
      }
    } catch (e) {
      print('Error loading KYC fields: $e');
    } finally {
      isLoadingKycFields.value = false;
    }
  }
  
  Future<void> _submitKycAndProceed() async {
    // Validation
    if (dateOfBirthController.text.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select your date of birth',
        backgroundColor: Colors.orange.shade100,
        colorText: Colors.orange.shade800,
      );
      return;
    }
    
    // Check if at least one ID field is provided
    if (bvnController.text.isEmpty && ninController.text.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please provide either your BVN or NIN',
        backgroundColor: Colors.orange.shade100,
        colorText: Colors.orange.shade800,
      );
      return;
    }
    
    // Validate BVN format if provided
    if (bvnController.text.isNotEmpty && bvnController.text.length != 11) {
      Get.snackbar(
        'Validation Error',
        'BVN must be exactly 11 digits',
        backgroundColor: Colors.orange.shade100,
        colorText: Colors.orange.shade800,
      );
      return;
    }
    
    // Validate NIN format if provided
    if (ninController.text.isNotEmpty && ninController.text.length != 11) {
      Get.snackbar(
        'Validation Error',
        'NIN must be exactly 11 digits',
        backgroundColor: Colors.orange.shade100,
        colorText: Colors.orange.shade800,
      );
      return;
    }
    
    try {
      controller.isUpdateLoading.value = true;
      
      // Prepare the request body
      Map<String, String> requestBody = {
        'date_of_birth': dateOfBirthController.text,
      };
      
      // Add BVN if provided
      if (bvnController.text.isNotEmpty) {
        requestBody['bvn'] = bvnController.text.trim();
      }
      
      // Add NIN if provided
      if (ninController.text.isNotEmpty) {
        requestBody['nin'] = ninController.text.trim();
      }
      
      print('Submitting KYC data: $requestBody');
      
      // Submit KYC data
      final response = await http.post(
        Uri.parse('${ApiEndpoint.baseUrl}/user/kyc/submit'),
        headers: {
          'Authorization': 'Bearer ${LocalStorages.getToken()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );
      
      print('KYC Submit Response Status: ${response.statusCode}');
      print('KYC Submit Response Body: ${response.body}');
      
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        
        // Check if submission was successful
        if (responseData['status'] == true || responseData['success'] == true || 
            (responseData['message'] != null && responseData['message']['success'] != null)) {
          Get.snackbar(
            'Success',
            'Personal information submitted successfully',
            backgroundColor: Colors.green.shade100,
            colorText: Colors.green.shade800,
            duration: const Duration(seconds: 2),
          );
          
          // Small delay to show success message
          await Future.delayed(const Duration(milliseconds: 500));
          
          // Proceed to face verification
          currentStep.value = 1;
          pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        } else {
          // Handle API error response
          String errorMessage = 'Failed to submit personal information';
          if (responseData['message'] != null) {
            if (responseData['message'] is String) {
              errorMessage = responseData['message'];
            } else if (responseData['message']['error'] != null) {
              errorMessage = responseData['message']['error'][0] ?? errorMessage;
            }
          }
          
          Get.snackbar(
            'Error',
            errorMessage,
            backgroundColor: Colors.red.shade100,
            colorText: Colors.red.shade800,
          );
        }
      } else {
        // Handle HTTP error
        String errorMessage = 'Failed to submit personal information';
        try {
          final errorData = jsonDecode(response.body);
          if (errorData['message'] != null) {
            if (errorData['message'] is String) {
              errorMessage = errorData['message'];
            } else if (errorData['message']['error'] != null) {
              errorMessage = errorData['message']['error'][0] ?? errorMessage;
            }
          }
        } catch (e) {
          print('Error parsing error response: $e');
        }
        
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade800,
        );
      }
    } catch (e) {
      print('Error submitting KYC: $e');
      Get.snackbar(
        'Error',
        'Network error. Please check your connection and try again.',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade800,
      );
    } finally {
      controller.isUpdateLoading.value = false;
    }
  }
  
  Future<void> _selectDateOfBirth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 6570)), // 18 years ago
      firstDate: DateTime(1900),
      lastDate: DateTime.now().subtract(const Duration(days: 6570)), // Must be at least 18
      helpText: 'Select Date of Birth',
    );
    
    if (picked != null) {
      dateOfBirthController.text = '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    }
  }

  // void _submitIDAndProceed() async {
  //   if (controller.idNumberController.text.isEmpty ||
  //       controller.selectedIDType.value.isEmpty) {
  //     Get.snackbar('Error', 'Please complete all required fields');
  //     return;
  //   }

  //   // Call the existing KYC submit process
  //   await controller.kycSubmitProcess().then((_) {
  //     // If successful, move to liveness detection
  //     currentStep.value = 2;
  //     pageController.nextPage(
  //       duration: const Duration(milliseconds: 300),
  //       curve: Curves.easeInOut,
  //     );
  //   }).catchError((error) {
  //     Get.snackbar('Error', 'Failed to submit ID details. Please try again.');
  //   });
  // }

  Future<void> _startLivenessDetection() async {
    try {
      await flutterTts.speak(
          "Starting face verification. Please follow the instructions carefully.");
      // await Future.delayed(const Duration(seconds: 3));

      await flutterTts.speak(
          "You will be asked to perform different gestures. Please follow each instruction.");
      // await Future.delayed(const Duration(seconds: 3));
      // Step 1: Get available cameras
      final List<CameraDescription> cameras = await availableCameras();

      if (cameras.isEmpty) {
        Get.snackbar('Error', 'Camera not available on this device');
        return;
      }

      // Step 2: Define challenge actions for liveness detection
      List<Moment> challengeActions = [
        Moment.smile, // Ask user to smile
        Moment.eyeblink, // Ask user to blink
        Moment.leftPose, // Turn head left
        Moment.rightPose, // Turn head right
      ];

      // Step 3: Start liveness detection
      final XFile? result = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FlutterLivenessDetection(
            moments: challengeActions,
          ),
        ),
      );

      // Step 4: Handle the result
      if (result != null) {
        // Verification passed, submit the face photo

        await _submitFacePhoto(result.path);
      } else {
        Get.snackbar('Error', 'Face verification was cancelled or failed');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to start face verification: $e');
    }
  }

  Future<void> _submitFacePhoto(String facePath) async {
    try {
      // Show loading
      Get.dialog(
        const Center(child: CustomLoadingAPI()),
        barrierDismissible: false,
      );

      // Step 1: Get countries list
      await _getCountriesList();
      
      if (countries.isEmpty) {
        Get.back();
        Get.snackbar('Error', 'Failed to load countries data');
        return;
      }
      
      // Step 2: Start KYC session
      await _startKycSession(facePath);
      
    } catch (e) {
      Get.back(); // Hide loading
      Get.snackbar('Error', 'Failed to submit face photo: $e');
    }
  }
  
  Future<void> _getCountriesList() async {
    try {
      print('=== CALLING COUNTRIES ENDPOINT ===');
      print('URL: ${ApiEndpoint.baseUrl}/user/kyc/countries');
      print('Token: ${LocalStorages.getToken()}');
      
      final response = await http.get(
        Uri.parse('${ApiEndpoint.baseUrl}/user/kyc/countries'),
        headers: {
          'Authorization': 'Bearer ${LocalStorages.getToken()}',
          'Content-Type': 'application/json',
        },
      );
      
      print('Countries Response Status: ${response.statusCode}');
      print('Countries Response Body: ${response.body}');
      
      if (response.statusCode == 200) {
        final List<dynamic> countriesData = jsonDecode(response.body);
        countries = countriesData.cast<Map<String, dynamic>>();
        
        print('Countries loaded: ${countries.length}');
        if (countries.isNotEmpty) {
          selectedCountryIso3 = countries.first['iso3'] ?? '';
          print('Selected country ISO3: $selectedCountryIso3');
        }
      } else {
        throw Exception('Failed to load countries: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in _getCountriesList: $e');
      throw Exception('Error fetching countries: $e');
    }
  }
  
  Future<void> _startKycSession(String facePath) async {
    try {
      print('=== CALLING KYC START ENDPOINT ===');
      print('URL: ${ApiEndpoint.baseUrl}/user/kyc/start');
      print('Date of Birth: ${dateOfBirthController.text}');
      print('Country ISO3: $selectedCountryIso3');
      print('Face Path: $facePath');
      print('Token: ${LocalStorages.getToken()}');
      
      var request = http.MultipartRequest(
        'POST', 
        Uri.parse('${ApiEndpoint.baseUrl}/user/kyc/start')
      );
      
      // Add authorization header
      request.headers['Authorization'] = 'Bearer ${LocalStorages.getToken()}';
      
      // Add form fields
      request.fields['date_of_birth'] = dateOfBirthController.text;
      request.fields['country_iso'] = selectedCountryIso3;
      
      print('Request fields: ${request.fields}');
      
      // Add the portrait image
      request.files.add(
        await http.MultipartFile.fromPath('portrait_image', facePath),
      );
      
      print('Request files: ${request.files.map((f) => f.field).toList()}');
      
      // Send the request
      var response = await request.send();
      var responseBody = await response.stream.bytesToString();
      
      print('KYC Start Response Status: ${response.statusCode}');
      print('KYC Start Response Body: $responseBody');
      
      // Hide loading
      Get.back();
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(responseBody);
        final String verificationUrl = responseData['url'] ?? '';
        
        print('Verification URL: $verificationUrl');
        
        if (verificationUrl.isNotEmpty) {
          // Open the verification URL using flutter_custom_tabs
          await _openVerificationUrl(verificationUrl);
        } else {
          Get.snackbar('Error', 'Verification URL not found');
        }
      } else {
        Map<String, dynamic> errorResponse = jsonDecode(responseBody);
        print('Error response: $errorResponse');
        
        // Extract the error message from the API response
        String errorMessage = 'KYC session failed to start';
        if (errorResponse.containsKey('error')) {
          errorMessage = errorResponse['error'];
        } else if (errorResponse.containsKey('message')) {
          errorMessage = errorResponse['message'];
        }
        
        Get.snackbar('KYC Error', errorMessage);
      }
    } catch (e) {
      print('Error in _startKycSession: $e');
      Get.back(); // Hide loading
      Get.snackbar('Error', 'Failed to start KYC session: $e');
    }
  }
  
  Future<void> _openVerificationUrl(String url) async {
    try {
      await launchUrl(
        Uri.parse(url),
        customTabsOptions: CustomTabsOptions(
          colorSchemes: CustomTabsColorSchemes.defaults(
            // lightParams: CustomTabsColorSchemeParams(
            //   toolbarColor: CustomColor.primaryLightColor,
            // ),
          ),
          urlBarHidingEnabled: true,
          showTitle: true,
          closeButton: CustomTabsCloseButton(
            icon: CustomTabsCloseButtonIcons.back,
          ),
        ),
        safariVCOptions: SafariViewControllerOptions(
          preferredBarTintColor: CustomColor.primaryLightColor,
          preferredControlTintColor: Colors.white,
          barCollapsingEnabled: true,
          dismissButtonStyle: SafariViewControllerDismissButtonStyle.close,
        ),
      );
      
      // Show success message after opening the URL
      await flutterTts.speak("Please complete the verification process in the opened browser.");
      
      // Show completion dialog
      _showVerificationDialog();
      
    } catch (e) {
      Get.snackbar('Error', 'Failed to open verification URL: $e');
    }
  }
  
  void _showVerificationDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.open_in_browser,
                size: 60,
                color: Colors.blue.shade600,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Verification Process Started',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Text(
              'Please complete the verification process in the opened browser. Once completed, you will be able to access all app features.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.offAllNamed(Routes.bottomNavBarScreen),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Continue to App'),
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  void _showSuccessDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_outline,
                size: 60,
                color: Colors.green.shade600,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'KYC Verification Complete!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Text(
              'Your identity has been successfully verified. You can now access all features of the app.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.offAllNamed(Routes.bottomNavBarScreen),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Continue to App'),
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  Widget _KYCTypeSheet(BuildContext context) {
    return Material(
        child: Padding(
      padding: EdgeInsets.only(
        left: Dimensions.marginSizeHorizontal,
        right: Dimensions.marginSizeVertical,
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
                  borderRadius: BorderRadius.circular(
                    Dimensions.radius,
                  ),
                  color: Colors.grey.shade400,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Kindly select the type of KYC verification you would like to do below.\n\n'
              'Manual KYC requires that you enter your details, ID information and complete face verification to perform transactions on the app.',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: CustomColor.whiteColor,
                    backgroundColor: CustomColor.primaryLightColor,
                  ),
                  child: const Text("Start KYC Process"),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ]),
    ));
  }
}

// class IDCardOverlayPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.black.withOpacity(0.5)
//       ..style = PaintingStyle.fill;

//     final strokePaint = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2;

//     final cornerPaint = Paint()
//       ..color = Colors.green
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 4;

//     // Calculate ID card dimensions (credit card ratio 85.60 × 53.98 mm)
//     const cardRatio = 85.60 / 53.98;
//     final cardWidth = size.width * 0.8;
//     final cardHeight = cardWidth / cardRatio;

//     final left = (size.width - cardWidth) / 2;
//     final top = (size.height - cardHeight) / 2;
//     final right = left + cardWidth;
//     final bottom = top + cardHeight;

//     // Draw overlay background
//     final overlayPath = Path()
//       ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
//       ..addRRect(RRect.fromRectAndRadius(
//         Rect.fromLTRB(left, top, right, bottom),
//         const Radius.circular(8),
//       ))
//       ..fillType = PathFillType.evenOdd;

//     canvas.drawPath(overlayPath, paint);

//     // Draw card outline
//     final cardRect = RRect.fromRectAndRadius(
//       Rect.fromLTRB(left, top, right, bottom),
//       const Radius.circular(8),
//     );
//     canvas.drawRRect(cardRect, strokePaint);

//     // Draw corner indicators
//     const cornerLength = 20.0;

//     // Top-left corner
//     canvas.drawLine(
//       Offset(left, top + cornerLength),
//       Offset(left, top),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(left, top),
//       Offset(left + cornerLength, top),
//       cornerPaint,
//     );

//     // Top-right corner
//     canvas.drawLine(
//       Offset(right - cornerLength, top),
//       Offset(right, top),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(right, top),
//       Offset(right, top + cornerLength),
//       cornerPaint,
//     );

//     // Bottom-left corner
//     canvas.drawLine(
//       Offset(left, bottom - cornerLength),
//       Offset(left, bottom),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(left, bottom),
//       Offset(left + cornerLength, bottom),
//       cornerPaint,
//     );

//     // Bottom-right corner
//     canvas.drawLine(
//       Offset(right - cornerLength, bottom),
//       Offset(right, bottom),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(right, bottom),
//       Offset(right, bottom - cornerLength),
//       cornerPaint,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
