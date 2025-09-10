// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/widgets/text_labels/title_heading2_widget.dart';

import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/controller/profile/twoFa/two_fa_otp_controller.dart';
import 'package:qrpay/agentlib/language/english.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/appbar/back_button.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/inputs/otp_input_widget.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/title_heading4_widget.dart';

class Otp2FaScreen extends StatelessWidget {
  Otp2FaScreen({super.key});
  final controller = Get.put(TwoFaOtpController());
  final otpFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: PopScope(
          canPop: true,
          onPopInvokedWithResult: (isTrue,value) {
    Get.close(0);
    },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Theme
              .of(context)
              .scaffoldBackgroundColor,
          leading: BackButtonWidget(
            onTap: () {
              Get.close(0);
            },
          ),
        ),
        body: _bodyWidget(context),
      ),
    ),);
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      physics: const BouncingScrollPhysics(),
      children: [
        _titleAndSubtitleWidget(context),
        _inputWidget(context),
        _continueButtonWidget(context),
      ],
    );
  }

  _titleAndSubtitleWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 3,
      ),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          TitleHeading2Widget(text: Strings.enable2FASecurity),
          verticalSpace(Dimensions.heightSize * 0.7),
          const TitleHeading4Widget(text: Strings.enterTheGoogleAuthOTPCode)
        ],
      ),
    );
  }

  _inputWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: mainCenter,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: Dimensions.heightSize * 5,
          ),
          child: OtpInputTextFieldWidget(
            controller: controller.emailOtpInputController,
          ),
        ),
      ],
    );
  }

  _continueButtonWidget(BuildContext context) {
    return Obx(() =>
    controller.isLoading
        ? const CustomLoadingAPI()
        : PrimaryButton(
      title: Strings.submit,
      onPressed: () {
        controller
            .twoFAEnabledProcess()
            .then((value) =>
            StatusScreen.show(
                context: context,
                subTitle: Strings.yourTwoSecurityHAsBeenActive.tr,
                onPressed: () {
                  LocalStorage.isLoginSuccess(isLoggedIn: true);
                  LocalStorage.isLoggedIn();

                  Get.offAllNamed(Routes.bottomNavBarScreen);
                }));
      },
    ));
  }
}
