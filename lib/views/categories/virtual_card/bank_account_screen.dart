import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';

import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/categories/virtual_account/virtual_account_controller.dart';
import 'package:qrpay/controller/navbar/dashboard_controller.dart';
import 'package:qrpay/controller/profile/update_profile_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/views/categories/virtual_card/initiateVirtualAcc.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:share_plus/share_plus.dart';

import '../../../backend/utils/custom_snackbar.dart';
import '../../../routes/routes.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/responsive_layout.dart';
import '../../../utils/size.dart';
import '../../../widgets/appbar/appbar_widget.dart';
import '../../../widgets/inputs/primary_input_filed.dart';

class BankAccountScreen extends StatefulWidget {
  const BankAccountScreen({
    super.key,
  });

  @override
  State<BankAccountScreen> createState() => _BankAccountScreenState();
}

class _BankAccountScreenState extends State<BankAccountScreen> {
  bool isDollar = false;
  bool isNaira = true;
  final VirtualAccountController controller =
      Get.put(VirtualAccountController());
  final UpdateProfileController profController =
      Get.put(UpdateProfileController());
  final DashBoardController dbController = Get.put(DashBoardController());

  @override
  void initState() {
    super.initState();
    controller.getVirtualAccountData();
    profController.getProfileData();
  }

  FutureOr<void> setToNairaState(VirtualAccountController controller) async {
    // Get naira data

    // Simulate api
    controller.getVirtualAccountData();

    setState(() {
      isDollar = false;
      isNaira = true;
    });
  }

  FutureOr<void> setToDollarState() async {
    // Get naira data

    // Simulate api
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isNaira = false;
      isDollar = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBarWidget(
          text: "Virtual Account",
          onTapAction: () {},
        ),
        body: RefreshIndicator(
          onRefresh: () async {},
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GetBuilder<VirtualAccountController>(
              builder: (controller) => Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Opacity(
                          opacity: isNaira == true ? 1 : 0.4,
                          child: TextButton(
                            onPressed: () async {
                              await setToNairaState(controller);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(Assets.icon.fund),
                                Text(
                                  "Naira Bank",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: CustomColor.primaryLightColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Opacity(
                          opacity: isDollar == true ? 1 : 0.4,
                          child: TextButton(
                            onPressed: () async {
                              await setToDollarState();
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(Assets.icon.fund),
                                Text(
                                  "Dollar Bank",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: CustomColor.primaryLightColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: controller.isLoading.value == true
                        ? const CustomLoadingAPI()
                        : controller.virtualAccountModel!.data!.totalAccounts ==
                                0
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      'You have no virtual account',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (_) =>
                                                    const VirtualAccountScreen()));

                                        // profController.profileModel.data?.user
                                        //             .kycnfo.validationId ==
                                        //         null
                                        //     ? Get.toNamed(Routes.autoKycScreen)
                                        //     :
                                        //     // controller.initiateVirtualAccount();
                                        //     _accountTypeSheet(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor: CustomColor.whiteColor,
                                        backgroundColor:
                                            CustomColor.primaryLightColor,
                                      ),
                                      child:
                                          const Text("Create virtual account"),
                                    ),
                                  ],
                                ),
                              )
                            : Container(
                                child: Column(
                                children: [
                                  verticalSpace(5),
                                  verticalSpace(10),
                                  const Padding(
                                    padding: EdgeInsets.all(4.0),
                                    child: Text("Available Balance"),
                                  ),
                                  verticalSpace(0),
                                  Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          WidgetSpan(child: Builder(
                                            builder: (context) {
                                              if (isNaira == true) {
                                                return Text(
                                                    '₦${double.parse(dbController.walletController.walletsInfoModel.data?.userWallets.first.balance.toString() ?? '0')}');
                                              }
                                              if (isDollar == true) {
                                                return const Text(
                                                    '\$${0.0 ?? ''}');
                                                // return SvgPicture.asset(Assets.icon.fund);
                                              }
                                              return const SizedBox.shrink();
                                            },
                                          )),
                                        ],
                                      ),
                                      textScaler: const TextScaler.linear(2),
                                    ),
                                  ),
                                  verticalSpace(0),
                                  const Padding(
                                    padding: EdgeInsets.all(4.0),
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                              text:
                                                  "Any money transferred to the account below will reflect in your naira wallet"),
                                          /* WidgetSpan(child: Builder(
                                          builder: (context) {
                                           if (isNaira == true) {
                                              return Text('N${double.parse(controller.virtualAccountModel?.data?.myVirtualAccounts?[index].currentBalance ?? '0')}');
                                            }
                                            if (isDollar == true) {
                                              return Text('\$${ 0.0?? ''}');
                                              // return SvgPicture.asset(Assets.icon.fund);
                                            }
                                            return const SizedBox.shrink();
                                          },
                                        )),*/
                                        ],
                                      ),
                                      textScaler: TextScaler.linear(1),
                                    ),
                                  ),
                                  verticalSpace(10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Get.toNamed(
                                                Routes.transactionLogScreen);
                                          },
                                          style: ElevatedButton.styleFrom(
                                            foregroundColor:
                                                CustomColor.whiteColor,
                                            backgroundColor:
                                                CustomColor.primaryLightColor,
                                          ),
                                          child:
                                              const Text("Account Statements"),
                                        ),
                                      ),
                                      const SizedBox(width: 2),
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            foregroundColor:
                                                CustomColor.whiteColor,
                                            backgroundColor:
                                                CustomColor.primaryLightColor,
                                          ),
                                          child: const Text("Print Statement"),
                                        ),
                                      ),
                                    ],
                                  ),
                                  verticalSpace(15),
                                  Expanded(
                                    child: ListView.builder(
                                        padding: const EdgeInsets.only(
                                            left: 3, right: 3),
                                        itemCount: isNaira == true
                                            ? controller.virtualAccountModel
                                                    ?.data?.totalAccounts ??
                                                0
                                            : 1,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return Builder(
                                            builder: (context) {
                                              if (isNaira == true) {
                                                final accounts = controller
                                                    .virtualAccountModel
                                                    ?.data
                                                    ?.myVirtualAccounts;
                                                if (accounts != null && index < accounts.length) {
                                                  final account = accounts[index];
                                                  return BankCardWidget.fromNaira(
                                                      context,
                                                      nairaBankAccount: account);
                                                }
                                                return const SizedBox.shrink();
                                              } else if (isDollar == true) {
                                                return BankCardWidget
                                                    .fromDollar(context,
                                                        dollarBankAccount: null);
                                              }
                                              return const SizedBox.shrink();
                                            },
                                          );
                                        }),
                                  )
                                ],
                              )),
                  ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            profController.profileModel.data?.user.kycnfo.validationId == null
                ? Get.toNamed(Routes.autoKycScreen)
                :
                // chec if initiate has been called before and if true create account if false call initiate
                //controller.initiateVirtualAccount();
                _accountTypeSheet(context);
          },
          backgroundColor: CustomColor.primaryLightColor,
          // child: Icon(Icons.add, color: Colors.white), ),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  _accountTypeSheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return GetBuilder<VirtualAccountController>(builder: (controller) {
            return SizedBox(
              height: 400,
              child: Material(
                  child: Padding(
                padding: EdgeInsets.only(
                  left: Dimensions.marginSizeHorizontal,
                  right: Dimensions.marginSizeVertical,
                ),
                child: Column(
                    mainAxisSize: mainMin,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: Dimensions.widthSize * 4.5,
                          height: Dimensions.heightSize * 0.55,
                          margin: EdgeInsets.only(
                            top: Dimensions.heightSize,
                            bottom: Dimensions.heightSize * 1.5,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              Dimensions.radius,
                            ),
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Choose your preferred account type below:',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 16),
                      InkWell(
                        onTap: () {
                          controller.setCop(true);
                        },
                        child: const Text(
                          'Corporate Account',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ),
                      controller.corporate == true
                          ? PrimaryInputWidget(
                              controller: controller.regTextController,
                              hint: 'Enter your company registration number'.tr,
                              label: 'Company Registration Number'.tr,
                              onFieldSubmitted: (v) {
                                controller.createVirtualAccount();
                                Get.back();
                              },
                            )
                          : const SizedBox(),
                      const SizedBox(height: 22),
                      InkWell(
                        onTap: () async {
                          controller.createVirtualAccount();
                          Get.back();
                          controller.setCop(false);
                        },
                        child: const Text(
                          'Individual Account',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ]),
              )),
            );
          });
        });
  }
}

class BankCardWidget {
  static Widget fromNaira(BuildContext context,
      {required, MyVirtualAccounts? nairaBankAccount}) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: const Text("Account Type"),
            subtitle: Text(
              nairaBankAccount?.accountType ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListTile(
              title: const Text("Account Holder"),
              subtitle: Text(
                nairaBankAccount?.accountName ?? '',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: InkWell(
                onTap: () {
                  Clipboard.setData(ClipboardData(
                          text: nairaBankAccount?.accountName ?? ''))
                      .then(
                    (value) => CustomSnackBar.success(
                      'Copied',
                    ),
                  );
                },
                child: SvgPicture.asset(Assets.icon.details),
              )),
          ListTile(
            title: const Text("Account number"),
            subtitle: Text(
              nairaBankAccount?.accountNumber ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: InkWell(
                onTap: () {
                  Clipboard.setData(ClipboardData(
                          text: nairaBankAccount?.accountNumber ?? ''))
                      .then(
                    (value) => CustomSnackBar.success(
                      'Copied',
                    ),
                  );
                },
                child: SvgPicture.asset(Assets.icon.details)),
          ),
          ListTile(
            title: const Text("Bank name"),
            subtitle: Text(
              nairaBankAccount?.provider ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: InkWell(
                onTap: () {
                  Clipboard.setData(
                          ClipboardData(text: nairaBankAccount?.provider ?? ''))
                      .then(
                    (value) => CustomSnackBar.success(
                      'Copied',
                    ),
                  );
                },
                child: SvgPicture.asset(Assets.icon.details)),
          ),
          verticalSpace(7),
          TextButton(
            onPressed: () async {
              await Share.share(
                  "Account Holder: ${nairaBankAccount?.accountName}  Account Number:${nairaBankAccount?.accountNumber} Bank Name:${nairaBankAccount?.provider}");
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Share Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: CustomColor.primaryLightColor,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.ios_share,
                  color: CustomColor.primaryLightColor,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  static Widget fromDollar(BuildContext context,
      {required MyVirtualAccounts? dollarBankAccount}) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: const Text("Account Holder"),
            subtitle: const Text(
              'N/A',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Account number"),
            subtitle: const Text(
              'N/A',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Bank name"),
            subtitle: const Text(
              "N/A",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          verticalSpace(7),
          TextButton(
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Share Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: CustomColor.primaryLightColor,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.ios_share,
                  color: CustomColor.primaryLightColor,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
