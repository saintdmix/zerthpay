import 'dart:io';
import 'package:flutter/foundation.dart';

import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:qrpay/backend/model/common/common_success_model.dart';
import 'package:qrpay/widgets/admob/interstitial_ad_widget.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/auth/login/login_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../routes/routes.dart';

class SignInController extends GetxController {
  final emailController = TextEditingController();
  final emailForgotController = TextEditingController();

  final passwordController = TextEditingController();
  // Add InterstitialAdWidget instance
  final _interstitialAd = InterstitialAdWidget();
  // FCM related variables
  String? fcmToken;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
    final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  Map<String, dynamic>? deviceInfo;
  Map<String, dynamic>? locationInfo;
  @override
  void onInit() {
    super.onInit();

    _initializeFCM();
    _initializeDeviceInfo();
    _initializeLocation();
    _interstitialAd.loadAd(); // Load the ad when the controller is initialized
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _interstitialAd.dispose();
    super.dispose();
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





  // Initialize device information
  Future<void> _initializeDeviceInfo() async {
    try {
      if (kIsWeb) {
        final webBrowserInfo = await _deviceInfoPlugin.webBrowserInfo;
        deviceInfo = {
          'os': '${webBrowserInfo.platform} ${webBrowserInfo.appVersion}',
          'browser': webBrowserInfo.browserName.name,
          'user_agent': webBrowserInfo.userAgent ?? 'Unknown',
        };
      } else if (Platform.isAndroid) {
        final androidInfo = await _deviceInfoPlugin.androidInfo;
        deviceInfo = {
          'os': 'Android ${androidInfo.version.release}',
          'browser': 'In-App Mobile',
          'user_agent': 'MyApp/1.2.3 (Android ${androidInfo.version.release}; ${androidInfo.model})',
        };
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfoPlugin.iosInfo;
        deviceInfo = {
          'os': 'iOS ${iosInfo.systemVersion}',
          'browser': 'In-App Mobile',
          'user_agent': 'MyApp/1.2.3 (iOS ${iosInfo.systemVersion}; ${iosInfo.model})',
        };
      } else if (Platform.isWindows) {
        final windowsInfo = await _deviceInfoPlugin.windowsInfo;
        deviceInfo = {
          'os': 'Windows ${windowsInfo.majorVersion}.${windowsInfo.minorVersion}',
          'browser': 'Desktop App',
          'user_agent': 'MyApp/1.2.3 (Windows ${windowsInfo.majorVersion}.${windowsInfo.minorVersion})',
        };
      } else if (Platform.isMacOS) {
        final macOsInfo = await _deviceInfoPlugin.macOsInfo;
        deviceInfo = {
          'os': 'macOS ${macOsInfo.osRelease}',
          'browser': 'Desktop App',
          'user_agent': 'MyApp/1.2.3 (macOS ${macOsInfo.osRelease}; ${macOsInfo.model})',
        };
      } else if (Platform.isLinux) {
        final linuxInfo = await _deviceInfoPlugin.linuxInfo;
        deviceInfo = {
          'os': 'Linux ${linuxInfo.version}',
          'browser': 'Desktop App',
          'user_agent': 'MyApp/1.2.3 (Linux ${linuxInfo.version})',
        };
      }

      log.i('Device Info initialized: $deviceInfo');
    } catch (e) {
      log.e('Error getting device info: $e');
      // Fallback device info
      deviceInfo = {
        'os': 'Unknown',
        'browser': 'Unknown',
        'user_agent': 'MyApp/1.2.3',
      };
    }
  }

  // Initialize location information
  Future<void> _initializeLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        log.w('Location services are disabled');
        _setDefaultLocation();
        return;
      }

      // Check location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          log.w('Location permissions are denied');
          _setDefaultLocation();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        log.w('Location permissions are permanently denied');
        _setDefaultLocation();
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      // Get address from coordinates
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          locationInfo = {
            'lat': position.latitude.toString(),
            'lon': position.longitude.toString(),
            'city': place.locality ?? 'Unknown',
            'country': place.country ?? 'Unknown',
            'timezone': await _getTimezone(position.latitude, position.longitude),
          };
        } else {
          locationInfo = {
            'lat': position.latitude.toString(),
            'lon': position.longitude.toString(),
            'city': 'Unknown',
            'country': 'Unknown',
            'timezone': 'Unknown',
          };
        }
      } catch (e) {
        log.e('Error getting address from coordinates: $e');
        locationInfo = {
          'lat': position.latitude.toString(),
          'lon': position.longitude.toString(),
          'city': 'Unknown',
          'country': 'Unknown',
          'timezone': 'Unknown',
        };
      }

      log.i('Location Info initialized: $locationInfo');
    } catch (e) {
      log.e('Error getting location: $e');
      _setDefaultLocation();
    }
  }

  // Set default location (Lagos, Nigeria as in your example)
  void _setDefaultLocation() {
    locationInfo = {
      'lat': '6.5244',
      'lon': '3.3792',
      'city': 'Lagos',
      'country': 'Nigeria',
      'timezone': 'Africa/Lagos',
    };
    log.i('Using default location: $locationInfo');
  }

  // Get timezone from coordinates using a timezone API
  Future<String> _getTimezone(double lat, double lon) async {
    try {
      // Using a free timezone API - you might want to use a different service
      final response = await http.get(
        Uri.parse('https://worldtimeapi.org/api/timezone'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        // This is a simplified approach - you'd need to implement proper timezone detection
        // For now, return a default timezone based on common locations
        if (lat >= 25.0 && lat <= 49.0 && lon >= -125.0 && lon <= -66.0) {
          return 'America/New_York'; // US
        } else if (lat >= 35.0 && lat <= 71.0 && lon >= -10.0 && lon <= 40.0) {
          return 'Europe/London'; // Europe
        } else if (lat >= -35.0 && lat <= 15.0 && lon >= 2.0 && lon <= 20.0) {
          return 'Africa/Lagos'; // Africa
        } else {
          return 'UTC';
        }
      }
    } catch (e) {
      log.e('Error getting timezone: $e');
    }
    return 'UTC';
  }

  RxString countryCode = LocalStorages.getCountryCode()!.obs;
  RxString verify = ''.obs;
  RxInt resendAuthToken = 0.obs;
  RxInt twoFaStatus = 0.obs;
  RxInt twoFaVerified = 0.obs;
  RxBool isEmailVerification = true.obs;

  final _isSendOTPLoading = false.obs;

  bool get isSendOTPLoading => _isSendOTPLoading.value;

  //! Send OTP Email Process
  late CommonSuccessModel _sendOTPEmailModel;

  CommonSuccessModel get sendOTPEmailModel => _sendOTPEmailModel;

  Future<CommonSuccessModel> sendOTPEmailProcess() async {
    _isSendOTPLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {};
    // calling login api from api service
    await ApiServices.sendOTPEmailApi(body: inputBody).then((value) {
      _sendOTPEmailModel = value!;

      _isSendOTPLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isSendOTPLoading.value = false;
    update();
    return _sendOTPEmailModel;
  }

  //!loading api
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late LoginModel _loginModel;

  LoginModel get loginModel => _loginModel;

  // Login process function
  Future<LoginModel?> loginProcess() async {
    _isLoading.value = true;
    update();
    print("this is the fcm token being passsed  $fcmToken");

    print("this is the fcm platform type beinf gpassed ${_getPlatformType()}");
    try {

 if (fcmToken == null) {
      try {
        fcmToken = await _firebaseMessaging.getToken();
        log.i('FCM Token retrieved during login: $fcmToken');
      } catch (e) {
        log.e('Failed to get FCM token during login: $e');
      }
    }

    // Ensure device info and location are available
    if (deviceInfo == null) {
      await _initializeDeviceInfo();
    }
    if (locationInfo == null) {
      await _initializeLocation();
    }

    print("FCM Token being passed: $fcmToken");
    print("Platform type being passed: ${_getPlatformType()}");
    print("Device info being passed: $deviceInfo");
    print("Location info being passed: $locationInfo");

    Map<String, dynamic> inputBody = {
      'email': emailController.text,
      'password': passwordController.text,
      'fcm_token': fcmToken ?? '',
      'fcm_platform_type': _getPlatformType(),
      'device_info': {
        'os': deviceInfo?['os'] ?? 'Unknown',
        'browser': deviceInfo?['browser'] ?? 'Unknown',
        'user_agent': deviceInfo?['user_agent'] ?? 'MyApp/1.2.3',
        'location': {
          'lat': locationInfo?['lat'] ?? '0.0',
          'lon': locationInfo?['lon'] ?? '0.0',
          'city': locationInfo?['city'] ?? 'Unknown',
          'country': locationInfo?['country'] ?? 'Unknown',
          'timezone': locationInfo?['timezone'] ?? 'UTC',
        }
      },
    };


   
      // calling login api from api service
      final value = await ApiServices.loginApi(body: inputBody);

      if (value == null) {
        _isLoading.value = false;
        update();
        return null;
      }

      _loginModel = value;

      // Show interstitial ad after successful login
      _interstitialAd.showAd();

      debugPrint("Email Verified => Login Process");

      twoFaStatus.value = _loginModel.data.user.twoFactorStatus;
      twoFaVerified.value = _loginModel.data.user.twoFactorVerified;

      if (_loginModel.data.user.emailVerified == 0) {
        isEmailVerification.value = false;
        LocalStorages.saveToken(token: loginModel.data.token.toString());
        _goToEmailVerification(_loginModel);
      } else {
        _goToSavedUser(_loginModel);

        /// this is for 2fa check
        if (twoFaStatus.value == 1 && twoFaVerified.value == 0) {
          debugPrint("1 : 0");
          Get.toNamed(Routes.otp2FaScreen);
        } else {
          LocalStorages.isLoginSuccess(isLoggedIn: true);
          LocalStorages.isLoggedIn();
          LocalStorages.saveUserId(id: loginModel.data.user.id);
          update();
          // Get.offAllNamed(Routes.tsaroNavBarScreen); // TSARO PAY Home Page
          Get.offAllNamed(Routes.bottomNavBarScreen); // ZERTH Home Page
          // Get.offAllNamed(Routes.hpNavBarScreen); // HOLY PAY Home Page
          // Get.offAllNamed(Routes.bottomNavBarScreen); // Paystreet Home Page
        }
      }

      _isLoading.value = false;
      update();
      return _loginModel;
    } catch (error) {
      _isLoading.value = false;
      update();
      log.e("Login Process Error: $error");
      return null;
    }
  }

  final _isLoading2 = false.obs;

  bool get isLoading2 => _isLoading2.value;

  //! Forget Password Email Process
  late CommonSuccessModel _verifyEmailModel;

  CommonSuccessModel get verifyEmailModel => _verifyEmailModel;

  // Verify email process function
  Future<CommonSuccessModel> verifyEmailProcess(
      {required String otpCode}) async {
    _isLoading2.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'code': otpCode,
    };

    await ApiServices.verifyEmailApi(body: inputBody).then((value) {
      _verifyEmailModel = value!;

      _isLoading2.value = false;
      update();

      /// this is for 2fa check
      if (twoFaStatus.value == 1 && twoFaVerified.value == 0) {
        debugPrint("1 : 0");
        debugPrint("1 : 0");
        debugPrint("1 : 0");
        debugPrint("1 : 0");
        Get.toNamed(Routes.otp2FaScreen);
      } else {
        LocalStorages.isLoginSuccess(isLoggedIn: true);
        LocalStorages.isLoggedIn();
        update();
        Get.offAllNamed(Routes.bottomNavBarScreen); // ZERTH Pay Home
        // Get.offAllNamed(Routes.bottomNavBarScreen); // TSARO Home Page
        // Get.offAllNamed(Routes.hpNavBarScreen); // HOLY PAY Home Page
        // Get.offAllNamed(Routes.bottomNavBarScreen); // PAYCOM Home Page
      }
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading2.value = false;
    update();
    return _verifyEmailModel;
  }

  final _isSendForgotOTPLoading = false.obs;

  bool get isSendForgotOTPLoading => _isSendForgotOTPLoading.value;

  //! Send OTP Email Process
  late CommonSuccessModel _sendForgotOTPEmailModel;

  CommonSuccessModel get sendForgotOTPEmailModel => _sendForgotOTPEmailModel;

  Future<CommonSuccessModel> sendForgotOTPEmailProcess() async {
    _isSendForgotOTPLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {'email': emailForgotController.text};

    await ApiServices.sendForgotOTPEmailApi(body: inputBody).then((value) {
      _sendForgotOTPEmailModel = value!;
      Get.toNamed(Routes.resetOtpScreen);
      _isSendForgotOTPLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isSendForgotOTPLoading.value = false;
    update();
    return _sendForgotOTPEmailModel;
  }

  //! Forget Password Email Process
  late CommonSuccessModel _verifyForgotEmailModel;

  CommonSuccessModel get verifyForgotEmailModel => _verifyForgotEmailModel;

  // Verify email process function
  Future<CommonSuccessModel> verifyForgotEmailProcess(
      {required String otpCode}) async {
    _isLoading2.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'code': otpCode,
      'email': emailForgotController.text,
    };

    await ApiServices.verifyForgotEmailApi(body: inputBody).then((value) {
      _verifyForgotEmailModel = value!;
      Get.offAllNamed(Routes.resetPasswordScreen, arguments: {
        'otp': otpCode,
        'email': emailForgotController.text,
      });
      _isLoading2.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading2.value = false;
    update();
    return _verifyForgotEmailModel;
  }

  RxBool isVerifyCode = false.obs;
  RxBool isSMSVerification = true.obs;

  void _goToSavedUser(LoginModel loginModel) {
    LocalStorages.saveToken(token: loginModel.data.token.toString());
    LocalStorages.saveId(id: loginModel.data.user.id.toString());
  }

  void _goToEmailVerification(LoginModel loginModel) {
    sendOTPEmailProcess();
    Get.toNamed(Routes.emailVerificationScreen);
  }

  goToForgotEmailVerification() {
    sendForgotOTPEmailProcess();
  }

  void onPressedSignUP() {
    Get.toNamed(Routes.registrationScreen);
  }
}
