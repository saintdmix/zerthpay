import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:qrpay/agentlib/views/splash_screen/splash_screen.dart'
    as agent_splashscreen;
import 'package:qrpay/agentlib/views/auth/login/signin_screen.dart'
    as agent_signin;
import 'package:qrpay/views/splash_screen/splash_screen.dart'
    as customer_splashscreen;
import 'package:qrpay/views/auth/login/signin_screen.dart' as customer_signin;
import 'package:qrpay/merchantlib/custom_assets/assets.gen.dart';
import 'package:qrpay/merchantlib/utils/responsive_layout.dart';
import 'package:qrpay/merchantlib/utils/size.dart';
import 'package:qrpay/merchantlib/utils/strings.dart';
import 'package:qrpay/merchantlib/views/others/custom_image_widget.dart';
import 'package:qrpay/merchantlib/widgets/buttons/custom_text_button.dart';
import 'package:qrpay/merchantlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/merchantlib/widgets/others/glass_widget.dart';
import 'package:qrpay/merchantlib/widgets/text_labels/title_heading2_widget.dart';
import 'package:qrpay/merchantlib/widgets/text_labels/title_heading4_widget.dart';

import 'package:qrpay/merchantlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/merchantlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/merchantlib/controller/auth/login/signin_controller.dart';
import 'package:qrpay/merchantlib/controller/fingerprint/fingerprint_controller.dart';
import 'package:qrpay/merchantlib/language/language_controller.dart';
import 'package:qrpay/merchantlib/routes/routes.dart';
import 'package:qrpay/merchantlib/utils/custom_color.dart';
import 'package:qrpay/merchantlib/utils/dimensions.dart';
import 'package:qrpay/merchantlib/widgets/inputs/password_input_widget.dart';
import 'package:qrpay/merchantlib/widgets/inputs/primary_input_filed.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final controller = Get.put(MerchantSignInController());

  final phoneNumberFormKey = GlobalKey<FormState>();

  final signInFormKey = GlobalKey<FormState>();

  final forgotPasswordFormKey = GlobalKey<FormState>();

  final fingerprintController = Get.put(MerchantFingerprintController());

  final languageController = Get.put(MerchantLanguageController());
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        body: Obx(() => languageController.isLoading
            ? const CustomLoadingAPI()
            : _bodyWidget(context)),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * 0.02,
      ),
      physics: const BouncingScrollPhysics(),
      child: SizedBox(
        height: height,
        width: width,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: const BorderSide(
                        color: CustomColor.primaryLightColor,
                        width: 5,
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => agent_splashscreen.SplashScreen());
                      Future.delayed(const Duration(seconds: 2), () {
                        // Navigate to the agent sign-in screen after the delay
                        Get.off(() => const agent_signin.SignInScreen());
                      });
                    },
                    child: const Text(
                      'FOR AGENTS',
                      style: TextStyle(
                        color: CustomColor.primaryLightTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: const BorderSide(
                        color: CustomColor.primaryLightColor,
                        width: 5,
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => customer_splashscreen.SplashScreen());
                      Future.delayed(const Duration(seconds: 2), () {
                        // Navigate to the agent sign-in screen after the delay
                        Get.off(() => const customer_signin.SignInScreen());
                      });
                    },
                    child: const Text(
                      'CUSTOMERS',
                      style: TextStyle(
                        color: CustomColor.primaryLightTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _logoWidget(
              context,
              logoHeight: height * 0.05, //changed to 0.05 from 0.07
            ),
            _bottomContainerWidget(
              context,
              height: height * 0.73,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  _titleAndSubtitleWidget(context),
                  _inputAndForgotWidget(context),
                  _buttonWidget(context),
                  verticalSpace(Dimensions.heightSize * 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _logoWidget(BuildContext context, {required double logoHeight}) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 1.2),
      height: logoHeight,
      padding: EdgeInsets.only(
        top: Dimensions.paddingSize * 3,
        bottom: Dimensions.paddingSize * 1.5,
      ),
      child: Center(
        child: CustomImageWidget(
          path: Assets.logo.logo.path,
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.1,
        ),
      ),
    );
  }

  _bottomContainerWidget(BuildContext context,
      {required Widget child, required double height}) {
    Radius borderRadius = const Radius.circular(20);
    return Container(
        height: height,
        margin: EdgeInsets.symmetric(
            horizontal: Dimensions.marginSizeHorizontal * 0.5),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? CustomColor.primaryBGDarkColor
              : CustomColor.primaryBGLightColor,
          borderRadius:
              BorderRadius.only(topLeft: borderRadius, topRight: borderRadius),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).primaryColor.withOpacity(0.015),
              spreadRadius: 7,
              blurRadius: 5,
              offset: const Offset(0, 0), // changes position of shadow
            ),
          ],
        ),
        padding: EdgeInsets.all(Dimensions.paddingSize),
        child: child);
  }

  _titleAndSubtitleWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 0.5,
      ),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          TitleHeading2Widget(text: Strings.signInInformation.tr),
          verticalSpace(
            Dimensions.heightSize * 0.5,
          ),
          TitleHeading4Widget(
            text: Strings.signInInformationSubtitle.tr,
          ),
        ],
      ),
    );
  }

  _inputAndForgotWidget(BuildContext context) {
    return Form(
      key: signInFormKey,
      child: Column(
        crossAxisAlignment: crossEnd,
        children: [
          verticalSpace(Dimensions.heightSize),
          PrimaryInputWidget(
            controller: controller.emailController,
            hint: Strings.enterEmailAddress.tr,
            label: Strings.emailAddress.tr,
          ),
          verticalSpace(
            Dimensions.heightSize * 0.7,
          ),
          verticalSpace(Dimensions.heightSize * 0.6),
          PasswordInputWidget(
            controller: controller.passwordController,
            hint: Strings.password.tr,
            label: Strings.password.tr,
          ),
          verticalSpace(
            Dimensions.heightSize * 0.3,
          ),
          InkWell(
            onTap: () => _openDialogue(context),
            child: TitleHeading4Widget(
              fontWeight: FontWeight.w600,
              fontSize: Dimensions.headingTextSize5,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor
                  : CustomColor.primaryTextColor,
              text: Strings.forgotPassword.tr,
            ),
          ),
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical,
        bottom: Dimensions.marginSizeVertical,
      ),
      child: Column(
        mainAxisAlignment: mainCenter,
        children: [
          Obx(
            () => controller.isLoading
                ? const CustomLoadingAPI()
                : PrimaryButton(
                    title: Strings.signIn.tr,
                    onPressed: () {
                      if (signInFormKey.currentState!.validate()) {
                        controller.loginProcess();
                      }
                    },
                    buttonTextColor: CustomColor.whiteColor,
                  ),
          ),
          verticalSpace(Dimensions.heightSize),
          Visibility(
            visible:
                fingerprintController.supportState == SupportState.supported &&
                    LocalStorages.isLoggedIn(),
            child: PrimaryButton(
              title: Strings.signInWithTouchId.tr,
              onPressed: () async {
                bool isAuthenticated =
                    await Authentication.authenticateWithBiometrics();

                if (isAuthenticated) {
                  Get.offAndToNamed(Routes.bottomNavBarScreen);
                } else {
                  debugPrint('isAuthenticated : false');
                }
              },
              buttonTextColor: CustomColor.whiteColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 3),
          Obx(
            () => RichText(
              text: TextSpan(
                text: languageController.getTranslation(Strings.haveAccount),
                style: GoogleFonts.inter(
                  fontSize: Dimensions.headingTextSize5,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor
                      : CustomColor.primaryTextColor.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  WidgetSpan(
                    child: CustomTextButton(
                      onPressed: () {
                        controller.onPressedSignUP();
                      },
                      text: languageController.getTranslation(Strings.signUp),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  _openDialogue(
    BuildContext context,
  ) {
    return showDialog(
        context: context,
        builder: (_) => AlertDialog(
              backgroundColor: Colors.transparent,
              alignment: Alignment.center,
              insetPadding: EdgeInsets.all(Dimensions.paddingSize * 0.3),
              contentPadding: EdgeInsets.zero,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              content: Builder(
                builder: (context) {
                  var width = MediaQuery.of(context).size.width;
                  return Stack(
                    children: [
                      Container(
                        width: width * 0.84,
                        margin: EdgeInsets.all(Dimensions.paddingSize * 0.5),
                        padding: EdgeInsets.all(Dimensions.paddingSize * 0.9),
                        decoration: BoxDecoration(
                          color: Get.isDarkMode
                              ? CustomColor.primaryBGDarkColor
                              : CustomColor.primaryBGLightColor,
                          borderRadius:
                              BorderRadius.circular(Dimensions.radius * 1.4),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: crossStart,
                          children: [
                            SizedBox(height: Dimensions.heightSize * 2),
                            TitleHeading2Widget(
                                text: Strings.forgotPassword.tr),
                            verticalSpace(Dimensions.heightSize * 0.5),
                            TitleHeading4Widget(
                                text: Strings.pleaseEnterYourRegister.tr),
                            SizedBox(height: Dimensions.heightSize * 1),
                            Form(
                              key: forgotPasswordFormKey,
                              child: PrimaryInputWidget(
                                controller: controller.emailForgotController,
                                hint: Strings.enterEmailAddress.tr,
                                label: Strings.emailAddress.tr,
                              ),
                            ),
                            verticalSpace(Dimensions.heightSize * 0.5),
                            Obx(
                              () => controller.isSendForgotOTPLoading
                                  ? const CustomLoadingAPI()
                                  : PrimaryButton(
                                      title: Strings.forgetPassword.tr,
                                      onPressed: () {
                                        if (forgotPasswordFormKey.currentState!
                                            .validate()) {
                                          controller
                                              .goToForgotEmailVerification();
                                        }
                                      },
                                      borderColor:
                                          Theme.of(context).primaryColor,
                                    ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: CircleAvatar(
                              backgroundColor: Theme.of(context).primaryColor,
                              child: const Icon(
                                Icons.close,
                                color: CustomColor.whiteColor,
                              ),
                            )),
                      ),
                    ],
                  );
                },
              ),
            ).customGlassWidget(
              blurY: 1,
              blurX: 1,
            ));
  }
}
