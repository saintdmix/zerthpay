import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/controller/drawer/pin_controller.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';

import '../../../routes/routes.dart';
import '../../../widgets/others/congratulation_widget.dart';
import '../../../widgets/text_labels/title_heading4_widget.dart';

class ChangePinScreen extends StatelessWidget {
  ChangePinScreen({super.key});

  final controller = Get.put(PinController());
  final pinKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: 'Change PIN'),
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
    return Form(
      key: pinKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          const TitleHeading4Widget(
            text: 'Old PIN',
            fontWeight: FontWeight.w600,
          ),
          verticalSpace(7),
          PinInputFieldWidget(
            onChanged: (v) {
              controller.setOldPin(v);
            },
          ),
          verticalSpace(Dimensions.heightSize),
          const TitleHeading4Widget(
            text: 'New PIN',
            fontWeight: FontWeight.w600,
          ),
          verticalSpace(7),
          PinInputFieldWidget(
            onChanged: (v) {
              controller.setNewPin(v);
            },
          ),
          verticalSpace(Dimensions.heightSize),
          const TitleHeading4Widget(
            text: 'Confirm PIN',
            fontWeight: FontWeight.w600,
          ),
          verticalSpace(7),
          PinInputFieldWidget(
            onChanged: (v) {
              controller.setConfirmPin(v);
            },
          ),
        ],
      ),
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
                  // controller.gotoNavigation();
                  if (pinKey.currentState!.validate()) {
                    if (controller.newPin != controller.confirmPin) {
                      CustomSnackBar.error(
                          'New PIN and confirm PIN does not match');
                    } else {
                      controller.changePinProcess().then((value) {
                        if (context.mounted) {
                          StatusScreen.show(
                            context: context,
                            subTitle: controller.pnSuccess.success!.first,
                            onPressed: () {
                              Get.offAllNamed(Routes.bottomNavBarScreen);
                              // Get.offAllNamed(Routes.bottomNavBarScreen);
                            },
                            showrecept: false,
                          );
                        }
                      });
                    }
                  }
                },
                title: "Change PIN",
              ),
      ),
    );
  }
}
