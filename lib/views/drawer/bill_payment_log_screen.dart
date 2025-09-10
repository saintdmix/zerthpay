import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';

import '../../backend/utils/custom_loading_api.dart';
import '../../backend/utils/no_data_widget.dart';
import '../../controller/drawer/pay_bil_controller.dart';
import '../../language/english.dart';
import '../../widgets/appbar/appbar_widget.dart';
import '../../widgets/bottom_navbar/transaction_history_widget.dart';

class BillPaymentLogScreen extends StatelessWidget {
  BillPaymentLogScreen({super.key});

  final controller = Get.put(PayBillLogUpController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(
          text: Strings.billPaymentLog,
        ),
        body: Obx(() => controller.isLoading
            ? const CustomLoadingAPI()
            : _bodyWidget(context)),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return 
    controller.transactioData.data?.transactions?.billPay != null
        ? ListView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.marginSizeHorizontal * 0.9,
            ),
            physics: const BouncingScrollPhysics(),
            itemCount:
                controller.transactioData.data?.transactions?.billPay?.length ??
                    0,
            itemBuilder: (context, index) {
              var data =
                  controller.transactioData.data?.transactions?.billPay?[index];

              return TransactionWidget(
                amount: data?.requestAmount ?? "0",
                payableAmount: data?.payable ?? "0",
                title: data?.transactionType ?? "",
                dateText: data?.dateTime ?? "",
                transaction: data?.trx ?? "",
                monthText:
                    "${data?.dateTime ?? ""}/${data?.dateTime ?? ""}",
              );
            })
        : const NoDataWidget();
  }
}
