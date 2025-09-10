import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/language/language_controller.dart';



class FynxSplashPage extends StatefulWidget {
  const FynxSplashPage({super.key});

  @override
  State<FynxSplashPage> createState() => _FynxSplashPageState();
}

class _FynxSplashPageState extends State<FynxSplashPage> {
  final controller = Get.find<AppSettingsController>();
  final languageController = Get.find<LanguageController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
    () => controller.isLoading
        ? const CustomLoadingAPI()
        : Center(
        child: SizedBox(child: Image.asset('assets/images/app_logo_image.png'),),
      )),
    );
  }
}
