import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pusher_beams/pusher_beams.dart';
import 'package:qrpay/backend/services/notification_service.dart';
import 'package:qrpay/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/controller/referral/referral_controller.dart';
import 'package:qrpay/language/language_controller.dart';
import 'package:qrpay/merchantlib/routes/routes.dart';
import 'package:qrpay/routes/routes.dart' as user;
import 'package:qrpay/userProviders/airtimeProvider.dart';
import 'package:qrpay/userProviders/dataProvider.dart';
import 'package:qrpay/userProviders/depositProvideres.dart';
import 'package:qrpay/userProviders/educationProvider.dart';
import 'package:qrpay/userProviders/electricityProvider.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:qrpay/userProviders/insuranceProvider.dart';
import 'package:qrpay/userProviders/tvProvider.dart';
import 'package:qrpay/userProviders/virtualAccProv.dart';
import 'package:qrpay/utils/theme.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    // Defer non-critical initializations until after the first frame is rendered
    // to avoid blocking the UI and improve perceived startup time.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initPusherBeams();
    });
  }

  Future<void> initPusherBeams() async {
    if (!kIsWeb) {
      await PusherBeams.instance
          .onMessageReceivedInTheForeground(_onMessageReceivedInTheForeground);
    }
    await _checkForInitialMessage();
  }

  Future<void> _checkForInitialMessage() async {
    final initialMessage = await PusherBeams.instance.getInitialMessage();
    if (initialMessage != null) {
      // Handle initial message if needed
    }
  }

  void _onMessageReceivedInTheForeground(Map<Object?, Object?> data) {
    NotificationService.showLocalNotificationPusher(
      title: data["title"].toString(),
      body: data["body"].toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      builder: (_, child) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => EducationProvider()),
          ChangeNotifierProvider(create: (_) => InsuranceProvider()),
          ChangeNotifierProvider(create: (_) => ElectricityProvider()),
          ChangeNotifierProvider(create: (_) => VirtualAccountProvider()),
          ChangeNotifierProvider(create: (_) => AccountProvider()),
          ChangeNotifierProvider(create: (_) => DepositProvider()),
          ChangeNotifierProvider(create: (_) => TvSubscriptionProvider()),
          ChangeNotifierProvider(create: (_) => AirtimeProvider()),
          ChangeNotifierProvider(create: (_) => CryptoDepositProvider()),
          ChangeNotifierProvider(create: (_) => CryptoProvider()),
          ChangeNotifierProvider(create: (_) => DataTopupProvider()),
          // Add other providers here as you create them
        ],
        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: Themes.light,
          darkTheme: Themes.dark,
          themeMode: Themes().theme,
          navigatorKey: Get.key,
          initialRoute: user.Routes.splashScreen,
          getPages: [
            ...user.Routes.list,
            ...Routes.list,
          ],
          initialBinding: BindingsBuilder(
            () {
              Get.put(LanguageController(), permanent: true);
              Get.put(AppSettingsController(), permanent: true);
              Get.lazyPut<ReferralController>(() => ReferralController());
            },
          ),
          builder: (context, widget) {
            ScreenUtil.init(context);
            final languageController = Get.find<LanguageController>();

            return Obx(
              () => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(1.0)),
                child: Directionality(
                  textDirection: languageController.isLoading
                      ? TextDirection.ltr
                      : languageController.languageDirection,
                  child: widget!,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
