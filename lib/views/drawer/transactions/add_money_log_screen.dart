import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';

import '../../../backend/model/transaction_log/transaction_log_model.dart';
import '../../../backend/utils/custom_loading_api.dart';
import '../../../backend/utils/no_data_widget.dart';
import '../../../controller/drawer/transaction_controller.dart';
import '../../../language/english.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/size.dart';
import '../../../widgets/bottom_navbar/transaction_history_widget.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/expended_item_widget.dart';
import '../../../widgets/inputs/primary_input_filed.dart';

class AddMoneyLogScreen extends StatelessWidget {
  AddMoneyLogScreen({super.key, required this.controller});
  final TransactionController controller;

  final PdfReceiptService receiptService = PdfReceiptService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final data = controller.filteredAddMoney;
          return data.isNotEmpty
              ? ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSize * .3,
                    vertical: Dimensions.heightSize * 1.5,
                  ),
                  separatorBuilder: (_, index) => verticalSpace(4),
                  itemCount: data.length,
                  itemBuilder: (_, i) {
                    final transaction = data[i];
                    return _mainListWidget(transaction, context);
                  },
                )
              : Center(
                  child: Padding(
                    padding: EdgeInsets.all(Dimensions.paddingSize),
                    child: NoDataWidget(
                      title: Strings.noTransaction.tr,
                    ),
                  ),
                );
        }),
      ),
    );
  }

  _mainListWidget(AddMoney transaction, BuildContext context) {
    RxBool isExpansion = false.obs;
    return Column(
      children: [
        InkWell(
          onTap: () {
            isExpansion.value = !isExpansion.value;
            if (isExpansion.value) {
              controller.inputFieldControllers.clear();
              final metaData = transaction.dynamicInputs;
              if (metaData != null) {
                for (int item = 0; item < metaData.length; item++) {
                  var textEditingController = TextEditingController();
                  controller.inputFieldControllers.add(textEditingController);
                  // NOTE: controller.inputFields is not a property on TransactionController.
                  // This part of the code seems to have a bug or is incomplete.
                }
              }
            } else {
              controller.inputFieldControllers.clear();
            }
          },
          child: TransactionWidget(
            status: transaction.status ?? '',
            amount: transaction.requestAmount ?? '',
            payableAmount: transaction.payable ?? '',
            title: transaction.transactionType ?? '',
            dateText:
                DateFormat.d().format(DateTime.parse(transaction.dateTime ?? '')),
            transaction: transaction.trx ?? '',
            monthText:
                DateFormat.MMM().format(DateTime.parse(transaction.dateTime ?? '')),
          ),
        ),
        Obx(() => Visibility(
              visible: isExpansion.value,
              child: Container(
                margin: EdgeInsets.only(bottom: Dimensions.heightSize),
                padding: EdgeInsets.all(Dimensions.paddingSize * .6),
                decoration: BoxDecoration(
                  color: CustomColor.primaryLightColor.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(Dimensions.radius),
                ),
                child: Column(
                  children: [
                    ExpendedItemWidget(
                      title: Strings.transactionId.tr,
                      value: transaction.trx ?? '',
                    ),
                    ExpendedItemWidget(
                      title: Strings.exchangeRate.tr,
                      value: transaction.exchangeRate ?? '',
                      textWrap: true,
                    ),
                    ExpendedItemWidget(
                      title: Strings.feesAndCharges.tr,
                      value: transaction.totalCharge ?? '',
                    ),
                    ExpendedItemWidget(
                      title: Strings.currentBalance.tr,
                      value: transaction.currentBalance ?? '',
                    ),
                    ExpendedItemWidget(
                      title: Strings.timeAndDate.tr,
                      value: DateFormat('yyyy-MM-dd').format(DateTime.parse(transaction.dateTime ?? '')),
                    ),
                    PrimaryButton(
                        title: "Receipt",
                        onPressed: () async {
                          final receipt =
                              await receiptService.downloadTransReceipt(
                                status: transaction.status ?? '',
                                amount: transaction.requestAmount ?? '',
                                title:  transaction.transactionType ?? '',
                                transac: transaction.trx ?? '',
                                tme: DateTime.parse(transaction.dateTime ?? ''),
                                date: DateTime.parse(transaction.dateTime ?? ''),
                                remar:'',
                                charges: transaction.totalCharge ?? '',
                                recever: '', sender: '',
                                toen: '', number: '',  );
                          receiptService.saveReceipt(
                              'ZerthPay_${transaction.trx}', receipt);
                        }),
                    _tatumInputField(transaction, context),
                  ],
                ),
              ),
            ))
      ],
    );
  }

  _tatumInputField(AddMoney data, context) {
    return Visibility(
      visible: data.status == 'Waiting' && data.confirmUrl != null,
      child: Obx(
        () => Column(
          children: [
            verticalSpace(Dimensions.heightSize * 0.5),
            // Re-implementing the dynamic input fields
            if (data.dynamicInputs != null)
              ...data.dynamicInputs!.asMap().entries.map((entry) {
                int index = entry.key;
                var input = entry.value;
                // Ensure controller list is long enough before accessing
                if (controller.inputFieldControllers.length > index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: PrimaryInputWidget(
                      controller: controller.inputFieldControllers[index],
                      label: input.label,
                      hint: input.label,
                      isValidator: input.required,
                      isTrxHash: true,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(
                          int.parse(input.validation.max.toString()),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
            Obx(
              () => controller.isTatumConfirmLoading
                  ? const CustomLoadingAPI()
                  : PrimaryButton(
                      title: Strings.proceed.tr,
                      onPressed: () {
                        controller.tatumConfirmProcess(context, data);
                      },
                    ),
            ),
            verticalSpace(Dimensions.heightSize),
          ],
        ),
      ),
    );
  }
}
