import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/fynix/components/c_text_form_field.dart';
import 'package:qrpay/fynix/constants.dart';
import 'package:qrpay/language/english.dart';
import 'package:qrpay/language/language_controller.dart';

import '../../../merchantlib/backend/utils/custom_loading_api.dart';
import '../../../merchantlib/controller/auth/registration/registration_controller.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/size.dart';
import '../../../widgets/buttons/custom_text_button.dart';
import '../../../widgets/buttons/primary_button.dart';

class FynxRegisterPage extends StatelessWidget {
  FynxRegisterPage({super.key});

  final _signUpFormKey = GlobalKey<FormState>();
  final controller = Get.put(RegistrationController());
  final languageController = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        backgroundColor: scaffoldColor,
        elevation: 0,
        leading: InkWell(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: const Icon(
            Icons.arrow_back_ios,
            color: arrowBackColor,
          ),
        ),
        leadingWidth: 50.w,
      ),
      body: SingleChildScrollView(
        child: RPadding(
          padding: REdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(
                height: 136.h,
              ),
              Text( languageController.getTranslation(Strings.signUpInformation), style: largeTextStyle),
              SizedBox(
                height: 8.h,
              ),
              Text(
                languageController.getTranslation(Strings.signUpDetails),
                style: xSmallTextStyle,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 60.h,
              ),
              CTextFormField(
                hintText: languageController.getTranslation(Strings.email),
                textControllor: controller.emailController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                margin: EdgeInsets.only(
                  bottom: Dimensions.marginSizeVertical,
                  top: Dimensions.marginSizeVertical,
                ),
                child: Column(
                  mainAxisAlignment: mainCenter,
                  children: [
                    Obx(
                          () => controller.isLoading
                          ? const CustomLoadingAPI()
                          : PrimaryButton(
                        title: Strings.signUp.tr,
                        onPressed: () {
                          if (_signUpFormKey.currentState!.validate()) {
                            controller.checkExistUserProcess();
                          }
                        },
                        buttonTextColor: whiteColor,
                      ),
                    ),
                    verticalSpace(Dimensions.heightSize * 2.5),
                    RichText(
                      text: TextSpan(
                        text: languageController
                            .getTranslation(Strings.alreadyHaveAnAccount),
                        style: GoogleFonts.inter(
                          fontSize: Dimensions.headingTextSize5,
                          color: Get.isDarkMode
                              ? CustomColor.primaryDarkTextColor.withOpacity(0.8)
                              : CustomColor.primaryTextColor.withOpacity(0.8),
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          WidgetSpan(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimensions.widthSize * 0.3,
                              ),
                              child: CustomTextButton(
                                onPressed: () {
                                  controller.onPressedSignIn();
                                },
                                text:
                                languageController.getTranslation(Strings.signIn),
                              ),
                            ),
                          ),],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
