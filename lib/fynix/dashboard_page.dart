import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/fynix/balance_card.dart';
import 'package:qrpay/fynix/constants.dart';
import 'package:qrpay/backend/model/bottom_navbar_model/dashboard_model.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/backend/utils/no_data_widget.dart';
import 'package:qrpay/controller/navbar/dashboard_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/language/english.dart';
import 'package:qrpay/language/language_controller.dart';
import 'package:qrpay/widgets/bottom_navbar/categorie_widget.dart';
import 'package:qrpay/widgets/others/custom_glass/custom_glass_widget.dart';

import '../routes/routes.dart';
import '../utils/dimensions.dart';
import '../utils/responsive_layout.dart';
import '../utils/size.dart';
import '../widgets/bottom_navbar/transaction_history_widget.dart';

class FynxDashboard extends StatelessWidget {
  FynxDashboard({super.key});

  final controller = Get.put(DashBoardController());
  final languageController = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DashboardModel>(
        stream: controller.getDashboardDataStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text(Strings.somethingWentWrong));
          }
          if (snapshot.hasData) {
            return GetBuilder<DashBoardController>(
                builder: (controller) {
                  return ResponsiveLayout(
                      mobileScaffold:  Scaffold(
                          backgroundColor: scaffoldColor,
                          appBar: AppBar(
                            elevation: 0,
                            backgroundColor: scaffoldColor,
                            title: SingleChildScrollView(
                              child: RPadding(
                                padding: REdgeInsets.only(left: 5.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Hello, ${controller.dashBoardModel.data.user.fullname}',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xFF160D07),
                                      ),
                                    ),
                                    Text(languageController.getTranslation(Strings.welcomeBack), style: smallTextStyle),
                                  ],
                                ),
                              ),
                            ),
                            actions: [
                              // IconButton(
                              //   splashColor: whiteColor,
                              //   onPressed: (){}, icon: SvgPicture.asset('assets/svg/notifications_icon.svg'),

                              // ),
                              InkWell(
                                onTap: () =>  Get.toNamed(Routes.notificationScreen),
                                child: Container(
                                  margin: REdgeInsets.all(5),
                                  padding: REdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    boxShadow: kDefaultBoxShadow,
                                    color: whiteColor,
                                    borderRadius: BorderRadius.all(Radius.circular(3.r)),
                                  ),
                                  child: SvgPicture.asset('assets/images/notifications_icon.svg'),
                                ),
                              ),
                              SizedBox(
                                width: 20.w,
                              )
                            ],
                          ),
                          body: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: REdgeInsets.all(24),
                            child: Container(
                              //    height: Get.height,
                              child: Column(
                                children: [
                                  BalanceCard(controller: controller),
                                  SizedBox(
                                    height: 24.h,
                                  ),
                                  SizedBox(
                                    height: 200,
                                    child: Wrap(
                                      spacing: 12,
                                      runSpacing: 14,
                                      children: [ _card('assets/images/send_icon.svg', Strings.transfer, () async {
                                        showModalBottomSheet(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return Padding(
                                              padding: EdgeInsets.only(
                                                left: Dimensions.marginSizeHorizontal,
                                                right: Dimensions.marginSizeVertical,
                                              ),
                                              child: Column(
                                                mainAxisSize: mainMin,
                                                children: [
                                                  Container(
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
                                                  GridView.count(
                                                    padding: const EdgeInsets.only(),
                                                    physics: const NeverScrollableScrollPhysics(),
                                                    scrollDirection: Axis.vertical,
                                                    crossAxisCount: 4,
                                                    crossAxisSpacing: 4.0,
                                                    mainAxisSpacing: 10.0,
                                                    childAspectRatio: 0.8,
                                                    shrinkWrap: true,
                                                    children: [
                                                      //send
                                                      CategoriesWidget(
                                                        onTap: () async {
                                                          //
                                                          Navigator.pop(
                                                              context); //Remove bottomsheet
                                                          Get.toNamed(
                                                              Routes.moneyTransferScreen);
                                                        },
                                                        icon: Assets.icon.send,
                                                        text: "Internal Fund Transfer",
                                                      ),
                                                      // bank transfer
                                                      CategoriesWidget(
                                                        onTap: () async {
                                                          Navigator.pop(
                                                              context); //Remove bottomsheet
                                                          Get.toNamed(Routes.withdrawScreen);
                                                        },
                                                        icon: Assets.icon.transaction,
                                                        text: "Bank Transfer (₦)",
                                                      ),
                                                    ],
                                                  ),
                                                  verticalSpace(Dimensions.heightSize)
                                                ],
                                              ),
                                            );
                                          },
                                        );


                                      }),
                                        _card('assets/images/recieve_icon.svg', Strings.deposit, () {
                                          Get.toNamed(Routes.addMoneyScreen);
                                        }),
                                        _card('assets/images/withdraw_icon.svg', Strings.withdraw, () {
                                          Get.toNamed(Routes.withdrawScreen);
                                        }),
                                        _card('assets/images/bill_icon.svg', Strings.billPay, () {
                                          Get.toNamed(Routes.billPayScreen);
                                        }),
                                        _card('assets/images/chip_icon.svg', Strings.accounts, () {
                                          Get.toNamed(Routes.bankAccount);
                                        }),
                                        _card('assets/images/bill_icon.svg', Strings.exchange, () {
                                          Get.toNamed(Routes.moneyExchange);
                                        }),
                                        _card('assets/images/bill_icon.svg', Strings.airtime, () {
                                          Get.toNamed(Routes.mobileToUpScreen);
                                        }),

                                        _card('assets/images/internet_icon.svg', Strings.mobileData, () {
                                          Get.toNamed(Routes.billPayScreen);
                                        }),

                                      ],
                                    ),
                                  ),

                                  SizedBox(
                                    height: 24.h,
                                  ),
                                  _transactionWidget(context, controller),
                                ],
                              ),
                            ),
                          )
                      ) );
                });
          }
          return const Align(
              alignment: Alignment.center,
              child: CustomLoadingAPI());
        }
    );
  }
  _transactionWidget(BuildContext context, DashBoardController controller) {
    var data = controller.dashBoardModel.data.transactions;
    return SizedBox(
        height: 300,
        child: data.isEmpty
            ? NoDataWidget(
          title: Strings.noTransaction.tr,
        )
            : SizedBox(
          height: MediaQuery
              .of(context)
              .size
              .height,
          child: ListView.builder(
            //controller: scrollController,
            physics: const BouncingScrollPhysics(),
            itemCount: data.length,
            itemBuilder: (context, index) {
              return TransactionWidget(
                status: data[index].status ?? '',
                amount: data[index].requestAmount ?? '',
                payableAmount: data[index].payable ?? '',
                title: data[index].transactionType ?? '',
                dateText:
                DateFormat.d().format(
                    data[index].dateTime ?? DateTime.timestamp()),
                transaction: data[index].trx ?? '',
                monthText:
                DateFormat.MMM().format(
                    data[index].dateTime ?? DateTime.timestamp()),
              );
            },
            // ),
            // )
            //  ],
          ).customGlassWidget(),
        ));
  }
  _card(String icon, String title, Function()? onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 64.w,
            height: 64.h,
            padding: REdgeInsets.symmetric(vertical: 22.h),
            decoration: BoxDecoration(
                color: const Color(0xFF3A3A3A),
                borderRadius: BorderRadius.all(Radius.circular(6.r))),
            child: SvgPicture.asset(
              icon,
              width: 20.w,
              height: 20.h,
            ),
          ),
          SizedBox(
            height: 8.h,
          ),
          Text(
            languageController.getTranslation(title),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF767D88),
            ),
          )
        ],
      ),
    );
  }
}
