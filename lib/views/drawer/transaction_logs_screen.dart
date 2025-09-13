import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/views/drawer/transactions/bank_transfer_log_screen.dart';
import 'package:qrpay/views/drawer/transactions/chec_out_log_screen.dart';
import 'package:qrpay/views/drawer/transactions/moble_data_log_screen.dart';
import 'package:qrpay/views/drawer/transactions/money_n_log_screen.dart';
import 'package:qrpay/views/drawer/transactions/vrtual_account_log_screen.dart';

import '../../backend/utils/custom_loading_api.dart';
import '../../controller/drawer/transaction_controller.dart';
import '../../language/english.dart';
import '../../language/language_controller.dart';
import '../../utils/custom_color.dart';
import '../../utils/custom_style.dart';
import '../../utils/dimensions.dart';
import '../../utils/responsive_layout.dart';
import '../../widgets/appbar/transaction_appbar.dart';
import 'transactions/add_money_log_screen.dart';
import 'transactions/add_sub_balance_log_screen.dart';
import 'transactions/agent_moneyout_transaction.dart';
import 'transactions/bill_pay_log_screen.dart';
import 'transactions/exchange_money_log_screen.dart';
import 'transactions/make_payment_log_screen.dart';
import 'transactions/merchant_payment_log_screen.dart';
import 'transactions/mobile_top_up_log_screen.dart';
import 'transactions/pay_link_log_screen.dart';
import 'transactions/pay_user_pay_link_screen.dart';
import 'transactions/remittance_log_screen.dart';
import 'transactions/send_money_log_screen.dart';
import 'transactions/virtual_card_log_screen.dart';
import 'transactions/withdraw_log_screen.dart';

class TransactionLogScreen extends StatefulWidget {
  const TransactionLogScreen({super.key});

  @override
  State<TransactionLogScreen> createState() => _TransactionLogScreenState();
}

class _TransactionLogScreenState extends State<TransactionLogScreen>
    with TickerProviderStateMixin {
  final controller = Get.put(TransactionController());
  final searchController = TextEditingController();
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabItems.length, vsync: this);
    _tabController.addListener(() {
      // Rebuild to update the selected tab style
      if (mounted) {
        setState(() {});
      }
    });
    // Add listener to update the controller's search query
    searchController.addListener(() {
      controller.onSearch(searchController.text);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: TransactionAppBarWidget(
          text: Strings.transactionLog,
          onTapLeading: () => Get.back(),
        ),
        body: Obx(
          () => controller.isLoading.value
              ? const CustomLoadingAPI()
              : _buildBody(context),
        ),
      ),
    );
  }

  Widget _textWidget(String text, {required bool isSelected}) {
    final languageController = Get.find<LanguageController>();
    return Obx(
      () => Text(
        languageController.getTranslation(text),
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: (isSelected
                ? CustomStyle.lightHeading4TextStyle
                : CustomStyle.lightHeading4TextStyle.copyWith(
                    color: CustomColor.primaryLightTextColor,
                  ))
            .copyWith(
          fontSize: Dimensions.headingTextSize6,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        _buildSearchWidget(context),
        _buildTabGrid(context),
        Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(
                horizontal: Dimensions.marginSizeHorizontal * 0.5),
            child: TabBarView(
              controller: _tabController,
              physics: const BouncingScrollPhysics(),
              children: _tabScreens,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * 0.8,
        vertical: Dimensions.paddingSize * 0.5,
      ),
      child: TextFormField(
        controller: searchController,
        style: CustomStyle.lightHeading4TextStyle
            .copyWith(color: CustomColor.primaryLightTextColor),
        decoration: InputDecoration(
          hintText: 'Search by ID, amount, etc...',
          hintStyle: CustomStyle.lightHeading4TextStyle.copyWith(
              color: CustomColor.primaryLightTextColor.withOpacity(0.4)),
          prefixIcon: Icon(
            Icons.search,
            color: CustomColor.primaryLightTextColor.withOpacity(0.5),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Dimensions.radius * 2),
            borderSide: BorderSide(
              color: CustomColor.primaryLightTextColor.withOpacity(0.2),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Dimensions.radius * 2),
            borderSide: BorderSide(
              color: CustomColor.primaryLightTextColor.withOpacity(0.2),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Dimensions.radius * 2),
            borderSide: BorderSide(
              color: CustomColor.primaryLightColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabGrid(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * 0.5,
        vertical: Dimensions.paddingSize * 0.7,
      ),
      child: GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: Dimensions.widthSize * 0.7,
          mainAxisSpacing: Dimensions.heightSize * 0.7,
          childAspectRatio: 1.8,
        ),
        itemCount: _tabItems.length,
        itemBuilder: (context, index) {
          final isSelected = _tabController.index == index;
          return GestureDetector(
            onTap: () {
              _tabController.animateTo(index);
            },
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isSelected
                    ? CustomColor.primaryLightColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(Dimensions.radius * 1),
                border: Border.all(
                  color: isSelected
                      ? CustomColor.primaryLightColor
                      : CustomColor.primaryLightTextColor.withOpacity(0.2),
                ),
              ),
              child: _textWidget(
                _tabItems[index],
                isSelected: isSelected,
              ),
            ),
          );
        },
      ),
    );
  }

  // Storing tab titles in a list for easier management
  final List<String> _tabItems = [
    Strings.addMoneyLog,
    Strings.checkOutLog,
    Strings.withdrawLog,
    Strings.sendMoneyLog,
    Strings.exchangeMoney,
    Strings.virtualAccountLog,
    Strings.moneyInLog,
    Strings.bankDeposit,
    Strings.billPayLog,
    Strings.mobileTopUpLog,
    Strings.mobileData,
    Strings.virtualCardLog,
    Strings.remittanceLog,
    Strings.merchantPaymentLog,
    Strings.makePaymentLog,
    Strings.agentMoneyOut,
    Strings.payLink,
    Strings.payUserPayLink,
    Strings.addSubBalanceLog,
  ];

  // Storing TabBarView children in a list
  List<Widget> get _tabScreens => [
        AddMoneyLogScreen(controller: controller),
        CheckOutLogScreen(controller: controller),
        WithdrawLogScreen(controller: controller),
        SendMoneyLogScreen(controller: controller),
        ExchangeMoneyLogScreen(controller: controller),
        VirtualAccountLogScreen(controller: controller),
        MoneyInLogScreen(controller: controller),
        BankTransferLogScreen(controller: controller),
        BillPayLogScreen(controller: controller),
        MobileTopUpLogScreen(controller: controller),
        MobileDataPayLogScreen(controller: controller),
        VirtualCardLogScreen(controller: controller),
        RemittanceLogScreen(controller: controller),
        MerchantPaymentLogScreen(controller: controller),
        MakePaymentLogScreen(controller: controller),
        AgentTransactionLogScreen(controller: controller),
        PayLinkLogScreen(controller: controller),
        PayUserPayLinkScreen(controller: controller),
        AddSubBalanceLogScreen(controller: controller),
      ];
}
