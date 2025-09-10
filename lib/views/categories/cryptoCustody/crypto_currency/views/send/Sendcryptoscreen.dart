import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/images.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';

class Sendcryptodetailscreen extends StatefulWidget {
  const Sendcryptodetailscreen({super.key});

  @override
  State<Sendcryptodetailscreen> createState() => _SendcryptodetailscreenState();
}

class _SendcryptodetailscreenState extends State<Sendcryptodetailscreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _recipientController = TextEditingController();
  late Map<String, dynamic> selectedCurrency;
  double availableBalance = 0.0;

  @override
  void initState() {
    super.initState();
    selectedCurrency = Get.arguments as Map<String, dynamic>;
    availableBalance = (selectedCurrency['amount'] ?? 0.0).toDouble();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _recipientController.dispose();
    super.dispose();
  }

  void _performTransfer() async {
    if (_amountController.text.isEmpty || _recipientController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    double amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) {
      Get.snackbar(
        'Error',
        'Please enter a valid amount',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (amount > availableBalance) {
      Get.snackbar(
        'Error',
        'Insufficient balance',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final cryptoProvider = Provider.of<CryptoProvider>(context, listen: false);
    String token = LocalStorages.getToken()!;

    final result = await cryptoProvider.performInternalTransfer(
      token: token,
      currency: selectedCurrency['symbol'],
      amount: _amountController.text.trim(),
      toSubPartnerId: _recipientController.text.trim(),
    );

    if (result != null) {
      Get.snackbar(
        'Success',
        'Transfer initiated successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      await cryptoProvider.refreshData(token, context);
      Get.back();
    } else {
      Get.snackbar(
        'Error',
        'Transfer failed. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: theme.colorScheme.onSurface),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Send ${selectedCurrency['symbol']}',
          style: theme.brightness == Brightness.dark
              ? CustomStyle.darkHeading2TextStyle
              : CustomStyle.lightHeading2TextStyle,
        ),
        centerTitle: true,
      ),
      body: Consumer<CryptoProvider>(
        builder: (context, cryptoProvider, child) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(w * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Recipient Section
                Text(
                  'Recipient ID',
                  style: theme.brightness == Brightness.dark
                      ? CustomStyle.darkHeading4TextStyle
                      : CustomStyle.lightHeading4TextStyle,
                ),
                SizedBox(height: h * 0.01),
                Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _recipientController,
                    style: TextStyle(color: theme.colorScheme.onSurface),
                    decoration: InputDecoration(
                      hintText: 'Enter recipient sub partner ID',
                      hintStyle: TextStyle(
                        color: theme.colorScheme.onSurface.withOpacity(0.5),
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(w * 0.04),
                      prefixIcon: Icon(Icons.person_outline_rounded,
                          color:
                              theme.colorScheme.onSurface.withOpacity(0.7)),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.03),

                // Crypto Selection
                Text(
                  'Crypto',
                  style: theme.brightness == Brightness.dark
                      ? CustomStyle.darkHeading4TextStyle
                      : CustomStyle.lightHeading4TextStyle,
                ),
                SizedBox(height: h * 0.01),
                Container(
                  padding: EdgeInsets.all(w * 0.04),
                  decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Container(
                        width: w * 0.1,
                        height: w * 0.1,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            selectedCurrency['symbol']?.substring(0, 1) ?? '?',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary,
                              fontSize: w * 0.05,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: w * 0.04),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              selectedCurrency['name'] ?? '',
                              style: theme.brightness == Brightness.dark
                                  ? CustomStyle.darkHeading3TextStyle
                                  : CustomStyle.lightHeading3TextStyle,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              selectedCurrency['symbol'] ?? '',
                              style: TextStyle(
                                color: theme.colorScheme.onSurface
                                    .withOpacity(0.6),
                                fontSize: w * 0.03,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.check_circle_rounded,
                        color: CustomColor.primaryLightColor,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: h * 0.03),

                // Amount Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Amount',
                      style: theme.brightness == Brightness.dark
                          ? CustomStyle.darkHeading4TextStyle
                          : CustomStyle.lightHeading4TextStyle,
                    ),
                    Text(
                      '${selectedCurrency['symbol']} bal: ${availableBalance.toStringAsFixed(4)}',
                      style: TextStyle(
                        color: theme.colorScheme.onSurface.withOpacity(0.7),
                        fontSize: w * 0.03,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h * 0.01),
                Container(
                  decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12)),
                  child: TextField(
                    controller: _amountController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontSize: w * 0.045,
                    ),
                    decoration: InputDecoration(
                      hintText: '0.00',
                      hintStyle: TextStyle(
                          color:
                              theme.colorScheme.onSurface.withOpacity(0.5)),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(w * 0.04),
                      prefixIcon: Icon(Icons.monetization_on_outlined,
                          color:
                              theme.colorScheme.onSurface.withOpacity(0.7)),
                      suffixIcon: IconButton(
                        icon: Text(
                          'MAX',
                          style: TextStyle(
                            color: CustomColor.primaryLightColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: () {
                          _amountController.text =
                              availableBalance.toStringAsFixed(4);
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.05),

                // Send Button
                SizedBox(
                  width: double.infinity,
                  height: h * 0.07,
                  child: ElevatedButton(
                    onPressed:
                        cryptoProvider.isLoading ? null : _performTransfer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CustomColor.primaryLightColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: cryptoProvider.isLoading
                        ? CircularProgressIndicator(
                            color: theme.colorScheme.onPrimary)
                        : Text(
                            'Send ${selectedCurrency['symbol']}',
                            style: TextStyle(
                              color: theme.colorScheme.onPrimary,
                              fontSize: w * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
