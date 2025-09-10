import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

import 'backend/services/notification_service.dart';
import 'backend/utils/network_check/dependency_injection.dart';
import 'my_app.dart';
import 'agentlib/language/language_controller.dart';


Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Handling a background message: ${message.messageId}');
}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize ads without waiting.
  MobileAds.instance.initialize();

  // Run critical initializations in parallel for faster startup.
  await Future.wait([
    Firebase.initializeApp(),
    GetStorage.init(),
    ScreenUtil.ensureScreenSize(),
  ]);

  // Set background message handler (optional)
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Locking Device Orientation
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  NotificationService.init();

  // TODO: Review this initialization. If it performs a blocking network check,
  // it can slow down startup. It's often better to handle network errors
  // as they occur rather than checking for connectivity upfront.
  InternetCheckDependencyInjection.init();
  Get.put(AgentLanguageController());
  // main app
  runApp(const MyApp());
}
