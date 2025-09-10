import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/language/language_controller.dart';



class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final controller = Get.find<AppSettingsController>();
  final languageController = Get.find<LanguageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.primaryBGDarkColor,
      body: Center(
        widthFactor: 100,
        heightFactor: 100,
        child: SizedBox(
          child: Image.asset('assets/logo/logowhite.png'),
        ),
      ),
    );
  }
}
