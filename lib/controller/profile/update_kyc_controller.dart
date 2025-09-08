// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_liveness_detection/flutter_liveness_detection.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:qrpay/routes/routes.dart';

// import '../../backend/model/common/common_success_model.dart';
// import '../../backend/model/update_kyc/update_kyc_model.dart';
// import '../../backend/services/api_services.dart';
// import '../../language/english.dart';
// import '../../model/id_type_model.dart';
// import '../../utils/custom_color.dart';
// import '../../utils/dimensions.dart';
// import '../../utils/size.dart';
// import '../../widgets/inputs/primary_input_filed.dart';
// import '../../widgets/payment_link/custom_drop_down.dart';

// enum LivenessStatus { initial, inProgress, completed, failed }

// class UpdateKycController extends GetxController {
//   List<TextEditingController> inputFieldControllers = [];
//   final idNumberController = TextEditingController();
//   List<String> listImagePath = [];
//   List<String> listFieldName = [];
//   String translatedFieldName = '';

//   RxList inputFields = [].obs;
//   RxList inputFileFields = [].obs;
//   RxBool hasFile = false.obs;

//   final selectedIDType = "".obs;
//   List<IdTypeModel> idTypeList = [];

//   // New properties for multi-step process
//   final currentStep = 0.obs;
//   final livenessStatus = LivenessStatus.initial.obs;
//   final ImagePicker _picker = ImagePicker();
//   FlutterTts? flutterTts;

//   @override
//   void onInit() {
//     getBasicData();
//     initializeTTS();
//     super.onInit();
//   }

//   @override
//   void onClose() {
//     flutterTts?.stop();
//     super.onClose();
//   }

//   final _isLoading = false.obs;
//   bool get isLoading => _isLoading.value;

//   final _isUpdateLoading = false.obs;
//   bool get isUpdateLoading => _isUpdateLoading.value;

//   late UpdateKycModel _kycModelData;
//   UpdateKycModel get kycModelData => _kycModelData;

//   late CommonSuccessModel _kycUpdateModel;
//   CommonSuccessModel get kycUpdateModel => _kycUpdateModel;

//   void initializeSteps() {
//     currentStep.value = 0;
//     livenessStatus.value = LivenessStatus.initial;
//   }

//   void nextStep() {
//     if (currentStep.value < 2) {
//       currentStep.value++;
//     }
//   }

//   void previousStep() {
//     if (currentStep.value > 0) {
//       currentStep.value--;
//     }
//   }

//   Future<void> initializeTTS() async {
//     flutterTts = FlutterTts();
//     await flutterTts?.setLanguage('en-US');
//     await flutterTts?.setSpeechRate(0.5);
//     await flutterTts?.setVolume(1.0);
//   }

//   Future<void> speakInstruction(String instruction) async {
//     await flutterTts?.speak(instruction);
//   }

//   Future<UpdateKycModel> getBasicData() async {
//     inputFields.clear();
//     inputFieldControllers.clear();
//     _isLoading.value = true;
//     update();

//     try {
//       await ApiServices.getUserKYCInfo().then((value) {
//         _kycModelData = value!;
//         final data = _kycModelData.data.userKyc;

//         for (int item = 0; item < data.length; item++) {
//           var textEditingController = TextEditingController();
//           inputFieldControllers.add(textEditingController);

//           // Only add non-file fields to step 1
//           if (data[item].type.contains('text') ||
//               data[item].type.contains('textarea')) {
//             inputFields.add(
//               Column(
//                 children: [
//                   verticalSpace(Dimensions.heightSize),
//                   PrimaryInputWidget(
//                     paddings: EdgeInsets.only(
//                       left: Dimensions.widthSize,
//                       right: Dimensions.widthSize,
//                       bottom: Dimensions.heightSize,
//                     ),
//                     controller: inputFieldControllers[item],
//                     hint: data[item].label,
//                     isValidator: data[item].required,
//                     label: data[item].label,
//                   ),
//                 ],
//               ),
//             );
//           }
//           // Handle select fields for step 1
//           else if (data[item].type.contains('select') &&
//               !data[item].name.contains('id')) {
//             RxString selectedValue = "".obs;
//             List<IdTypeModel> optionsList = [];

//             for (var element in data[item].validation.options) {
//               optionsList.add(IdTypeModel(element, element));
//             }

//             if (optionsList.isNotEmpty) {
//               selectedValue.value = optionsList.first.title;
//               inputFieldControllers[item].text = selectedValue.value;
//             }

//             inputFields.add(
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Obx(() => CustomDropDown<IdTypeModel>(
//                       items: optionsList,
//                       title: data[item].label,
//                       hint: selectedValue.value.isEmpty
//                           ? Strings.selectType
//                           : selectedValue.value,
//                       onChanged: (value) {
//                         selectedValue.value = value!.title;
//                         inputFieldControllers[item].text = value.title;
//                       },
//                       padding: EdgeInsets.symmetric(
//                         horizontal: Dimensions.paddingHorizontalSize * 0.25,
//                       ),
//                       titleTextColor:
//                           CustomColor.primaryLightTextColor.withOpacity(.2),
//                       borderEnable: true,
//                       dropDownFieldColor: Colors.transparent,
//                       dropDownIconColor:
//                           CustomColor.primaryLightTextColor.withOpacity(.2))),
//                   verticalSpace(Dimensions.marginBetweenInputBox * .8),
//                 ],
//               ),
//             );
//           }
//         }

//         _isLoading.value = false;
//         update();
//       });
//     } catch (onError) {
//       log.e(onError);
//       _isLoading.value = false;
//       update();
//     }

//     return _kycModelData;
//   }

//   // Submit ID details (Step 2)
//   Future<bool> submitIDDetails() async {
//     _isUpdateLoading.value = true;
//     update();

//     try {
//       Map<String, String> inputBody = {
//         "identityType": selectedIDType.value,
//         "idNumber": idNumberController.text
//       };

//       // Add other input fields from step 1
//       final data = kycModelData.data.userKyc;
//       for (int i = 0; i < data.length; i += 1) {
//         if (data[i].type != 'file' && !data[i].name.contains('id')) {
//           inputBody[data[i].name] = inputFieldControllers[i].text;
//         }
//       }

//       await ApiServices.updateKYCApi(
//         body: inputBody,
//         fieldList: ['id_front', 'id_back'],
//         pathList: [
//           getImagePath('id_front') ?? '',
//           getImagePath('id_back') ?? ''
//         ],
//       ).then((value) {
//         _kycUpdateModel = value!;
//         _isUpdateLoading.value = false;
//         update();
//       });

//       return true;
//     } catch (onError) {
//       log.e(onError);
//       _isUpdateLoading.value = false;
//       update();
//       Get.snackbar('Error', 'Failed to submit ID details. Please try again.');
//       return false;
//     }
//   }

//   // Image capture methods
//   Future<void> captureIDFromCamera(String fieldName) async {
//     Get.back(); // Close bottom sheet

//     try {
//       final XFile? photo = await _picker.pickImage(
//         source: ImageSource.camera,
//         maxHeight: 1080,
//         maxWidth: 1920,
//         imageQuality: 85,
//       );

//       if (photo != null) {
//         // Validate if it's an ID document
//         bool isValidID = await _validateIDDocument(photo.path);
//         if (isValidID) {
//           updateImageData(fieldName, photo.path);
//           Get.snackbar('Success', 'ID photo captured successfully');
//         } else {
//           Get.snackbar(
//               'Error', 'Please capture a clear image of your ID document');
//         }
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to capture image');
//     }
//   }

//   Future<void> selectIDFromGallery(String fieldName) async {
//     Get.back(); // Close bottom sheet

//     try {
//       final XFile? photo = await _picker.pickImage(
//         source: ImageSource.gallery,
//         maxHeight: 1080,
//         maxWidth: 1920,
//         imageQuality: 85,
//       );

//       if (photo != null) {
//         // Validate if it's an ID document
//         bool isValidID = await _validateIDDocument(photo.path);
//         if (isValidID) {
//           updateImageData(fieldName, photo.path);
//           Get.snackbar('Success', 'ID photo selected successfully');
//         } else {
//           Get.snackbar(
//               'Error', 'Please select a clear image of your ID document');
//         }
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to select image');
//     }
//   }

//   Future<bool> _validateIDDocument(String imagePath) async {
//     // Add your ID validation logic here
//     // You can use ML Kit or other image processing libraries
//     // For now, just check if file exists and has reasonable size

//     try {
//       File imageFile = File(imagePath);
//       if (await imageFile.exists()) {
//         int fileSize = await imageFile.length();
//         // Check if file size is reasonable (not too small, not too large)
//         return fileSize > 50000 && fileSize < 10000000; // 50KB to 10MB
//       }
//       return false;
//     } catch (e) {
//       return false;
//     }
//   }

//   // Liveness detection methods
//   void startLivenessDetection() {
//     livenessStatus.value = LivenessStatus.inProgress;
//     speakInstruction(
//         "Please look directly at the camera and follow the instructions");
//   }

//   void handleLivenessResult(Map<String, dynamic> result) async {
//     try {
//       if (result.containsKey('faceImage')) {
//         String? faceImagePath = result['faceImage'];
//         if (faceImagePath != null) {
//           bool success = await _submitLivenessImage(faceImagePath);
//           if (success) {
//             livenessStatus.value = LivenessStatus.completed;
//             await speakInstruction(
//                 "Verification completed successfully. Your KYC has been updated.");
//           } else {
//             livenessStatus.value = LivenessStatus.failed;
//             await speakInstruction("Verification failed. Please try again.");
//           }
//         }
//       }
//     } catch (e) {
//       handleLivenessError(e.toString());
//     }
//   }

//   void handleLivenessError(String error) async {
//     livenessStatus.value = LivenessStatus.failed;
//     await speakInstruction("Verification failed. Please try again.");
//     Get.snackbar('Error', 'Face verification failed: $error');
//   }

//   void resetLivenessStatus() {
//     livenessStatus.value = LivenessStatus.initial;
//   }

//   Future<bool> _submitLivenessImage(String faceImagePath) async {
//     try {
//       _isUpdateLoading.value = true;
//       update();

//       Map<String, String> body = {};
//       List<String> fieldList = ['face_photo'];
//       List<String> pathList = [faceImagePath];

//       await ApiServices.submitPassiveLiveness(
//         body: body,
//         fieldList: fieldList,
//         pathList: pathList,
//       ).then((value) {
//         _isUpdateLoading.value = false;
//         update();
//       });

//       return true;
//     } catch (e) {
//       log.e(e);
//       _isUpdateLoading.value = false;
//       update();
//       return false;
//     }
//   }

//   void updateImageData(String fieldName, String imagePath) {
//     if (listFieldName.contains(fieldName)) {
//       int itemIndex = listFieldName.indexOf(fieldName);
//       listImagePath[itemIndex] = imagePath;
//     } else {
//       listFieldName.add(fieldName);
//       listImagePath.add(imagePath);
//     }
//     update();
//   }

//   String? getImagePath(String fieldName) {
//     if (listFieldName.contains(fieldName)) {
//       int itemIndex = listFieldName.indexOf(fieldName);
//       return listImagePath[itemIndex];
//     }
//     return null;
//   }

//   void gotoNavigation(BuildContext context) {
//     Get.offAllNamed(Routes.bottomNavBarScreen);
//   }

//   // Complete KYC process - called after successful liveness detection
//   Future<CommonSuccessModel> completeKycProcess() async {
//     _isUpdateLoading.value = true;
//     update();

//     try {
//       Map<String, String> inputBody = {
//         "identityType": selectedIDType.value,
//         "idNumber": idNumberController.text,
//         "status": "completed"
//       };

//       final data = kycModelData.data.userKyc;
//       for (int i = 0; i < data.length; i += 1) {
//         if (data[i].type != 'file') {
//           inputBody[data[i].name] = inputFieldControllers[i].text;
//         }
//       }

//       await ApiServices.completeKYCVerification(
//         body: inputBody,
//         fieldList: listFieldName,
//         pathList: listImagePath,
//       ).then((value) {
//         _kycUpdateModel = value!;
//         update();
//       });

//       _isUpdateLoading.value = false;
//       update();
//       return _kycUpdateModel;
//     } catch (onError) {
//       log.e(onError);
//       _isUpdateLoading.value = false;
//       update();
//       rethrow;
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/routes/routes.dart';

import '../../backend/model/common/common_success_model.dart';
import '../../backend/model/update_kyc/update_kyc_model.dart';
import '../../backend/services/api_services.dart';
import '../../language/english.dart';
import '../../model/id_type_model.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../utils/size.dart';
import '../../widgets/inputs/primary_input_filed.dart';
import '../../widgets/others/update_kyc_widget/update_kyc_widget.dart';
import '../../widgets/payment_link/custom_drop_down.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class UpdateKycController extends GetxController {
  List<TextEditingController> inputFieldControllers = [];
  final idNumberController = TextEditingController();
  List<String> listImagePath = [];
  List<String> listFieldName = [];
  String translatedFieldName = '';

  RxList inputFields = [].obs;
  RxList inputFileFields = [].obs;
  RxBool hasFile = false.obs;

  final selectedIDType = "".obs;
  List<IdTypeModel> idTypeList = [];

  @override
  void onInit() {
    getBasicData();
    super.onInit();
  }

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late UpdateKycModel _kycModelData;

  UpdateKycModel get kycModelData => _kycModelData;

  Future<UpdateKycModel> getBasicData() async {
    inputFields.clear();
    inputFieldControllers.clear();
    _isLoading.value = true;
    update();

    // calling  from api service
    await ApiServices.getUserKYCInfo().then((value) {
      _kycModelData = value!;

      final data = _kycModelData.data.userKyc;

      for (int item = 0; item < data.length; item++) {
        // make the dynamic controller
        var textEditingController = TextEditingController();
        inputFieldControllers.add(textEditingController);

        // make dynamic input widget
        if (data[item].type.contains('file')) {
          hasFile.value = true;
          inputFileFields.add(
            Column(
              crossAxisAlignment: crossStart,
              children: [
                TitleHeading4Widget(
                  text: data[item].label,
                  textAlign: TextAlign.left,
                  color: CustomColor.primaryLightTextColor,
                  fontSize: Dimensions.headingTextSize3,
                  fontWeight: FontWeight.w600,
                ),
                verticalSpace(Dimensions.heightSize),
                UpdateKycImageWidget(
                  labelName: data[item].label,
                  fieldName: data[item].name,
                ),
              ],
            ),
          );
        } else if (data[item].type.contains('text') ||
            data[item].type.contains('textarea')) {
          inputFields.add(
            Column(
              children: [
                verticalSpace(Dimensions.heightSize),
                PrimaryInputWidget(
                  paddings: EdgeInsets.only(
                    left: Dimensions.widthSize,
                    right: Dimensions.widthSize,
                    // top: Dimensions.heightSize,
                    bottom: Dimensions.heightSize,
                  ),
                  controller: inputFieldControllers[item],
                  hint: data[item].label,
                  isValidator: data[item].required,
                  label: data[item].label,
                ),
              ],
            ),
          );
        }
        // final selectedIDType = "".obs;
        // List<IdTypeModel> idTypeList = [];
        else if (data[item].type.contains('select')) {
          hasFile.value = true;
          selectedIDType.value = data[item].validation.options.first.toString();
          inputFieldControllers[item].text = selectedIDType.value;
          for (var element in data[item].validation.options) {
            idTypeList.add(IdTypeModel(element, element));
          }
          inputFields.add(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => CustomDropDown<IdTypeModel>(
                    items: idTypeList,
                    title: data[item].label,
                    hint: selectedIDType.value.isEmpty
                        ? Strings.selectType
                        : selectedIDType.value,
                    onChanged: (value) {
                      selectedIDType.value = value!.title;
                    },
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingHorizontalSize * 0.25,
                    ),
                    titleTextColor:
                        CustomColor.primaryLightTextColor.withOpacity(.2),
                    borderEnable: true,
                    dropDownFieldColor: Colors.transparent,
                    dropDownIconColor:
                        CustomColor.primaryLightTextColor.withOpacity(.2))),
                verticalSpace(Dimensions.marginBetweenInputBox * .8),
              ],
            ),
          );
        }
      }

      _isLoading.value = false;
      update();
    }).catchError(
      (onError) {
        log.e(onError);
      },
    );
    update();
    return _kycModelData;
  }

  final _isUpdateLoading = false.obs;
  RxBool get isUpdateLoading => _isUpdateLoading;
  bool get isUpdateLoadingValue => _isUpdateLoading.value;

  late CommonSuccessModel _kycUpdateModel;

  CommonSuccessModel get kycUpdateModel => _kycUpdateModel;

  // Profile update process with image
  Future<CommonSuccessModel> kycSubmitProcess() async {
    _isUpdateLoading.value = true;
    update();

    Map<String, String> inputBody = {
      "identityType": selectedIDType.value,
      "idNumber": idNumberController.text
    };
    final data = kycModelData.data.userKyc;

    for (int i = 0; i < data.length; i += 1) {
      if (data[i].type != 'file') {
        inputBody[data[i].name] = inputFieldControllers[i].text;
      }
    }

    await ApiServices.updateKYCApi(
            body: inputBody, fieldList: listFieldName, pathList: listImagePath)
        .then((value) {
      _kycUpdateModel = value!;
      Get.offAllNamed(Routes.bottomNavBarScreen);
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isUpdateLoading.value = false;
    update();
    return _kycUpdateModel;
  }

  void gotoNavigation(BuildContext context) {
    Get.offAllNamed(Routes.bottomNavBarScreen);
  }

  updateImageData(String fieldName, String imagePath) {
    if (listFieldName.contains(fieldName)) {
      int itemIndex = listFieldName.indexOf(fieldName);
      listImagePath[itemIndex] = imagePath;
    } else {
      listFieldName.add(fieldName);
      listImagePath.add(imagePath);
    }
    update();
  }

  String? getImagePath(String fieldName) {
    if (listFieldName.contains(fieldName)) {
      int itemIndex = listFieldName.indexOf(fieldName);
      return listImagePath[itemIndex];
    }
    return null;
  }
}