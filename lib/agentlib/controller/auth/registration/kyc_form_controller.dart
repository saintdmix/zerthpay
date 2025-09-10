// import 'dart:async';

// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:qrpay/agentlib/controller/auth/registration/registration_controller.dart';

// import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
// import 'package:qrpay/agentlib/backend/model/auth/registation/basic_data_model.dart';
// import 'package:qrpay/agentlib/backend/model/auth/registation/registration_with_kyc_model.dart';
// import 'package:qrpay/agentlib/backend/services/api_services.dart';
// import 'package:qrpay/agentlib/backend/utils/logger.dart';
// import 'package:qrpay/agentlib/routes/routes.dart';
// import 'package:qrpay/agentlib/utils/custom_color.dart';
// import 'package:qrpay/agentlib/utils/dimensions.dart';
// import 'package:qrpay/agentlib/utils/size.dart';
// import 'package:qrpay/agentlib/widgets/inputs/primary_input_filed.dart';
// import 'package:qrpay/agentlib/widgets/others/update_kyc_widget/kyc_image_widget.dart';
// import 'package:qrpay/agentlib/widgets/text_labels/title_heading4_widget.dart';

// final log = logger(BasicDataController);

// class BasicDataController extends GetxController {
//   // kyc from field
//   final firstNameController = TextEditingController();
//   final lastNameController = TextEditingController();
//   final emailController = TextEditingController();
//   final phoneNumberController = TextEditingController();
//   final countryCodeController = TextEditingController();
//   final countryController = TextEditingController();
//   final storeNameController = TextEditingController();
//   final cityController = TextEditingController();
//   final zipCodeController = TextEditingController();
//   final frontPartController = TextEditingController();
//   final backPartController = TextEditingController();
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();

//   @override
//   void dispose() {
//     firstNameController.dispose();
//     lastNameController.dispose();
//     emailController.dispose();
//     phoneNumberController.dispose();
//     countryCodeController.dispose();
//     cityController.dispose();
//     zipCodeController.dispose();
//     frontPartController.dispose();
//     backPartController.dispose();
//     passwordController.dispose();
//     confirmPasswordController.dispose();
//     inputFieldControllers.clear();
//     super.dispose();
//   }

//   // import controller
//   final controller = Get.put(RegistrationController());

//   // value
//   RxString countryCode = LocalStorage.getCountryCode()!.obs;
//   RxString countryName = "".obs;
//   RxBool termsAndCondition = false.obs;

//   List<TextEditingController> inputFieldControllers = [];
//   List<String> listImagePath = [];
//   List<String> listFieldName = [];
//   String translatedFieldName = '';

//   RxList inputFileFields = [].obs;
//   RxList inputFields = [].obs;
//   RxBool hasFile = false.obs;

//   @override
//   void onInit() {
//     countryCodeController.text = LocalStorage.getCountry()!;
//     countryController.text = LocalStorage.getCountry()!;
//     getBasicData();
//     super.onInit();
//   }

//   final _isLoading = false.obs;

//   bool get isLoading => _isLoading.value;

//   late BasicDataModel _basicDataModel;

//   BasicDataModel get basicDataModel => _basicDataModel;

//   Future<BasicDataModel> getBasicData() async {
//     inputFields.clear();
//     inputFieldControllers.clear();
//     _isLoading.value = true;
//     update();

//     await ApiServices.basicData().then((value) {
//       _basicDataModel = value!;
//       final data = _basicDataModel.data.registerKycFields.fields;
//       LocalStorage.saveEmailVerification(
//           isEmailVerification: _basicDataModel.data.emailVerification);
//       LocalStorage.saveKycVerification(
//           isKycVerification: _basicDataModel.data.kycVerification);

//       LocalStorage.saveCountryCode(
//           countryCodeValue:
//               _basicDataModel.data.countries.first.mobileCode.toString());
//       LocalStorage.saveCountry(
//           countryValue: _basicDataModel.data.countries.first.name.toString());
//       countryController.text =
//           _basicDataModel.data.countries.first.name.toString();

//       if (LocalStorage.isKycVerification()) {
//         for (int item = 0; item < data.length; item++) {
//           // make the dynamic controller
//           var textEditingController = TextEditingController();
//           inputFieldControllers.add(textEditingController);

//           // make dynamic input widget
//           if (data[item].type.contains('file')) {
//             hasFile.value = true;
//             inputFileFields.add(
//               Column(
//                 crossAxisAlignment: crossStart,
//                 children: [
//                   TitleHeading4Widget(
//                     text: data[item].label,
//                     textAlign: TextAlign.left,
//                     color: CustomColor.primaryLightTextColor,
//                     fontSize: Dimensions.headingTextSize3,
//                     fontWeight: FontWeight.w600,
//                   ),
//                   verticalSpace(Dimensions.heightSize),
//                   KycImageWidget(
//                     labelName: data[item].label,
//                     fieldName: data[item].name,
//                   ),
//                 ],
//               ),
//             );
//           } else if (data[item].type.contains('text') ||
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
//         }
//       }

//       _isLoading.value = false;
//       update();
//     }).catchError(
//       (onError) {
//         log.e(onError);
//       },
//     );
//     update();
//     return _basicDataModel;
//   }

//   //

//   late RegistrationWithKycModel _registrationModel;

//   RegistrationWithKycModel get registrationModel => _registrationModel;

//   Future<RegistrationWithKycModel> registrationProcess() async {
//     _isLoading.value = true;
//     String isAgree = '';
//     if (termsAndCondition.value) {
//       isAgree = '1';
//     } else {
//       isAgree = '';
//     }
//     Map<String, String> inputBody = {
//       'firstname': firstNameController.text,
//       'lastname': lastNameController.text,
//       'email': controller.emailController.text,
//       'phone_code': countryCode.value,
//       'phone': phoneNumberController.text,
//       'country': countryController.text,
//       'store_name': storeNameController.text,
//       'city': cityController.text,
//       'zip_code': zipCodeController.text,
//       'password': passwordController.text,
//       'password_confirmation': confirmPasswordController.text,
//       'agree': isAgree.toString(),
//     };
//     final data = _basicDataModel.data.registerKycFields.fields;

//     for (int i = 0; i < data.length; i += 1) {
//       if (data[i].type != 'file') {
//         inputBody[data[i].name] = inputFieldControllers[i].text;
//       }
//     }

//     await ApiServices.registrationApi(
//             body: inputBody, fieldList: listFieldName, pathList: listImagePath)
//         .then((value) {
//       _registrationModel = value!;
//       _isLoading.value = false;
//       update();

//       _goToSavedUser(_registrationModel);
//     }).catchError((onError) {
//       log.e(onError);
//     });
//     _isLoading.value = false;
//     update();
//     return _registrationModel;
//   }

//   _goToSavedUser(RegistrationWithKycModel loginModel) {
//     LocalStorage.saveToken(token: loginModel.data.token.toString());
//     LocalStorage.isLoginSuccess(isLoggedIn: true);
//     LocalStorage.isLoggedIn();
//     update();
//     _goToDashboardScreen();
//   }

//   _goToDashboardScreen() {
//     Get.offAndToNamed(Routes.waitForApprovalScreen);
//   }

//   updateImageData(String fieldName, String imagePath) {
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
// }












































import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:qrpay/agentlib/controller/auth/registration/registration_controller.dart';

import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/agentlib/backend/model/auth/registation/basic_data_model.dart';
import 'package:qrpay/agentlib/backend/model/auth/registation/registration_with_kyc_model.dart';
import 'package:qrpay/agentlib/backend/services/api_services.dart';
import 'package:qrpay/agentlib/backend/utils/logger.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_input_filed.dart';
import 'package:qrpay/agentlib/widgets/others/update_kyc_widget/kyc_image_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/title_heading4_widget.dart';

final log = logger(BasicDataController);

class BasicDataController extends GetxController {
  // kyc from field
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final countryCodeController = TextEditingController();
  final countryController = TextEditingController();
  final storeNameController = TextEditingController();
  final cityController = TextEditingController();
  final zipCodeController = TextEditingController();
  final frontPartController = TextEditingController();
  final backPartController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // FCM related variables
  String? fcmToken;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    countryCodeController.dispose();
    cityController.dispose();
    zipCodeController.dispose();
    frontPartController.dispose();
    backPartController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    inputFieldControllers.clear();
    super.dispose();
  }

  // import controller
  final controller = Get.put(RegistrationController());

  // value
  RxString countryCode = LocalStorage.getCountryCode()!.obs;
  RxString countryName = "".obs;
  RxBool termsAndCondition = false.obs;

  List<TextEditingController> inputFieldControllers = [];
  List<String> listImagePath = [];
  List<String> listFieldName = [];
  String translatedFieldName = '';

  RxList inputFileFields = [].obs;
  RxList inputFields = [].obs;
  RxBool hasFile = false.obs;

  @override
  void onInit() {
    countryCodeController.text = LocalStorage.getCountry()!;
    countryController.text = LocalStorage.getCountry()!;
    getBasicData();
    _initializeFCM();
    super.onInit();
  }

  // Initialize FCM and get token
  Future<void> _initializeFCM() async {
    try {
      // Request permission for notifications
      NotificationSettings settings =
          await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        // Get FCM token
        fcmToken = await _firebaseMessaging.getToken();
        log.i('FCM Token: $fcmToken');

        // Listen for token refresh
        _firebaseMessaging.onTokenRefresh.listen((newToken) {
          fcmToken = newToken;
          log.i('FCM Token refreshed: $newToken');
        });
      } else {
        log.w('FCM permission denied');
      }
    } catch (e) {
      log.e('Error initializing FCM: $e');
    }
  }

  // Get platform type
  String _getPlatformType() {
    if (kIsWeb) {
      return 'web';
    } else if (Platform.isAndroid) {
      return 'android';
    } else if (Platform.isIOS) {
      return 'ios';
    } else if (Platform.isWindows) {
      return 'windows';
    } else if (Platform.isMacOS) {
      return 'macos';
    } else if (Platform.isLinux) {
      return 'linux';
    } else {
      return 'unknown';
    }
  }

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late BasicDataModel _basicDataModel;

  BasicDataModel get basicDataModel => _basicDataModel;

  Future<BasicDataModel> getBasicData() async {
    inputFields.clear();
    inputFieldControllers.clear();
    _isLoading.value = true;
    update();

    await ApiServices.basicData().then((value) {
      _basicDataModel = value!;
      final data = _basicDataModel.data.registerKycFields.fields;
      LocalStorage.saveEmailVerification(
          isEmailVerification: _basicDataModel.data.emailVerification);
      LocalStorage.saveKycVerification(
          isKycVerification: _basicDataModel.data.kycVerification);

      LocalStorage.saveCountryCode(
          countryCodeValue:
              _basicDataModel.data.countries.first.mobileCode.toString());
      LocalStorage.saveCountry(
          countryValue: _basicDataModel.data.countries.first.name.toString());
      countryController.text =
          _basicDataModel.data.countries.first.name.toString();

      if (LocalStorage.isKycVerification()) {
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
                  KycImageWidget(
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
    return _basicDataModel;
  }

  //

  late RegistrationWithKycModel _registrationModel;

  RegistrationWithKycModel get registrationModel => _registrationModel;

  Future<RegistrationWithKycModel> registrationProcess() async {
    _isLoading.value = true;

    // Ensure FCM token is available, retry if needed
    if (fcmToken == null) {
      try {
        fcmToken = await _firebaseMessaging.getToken();
        log.i('FCM Token retrieved during registration: $fcmToken');
      } catch (e) {
        log.e('Failed to get FCM token during registration: $e');
      }
    }

    String isAgree = '';
    if (termsAndCondition.value) {
      isAgree = '1';
    } else {
      isAgree = '';
    }
    print("this is the fcm token being passsed  $fcmToken");

    print("this is the fcm platform type beinf gpassed ${_getPlatformType()}");
    Map<String, String> inputBody = {
      'firstname': firstNameController.text,
      'lastname': lastNameController.text,
      'email': controller.emailController.text,
      'phone_code': countryCode.value,
      'phone': phoneNumberController.text,
      'country': countryController.text,
      'store_name': storeNameController.text,
      'city': cityController.text,
      'zip_code': zipCodeController.text,
      'password': passwordController.text,
      'password_confirmation': confirmPasswordController.text,
      'agree': isAgree.toString(),
      // Add FCM token and platform type
      'fcm_token': fcmToken ?? '',
      'fcm_platform_type': _getPlatformType(),
    };

    final data = _basicDataModel.data.registerKycFields.fields;

    for (int i = 0; i < data.length; i += 1) {
      if (data[i].type != 'file') {
        inputBody[data[i].name] = inputFieldControllers[i].text;
      }
    }

    log.i(
        'Registration payload: FCM Token: ${inputBody['fcm_token']}, Platform: ${inputBody['fcm_platform_type']}');

    await ApiServices.registrationApi(
            body: inputBody, fieldList: listFieldName, pathList: listImagePath)
        .then((value) {
      _registrationModel = value!;
      _isLoading.value = false;
      update();

      _goToSavedUser(_registrationModel);
    }).catchError((onError) {
      log.e(onError);
    });
    _isLoading.value = false;
    update();
    return _registrationModel;
  }

  _goToSavedUser(RegistrationWithKycModel loginModel) {
    LocalStorage.saveToken(token: loginModel.data.token.toString());
    LocalStorage.isLoginSuccess(isLoggedIn: true);
    LocalStorage.isLoggedIn();
    update();
    _goToDashboardScreen();
  }

  _goToDashboardScreen() {
    Get.offAndToNamed(Routes.waitForApprovalScreen);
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

  // Method to manually refresh FCM token if needed
  Future<void> refreshFCMToken() async {
    try {
      fcmToken = await _firebaseMessaging.getToken();
      log.i('FCM Token manually refreshed: $fcmToken');
      update();
    } catch (e) {
      log.e('Error refreshing FCM token: $e');
    }
  }
}
