import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/backend/model/bottom_navbar_model/dashboard_model.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/widgets/admob/banner_ad_widget.dart';
import 'package:qrpay/agentlib/custom_assets/assets.gen.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/ngn_bank_transfer/account_transfer_screen.dart';
import 'package:qrpay/backend/utils/no_data_widget.dart';
import 'package:qrpay/controller/navbar/dashboard_controller.dart';
import 'package:qrpay/holypay/controller/dashboard_controller.dart';
import 'package:qrpay/merchantlib/utils/custom_style.dart';
import 'package:qrpay/merchantlib/utils/dimensions.dart';
import 'package:qrpay/merchantlib/utils/size.dart';
import '../../widgets/bottom_navbar/transaction_history_widget.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/bottom_navbar/categorie_widget.dart';
import 'package:qrpay/widgets/others/custom_glass/custom_glass_widget.dart';

import '../merchantlib/utils/strings.dart';

class HolypayDashboard extends StatelessWidget {
  final controller = Get.put(DashBoardController());

  HolypayDashboard({super.key});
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
                    builder: (controller) =>
                      ResponsiveLayout(
                          mobileScaffold: Scaffold(
                            body: Container(
                              color: Colors.white54,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 24),
                              child: ListView(
                                  children: [
                                    _appBarWidget(context),
                                    const SizedBox(height: 24,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment
                                              .start,
                                          children: [
                                            Text('Hello ${controller.dashBoardModel.data.user.fullname},',
                                              style: const TextStyle(
                                                  fontFamily: 'DM Sans',
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w700,
                                                  color: Color(0xff030319)
                                              ),),
                                            const Text('Your available balance',
                                              style: TextStyle(
                                                  fontFamily: 'DM Sans',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color(0xff8f92a1)
                                              ),),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            InkWell(
                                                onTap: () {
                                                  controller.setObscure();
                                                },
                                                child: const Icon(Icons
                                                    .remove_red_eye_outlined)),
                                            Text(controller.obscure
                                                ? "*****"
                                                : ' ₦'
                                                ' ${controller.walletController.walletsInfoModel.data?.userWallets.first.balance.toDouble()}',
                                              style: const TextStyle(
                                                  fontFamily: 'DM Sans',
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w700,
                                                  color: Color(0xff030319)
                                              ),),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 24,),
                                    Container(
                                      height: 84.h,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              16),
                                          color: const Color(0xff4cd080)
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .spaceEvenly,
                                        crossAxisAlignment: CrossAxisAlignment
                                            .center,
                                        children: [
                                          actionItem(
                                              'Transfer',
                                              "assets/hpcon/Icon.png",
                                                  () async {
                                                showModalBottomSheet(
                                                  context: context,
                                                  builder: (
                                                      BuildContext context) {
                                                    return Padding(
                                                      padding: EdgeInsets.only(
                                                        left: Dimensions
                                                            .marginSizeHorizontal,
                                                        right: Dimensions
                                                            .marginSizeVertical,
                                                      ),
                                                      child: Column(
                                                        mainAxisSize: mainMin,
                                                        children: [
                                                          Container(
                                                            width: Dimensions
                                                                .widthSize *
                                                                4.5,
                                                            height: Dimensions
                                                                .heightSize *
                                                                0.55,
                                                            margin: EdgeInsets
                                                                .only(
                                                              top: Dimensions
                                                                  .heightSize,
                                                              bottom: Dimensions
                                                                  .heightSize *
                                                                  1.5,
                                                            ),
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius
                                                                  .circular(
                                                                Dimensions
                                                                    .radius,
                                                              ),
                                                              color: Colors.grey
                                                                  .shade400,
                                                            ),
                                                          ),
                                                          GridView.count(
                                                            padding: const EdgeInsets
                                                                .only(),
                                                            physics: const NeverScrollableScrollPhysics(),
                                                            scrollDirection: Axis
                                                                .vertical,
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
                                                                      Routes
                                                                          .moneyTransferScreen);
                                                                },
                                                                icon: Assets
                                                                    .icon.send,
                                                                text: "Send Money",
                                                              ),
                                                              // bank transfer
                                                              CategoriesWidget(
                                                                onTap: () async {
                                                                  Navigator.pop(
                                                                      context); //Remove bottomsheet
                                                                  Get.toNamed(Routes.withdrawScreen);
                                                                },
                                                                icon: Assets
                                                                    .icon
                                                                    .transaction,
                                                                text: "Bank Transfer",
                                                              ),
                                                            ],
                                                          ),
                                                          verticalSpace(
                                                              Dimensions
                                                                  .heightSize)
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                );
                                              }
                                          ),
                                          actionItem(
                                              'Deposit',
                                              'assets/hpcon/Icon (1).png',
                                                  () =>
                                                  Get.toNamed(
                                                      Routes.addMoneyScreen)
                                          ),
                                          actionItem(
                                              'History',
                                              'assets/hpcon/Icon (9).png',
                                                  () {
                                                Get.toNamed(Routes.transactionHistoryScreen);
                                              }
                                          ),
                                          actionItem(
                                              'Referrals',
                                              'assets/hpcon/Icon (9).png',
                                                  () {
                                                Get.toNamed(Routes.referAndEarnScreen);
                                              }
                                          ),
                                        ],
                                      ),

                                    ),
                                    _categoryGridWidget(context, controller),
                                    const BannerAdWidget(),
                                    const SizedBox(height: 24,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        const Text('Recent Transactions',
                                          style: TextStyle(
                                              fontFamily: 'DM Sans',
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xff030319)
                                          ),),
                                        InkWell(
                                          onTap: () {
                                            Get.toNamed(
                                                Routes.transactionLogScreen);
                                          },
                                          child: const Text('See More',
                                            style: TextStyle(
                                                fontFamily: 'DM Sans',
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xff4CD080)
                                            ),),)
                                      ],
                                    ),
                                    _transactionWidget(context, controller),
                                  ]


                              ),
                            ),

                          ))
                );
              }
              return const Align(
                  alignment: Alignment.center,
                  child: CustomLoadingAPI());
            }
        );
  }

  InkWell actionItem(String title, String image, Function action) {
    return InkWell(
      onTap: () => action(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, width: 32, height: 32,),
          Text(title,
            style: const TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white
            ),)
        ],
      ),
    );
  }

  _appBarWidget(BuildContext context) {
    return
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset('assets/hpcon/3-trans 1.png', width: 94, height: 24),
          InkWell(
            onTap: () => Get.toNamed(Routes.walletsScreen),
              child: Container(
                height: 40,
                width: 107,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xff030319).withOpacity(0.1)),
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('My Wallets',
                      style: TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black
                      ),),
                    Image.asset('assets/hpcon/Vector.png', width: 11, height: 7,)
                  ],
                ),
              ),
            ),
        ],
      );
  }

  _categoryGridWidget(BuildContext context, DashBoardController controller) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24,),
          const Text('Bill Payment',
            style: TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xff030319)
            ),
            textAlign: TextAlign.start,),
          const SizedBox(height: 16),
          SizedBox(
            height: 190,
            child: GridView.count(
              crossAxisCount: 4,
              children: [
                categoryItem('Electricity', 'assets/hpcon/Icon (2).png',() => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Data', 'assets/hpcon/Icon (0).png',() => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Exchange', 'assets/hpcon/Icon (10).png',() => Get.toNamed(Routes.moneyExchange)),
              //  categoryItem('Gift Cards', 'assets/hpcon/Icon (3).png',() => Get.toNamed(Routes.giftCardScreen)),
                categoryItem('My Bank', 'assets/hpcon/bank.png',() async {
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
                                CategoriesWidget(
                                  onTap: () async {
                                    Navigator.pop(context); //Remove bottomsheet
                                    Get.toNamed(Routes.bankAccount);
                                  },
                                  icon: Assets.icon.virtualCard,
                                  text: "Naira Bank Account",
                                ),
                                CategoriesWidget(
                                  onTap: () async {
                                    Navigator.pop(context); //Remove bottomsheet
                                    Get.toNamed(Routes.bankAccount);
                                  },
                                  icon: Assets.icon.fund,
                                  text: "Dollar Bank Account",
                                ),
                                CategoriesWidget(
                                  onTap: () async {
                                    Navigator.pop(context); //Remove bottomsheet
                                    // Fetch data from api
                                    controller.categoriesData[6].onTap.call();
                                  },
                                  icon: Assets.icon.virtualCard,
                                  text: "Naira Card",
                                ),
                                CategoriesWidget(
                                  onTap: () async {
                                    Navigator.pop(context); //Remove bottomsheet
                                    // Fetch dollar card data from api
                                    controller.categoriesData[6].onTap.call();
                                  },
                                  icon: Assets.icon.fund,
                                  text: "Dollar Card",
                                ),
                              ],
                            ),
                            verticalSpace(Dimensions.heightSize)
                          ],
                        ),
                      );
                    },
                  );
                },),
                categoryItem('Withdraw', 'assets/hpcon/Icon (4).png',() => Get.toNamed(Routes.withdrawScreen)),
                categoryItem('Airtime', 'assets/hpcon/Icon (5).png',() => Get.toNamed(Routes.mobileToUpScreen)),
                categoryItem('Bill Pay', 'assets/hpcon/Icon (6).png', () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('More', 'assets/hpcon/Icon (7).png',() async { showModalBottomSheet(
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
              children: List.generate(
                controller.categoriesData.length - 7,
                    (index) {
                  final adjustedIndex = index + 7;
                  return CategoriesWidget(
                    onTap: controller
                        .categoriesData[adjustedIndex].onTap,
                    icon: controller
                        .categoriesData[adjustedIndex].icon,
                    text: controller
                        .categoriesData[adjustedIndex].text,
                  );
                },
              ),
            ),
            verticalSpace(Dimensions.heightSize)
          ],
        ),
      );
    });
                }),

              ],),
          )
        ],
      ),
    );
  }

  InkWell categoryItem(String category, String image, Function onTap ) {
    return InkWell(
      onTap: () => onTap(),
      child: Column(
        children: [
          Container(
            height: 54,
            width: 54,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color(0xfff6fafd)
            ),
            child: Image.asset(image, width: 24, height: 24,),
          ),
          Text(category,
            style: const TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xff030319)
            ),),
        ],
      ),
    );
  }

  _transactionWidget(BuildContext context, DashBoardController controller) {
    var data = controller.dashBoardModel.data.transactions;

    return SizedBox(
      height: 200,
      child: data.isEmpty
          ? NoDataWidget(
        title: Strings.noTransaction.tr,
      )
          :
      SizedBox(
        height: MediaQuery.of(context).size.height,
        child: ListView.builder(
          //controller: scrollController,
          physics: const BouncingScrollPhysics(),
          itemCount: data.length,
          itemBuilder: (context, index) {
            return TransactionWidget(
              status: data[index].status ?? '',
              amount: data[index].requestAmount ?? '',
              payableAmount: data[index].payable ?? '',
              title: data[index].transactionType?? '',
              dateText:
              DateFormat.d().format(data[index].dateTime ?? DateTime.timestamp()),
              transaction: data[index].trx ?? '',
              monthText:
              DateFormat.MMM().format(data[index].dateTime ?? DateTime.timestamp()),
            );
          },
          // ),
          // )
          //  ],
        ).customGlassWidget(),
      ),
    );
  }
}