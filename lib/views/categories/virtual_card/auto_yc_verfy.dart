// ignore_for_file: unnecessary_to_list_in_spreads, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/back_button.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/widgets/inputs/password_input_widget.dart';
import 'package:qrpay/widgets/inputs/phone_number_with_contry_code_input.dart';
import 'package:qrpay/widgets/inputs/primary_input_filed.dart';

import '../../../../controller/auth/registration/kyc_form_controller.dart';
import '../../../../language/english.dart';
import '../../../../utils/size.dart';
import '../../../../widgets/text_labels/title_heading2_widget.dart';
import '../../../../widgets/text_labels/title_heading4_widget.dart';

class AutoKycScreen extends StatelessWidget {
  AutoKycScreen({super.key});

  final kycController = Get.put(BasicDataController());

  final _forkKey = GlobalKey<FormState>();
  bool? auto;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: PopScope(
        canPop: true,
        onPopInvoked: (value) async {
          if (!value) {
            Get.back();
          }
        },
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            leading: BackButtonWidget(
              onTap: () {
                Get.back();
              },
            ),
          ),
          body: Obx(
            () => kycController.isLoading
                ? const CustomLoadingAPI()
                : _bodyWidget(context),
          ),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize),
      physics: const BouncingScrollPhysics(),
      children: [
        _titleAndSubtitleWidget(context),
        _inputWidget(context),
        _buttonWidget(context),
      ],
    );
  }

  _titleAndSubtitleWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical,
        bottom: Dimensions.marginSizeVertical * 1.4,
      ),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          TitleHeading2Widget(text: 'AutoKycForm'.tr),
          verticalSpace(Dimensions.heightSize * 0.7),
          //TitleHeading4Widget(text: Strings.kYCFormDetails.tr),
        ],
      ),
    );
  }

  _inputWidget(BuildContext context) {
    return Form(
      key: _forkKey,
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          const Text(
            'In order to proceed kindly verify your id and also ensure your account is funded as a fee is required for the verification',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          verticalSpace(Dimensions.heightSize * 0.9),
          PrimaryInputWidget(
            hint: Strings.enterIDNumber.tr,
            label: Strings.iDNumber.tr,
            controller: kycController.idNumberController,
          ),
          verticalSpace(Dimensions.heightSize * 0.9),
          const TitleHeading4Widget(
            text: 'ID Type',
            fontWeight: FontWeight.w600,
          ),
          verticalSpace(Dimensions.heightSize * 0.9),
          InputDropDown(
            itemsList: const ["BVN", "NIN"],
            selectMethod: kycController.selectedIDType,
            onChanged: (v) => kycController.selectedIDType.value = v!,
          ),
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin:
          EdgeInsets.symmetric(vertical: Dimensions.marginSizeVertical * 1.4),
      child: Obx(
        () => kycController.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.continuee.tr,
                onPressed: () {
                  if (_forkKey.currentState!.validate()) {
                    kycController.kycStartProcess();
                  }
                },
              ),
      ),
    );
  }
}
