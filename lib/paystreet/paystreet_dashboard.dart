import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/backend/utils/no_data_widget.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/merchantlib/utils/dimensions.dart';
import 'package:qrpay/merchantlib/utils/size.dart';
import 'package:qrpay/widgets/admob/banner_ad_widget.dart';
import '../../widgets/bottom_navbar/transaction_history_widget.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/bottom_navbar/categorie_widget.dart';
import 'package:qrpay/widgets/others/custom_glass/custom_glass_widget.dart';

import 'package:qrpay/controller/navbar/dashboard_controller.dart';

import '../backend/model/bottom_navbar_model/dashboard_model.dart';
import '../merchantlib/utils/strings.dart';

class PaystreetDashboard extends StatelessWidget {
  final controller = Get.put(DashBoardController());

  PaystreetDashboard({super.key});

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
                        mobileScaffold: Scaffold(
                          backgroundColor: const Color(0xff000000),
                          body: SingleChildScrollView(
                            child: SizedBox(
                              child: Stack(
                                  children: [
                                    _appBarWidget(context),
                                    _bodyWidget(context, controller),


                                  ]),
                            ),
                          ),
                        ));
                  }
              );
            }
            return const Align(
                alignment: Alignment.center,
                child: CustomLoadingAPI());
          }
      );
    }

    _bodyWidget(BuildContext context, DashBoardController controller) {
      return Container(
        height: 900,
        decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.97),
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30))),
        padding: const EdgeInsets.symmetric(horizontal: 16,),
        margin: const EdgeInsets.only(top: 130),
        child: Column(
          children: [
            const SizedBox(
              height: 24,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell( //walletsScreen
                  onTap: () => Get.toNamed(Routes.walletsScreen),
                  //walletsScreen
                  child: Container(
                    height: 40,
                    width: 121,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color(0xff030319).withOpacity(0.1)),
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white54,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'My Accounts',
                          style: TextStyle(
                              fontFamily: 'DM Sans',
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.black),
                        ),
                        Image.asset(
                          'assets/hpcon/Vector.png',
                          width: 11,
                          height: 7,
                        )
                      ],
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          controller.obscure ? "**********" : '₦ ${controller
                              .walletController.walletsInfoModel.data
                              ?.userWallets.first.balance.toDouble()} ',
                          style: const TextStyle(
                              fontFamily: 'DM Sans',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff030319)),
                        ),
                        InkWell(
                            onTap: () {
                              controller.setObscure();
                            },
                            child: const Icon(Icons.remove_red_eye_outlined)),
                      ],
                    ),
                    const Text(
                      'Your available balance',
                      style: TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff8f92a1)),
                    ),
                  ],
                ),
              ],
            ),
            _categoryGridWidget(context, controller),
            const SizedBox(
              height: 6,
            ),
            const Flexible(child: BannerAdWidget()),
            const SizedBox(
              height: 24,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Transactions',
                  style: TextStyle(
                      fontFamily: 'DM Sans',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff030319)),
                ),
                InkWell(
                  onTap: () {
                    Get.toNamed(Routes.transactionLogScreen);
                  },
                  child: const Text(
                    'See More',
                    style: TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff3629B7)),
                  ),)
              ],
            ),
            _transactionWidget(context, controller),
          ],
        ),
      );
    }

    _appBarWidget(BuildContext context) {
      return SizedBox(
        height: 170,
        // padding: EdgeInsets.only(left: 16, right: 16, top: 40),
        // color: Color(0xff3629B7),
        child: Stack(
          children: [
            Image.asset(
              'assets/images/paystreet-home-landscape.png',
              fit: BoxFit.fill,
              width: 360,
              height: 159.08,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 40),
              child: Row(
                //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  controller.dashBoardModel.data.user.image == '' ?
                  Image.asset(
                    'assets/logo/app_launcher.jpeg',
                    width: 39.08,
                    height: 39.08,
                  ) : CircleAvatar(
                    radius: 20,
                    child: Image.network(
                      controller.dashBoardModel.data.user.userImage,
                      width: 39.08,
                      height: 39.08,
                    ),
                  ),
                  const SizedBox(width: 6,),
                  Text(
                    'Hi, ${controller.dashBoardModel.data.user.fullname}',
                    style: const TextStyle(
                      fontFamily: 'DM Sans',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () => Get.toNamed(Routes.notificationScreen),
                    child: Image.asset(
                      "assets/pcicon/Group.png",
                      width: 24,
                      height: 24,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    }

    _categoryGridWidget(BuildContext context, DashBoardController controller) {
      return SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 24,
            ),
            SizedBox(
              height: 330,
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 36,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  categoryItem('Transfer', 'assets/pcicon/sync-devices 1.png',
                          () async {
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
                  categoryItem('Withdraw', 'assets/pcicon/credit-card-in 1.png',
                          () => Get.toNamed(Routes.withdrawScreen)),
                  categoryItem(
                      'Bank Accounts', 'assets/pcicon/credit-card 2.png',
                          () => Get.toNamed(Routes.bankAccount)),
                  categoryItem(
                      'Airtime TopUp', 'assets/pcicon/mobile-banking 2.png',
                          () => Get.toNamed(Routes.mobileToUpScreen)),
                  categoryItem('Internet Data', 'assets/pcicon/Vector.png',
                          () => Get.toNamed(Routes.billPayScreen)),
                  categoryItem('Electricity Bills', 'assets/pcicon/Vector1.png',
                          () => Get.toNamed(Routes.billPayScreen)),
                  categoryItem('Deposit', 'assets/pcicon/wallet.png',
                          () => Get.toNamed(Routes.addMoneyScreen)),
                  categoryItem(
                      'Bill Payment', 'assets/pcicon/receipt-list-43 1.png',
                          () => Get.toNamed(Routes.billPayScreen)),
                  categoryItem('More', 'assets/hpcon/Icon (7).png',
                          () async {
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
                                      children: List.generate(
                                        controller.categoriesData.length - 7,
                                            (index) {
                                          final adjustedIndex = index + 7;
                                          return CategoriesWidget(
                                            onTap: controller
                                                .categoriesData[adjustedIndex]
                                                .onTap,
                                            icon: controller
                                                .categoriesData[adjustedIndex]
                                                .icon,
                                            text: controller
                                                .categoriesData[adjustedIndex]
                                                .text,
                                          );
                                        },
                                      ),
                                    ),
                                    verticalSpace(Dimensions.heightSize)
                                  ],
                                ),
                              );
                            });
                      })
                ],
              ),
            )
          ],
        ),
      );
    }

    InkWell categoryItem(String category, String image, Function onTap) {
      return InkWell(
        onTap: () => onTap(),
        child: Container(
          height: 80,
          width: 80,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16), color: Colors.white),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                image,
                width: 22.4,
                height: 22.4,
              ),
              Text(
                category,
                style: const TextStyle(
                    fontFamily: 'DM Sans',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff979797)),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    _transactionWidget(BuildContext context, DashBoardController controller) {
      var data = controller.dashBoardModel.data.transactions;
      return SizedBox(
        // height: 200,
          child: data.isEmpty
              ? SizedBox(
            height: 200,
            child: NoDataWidget(
              title: Strings.noTransaction.tr,
            ),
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
}