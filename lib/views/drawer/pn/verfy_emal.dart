import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/drawer/pin_controller.dart';
import 'package:qrpay/language/english.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/inputs/password_input_widget.dart';

import '../../../controller/profile/update_profile_controller.dart';
import '../../../widgets/inputs/primary_input_filed.dart';
import '../../../widgets/text_labels/title_heading4_widget.dart';

class VerifyEmailPinScreen extends StatelessWidget {
  VerifyEmailPinScreen({super.key});

  final controller = Get.put(PinController());

  final UpdateProfileController profController =
      Get.put(UpdateProfileController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: 'Verify Email'),
        body: _bodyWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * 0.9),
      physics: const BouncingScrollPhysics(),
      children: [
        _inputWidget(context),
        _buttonWidget(context),
      ],
    );
  }

  _inputWidget(BuildContext context) {
    return Column(
      children: [
        verticalSpace(Dimensions.heightSize * 2),
        const TitleHeading4Widget(
          text:
              'Confirm and verify your email in order to reset your pin, an otp will be sent to your email address below. ',
          fontWeight: FontWeight.w600,
        ),
        verticalSpace(17),
        PrimaryInputWidget(
          controller: controller.emailTextController,
          hint: profController.profileModel.data?.user.email,
          label: Strings.emailAddress.tr,
          readOnly: true,
        ),
        verticalSpace(Dimensions.heightSize),
      ],
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 2),
      child: Obx(
        () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                onPressed: () {
                  controller.verEmailPinProcess();
                },
                title: "Verify Email",
              ),
      ),
    );
  }
}
