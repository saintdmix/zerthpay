

// crypto_deposit_screen.dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/utils/custom_style.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositScreen.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this import
class CryptoDepositScreen extends StatefulWidget {
  final CryptoCurrency currency;
  final MinimumAmountData minimumAmount;

  const CryptoDepositScreen({
    super.key,
    required this.currency,
    required this.minimumAmount,
  });

  @override
  _CryptoDepositScreenState createState() => _CryptoDepositScreenState();
}

class _CryptoDepositScreenState extends State<CryptoDepositScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  String _selectedWalletCurrency = 'NGN';
  
  final List<String> _walletCurrencies = ['NGN', 'USD', 'EUR', 'GBP'];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _showErrorDialog('Unable to open payment page. Please try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDarkMode 
            ? CustomColor.primaryDarkColor 
            : CustomColor.primaryLightColor,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, 
              color: isDarkMode 
                  ? CustomColor.whiteColor 
                  : CustomColor.blackColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Deposit ${widget.currency.name}',
          style: isDarkMode
              ? CustomStyle.darkHeading3TextStyle
              : CustomStyle.lightHeading3TextStyle,
        ),
        centerTitle: true,
      ),
      body: Container(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Currency Info Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? CustomColor.primaryDarkColor.withOpacity(0.5)
                        : CustomColor.primaryLightColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: theme.primaryColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: theme.primaryColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Image.network(
                            widget.currency.image,
                            height: 20,
                            width: 20,
                          ),
                        ),
                      ),
                      SizedBox(width: Dimensions.widthSize * 1.5),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.currency.name,
                              style: isDarkMode
                                  ? CustomStyle.darkHeading3TextStyle
                                  : CustomStyle.lightHeading3TextStyle,
                            ),
                            SizedBox(height: Dimensions.heightSize * 0.5),
                            Text(
                              'Min: ${widget.minimumAmount.minAmount.toStringAsFixed(8)} ${widget.currency.symbol}',
                              style: isDarkMode
                                  ? CustomStyle.darkHeading4TextStyle
                                  : CustomStyle.lightHeading4TextStyle,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: Dimensions.heightSize * 3),

                // Wallet Currency Selection
                Text(
                  'Wallet Currency',
                  style: isDarkMode
                  ? CustomStyle.darkHeading4TextStyle
                      : CustomStyle.lightHeading4TextStyle,
                ),
                SizedBox(height: Dimensions.heightSize),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? CustomColor.primaryDarkColor.withOpacity(0.3)
                        : CustomColor.primaryLightColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: theme.primaryColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedWalletCurrency,
                      isExpanded: true,
                      dropdownColor: isDarkMode
                          ? CustomColor.primaryDarkColor
                          : CustomColor.primaryLightColor,
                      style: isDarkMode
                          ? CustomStyle.darkHeading5TextStyle
                          : CustomStyle.lightHeading5TextStyle,
                      icon: Icon(
                        Icons.arrow_drop_down,
                        color: isDarkMode
                            ? CustomColor.whiteColor
                            : CustomColor.blackColor,
                      ),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedWalletCurrency = newValue!;
                        });
                      },
                      items: _walletCurrencies.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                SizedBox(height: Dimensions.heightSize * 2),

                // Amount Input
                Text(
                  'Amount (${widget.currency.symbol})',
                  style: isDarkMode
                       ? CustomStyle.darkHeading4TextStyle
                      : CustomStyle.lightHeading4TextStyle,
                ),
                SizedBox(height: Dimensions.heightSize),
                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,8}')),
                  ],
                  style: isDarkMode
                      ? CustomStyle.darkHeading5TextStyle
                      : CustomStyle.lightHeading5TextStyle,
                  decoration: InputDecoration(
                    hintText: 'Enter amount',
                    hintStyle: isDarkMode
                        ? CustomStyle.darkHeading4TextStyle
                        : CustomStyle.lightHeading4TextStyle,
                    filled: true,
                    fillColor: isDarkMode
                        ? CustomColor.primaryDarkColor.withOpacity(0.3)
                        : CustomColor.primaryLightColor.withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: theme.primaryColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: theme.primaryColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: theme.primaryColor,
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: const BorderSide(
                        color: CustomColor.yellowColor,
                        width: 1,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: const BorderSide(
                        color: CustomColor.yellowColor,
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        Icons.clear,
                        color: isDarkMode
                            ? CustomColor.whiteColor.withOpacity(0.7)
                            : CustomColor.blackColor.withOpacity(0.7),
                      ),
                      onPressed: () {
                        _amountController.clear();
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter an amount';
                    }
                    final amount = double.tryParse(value);
                    if (amount == null) {
                      return 'Please enter a valid amount';
                    }
                    if (amount < widget.minimumAmount.minAmount) {
                      return 'Amount must be at least ${widget.minimumAmount.minAmount.toStringAsFixed(8)} ${widget.currency.symbol}';
                    }
                    return null;
                  },
                ),

                SizedBox(height: Dimensions.heightSize),

                // Quick Amount Buttons
                Row(
                  children: [
                    _buildQuickAmountButton('Min', widget.minimumAmount.minAmount, isDarkMode),
                    SizedBox(width: Dimensions.widthSize),
                    _buildQuickAmountButton('0.01', 0.01, isDarkMode),
                    SizedBox(width: Dimensions.widthSize),
                    _buildQuickAmountButton('0.1', 0.1, isDarkMode),
                    SizedBox(width: Dimensions.widthSize),
                    _buildQuickAmountButton('1.0', 1.0, isDarkMode),
                  ],
                ),

                SizedBox(height: Dimensions.heightSize * 3),

                // Important Information Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
                  decoration: BoxDecoration(
                    color: CustomColor.yellowColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: CustomColor.yellowColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: CustomColor.yellowColor,
                            size: 20,
                          ),
                          SizedBox(width: Dimensions.widthSize),
                          Text(
                            'Important Information',
                            style: CustomStyle.yellowTextStyle,
                          ),
                        ],
                      ),
                      SizedBox(height: Dimensions.heightSize),
                      Text(
                        '• Minimum deposit: ${widget.minimumAmount.minAmount.toStringAsFixed(8)} ${widget.currency.symbol}\n'
                        '• Network fees may apply\n'
                        '• Deposits typically take 10-30 minutes to confirm\n'
                        '• Double-check all details before confirming',
                        style: isDarkMode
                            ? CustomStyle.darkHeading4TextStyle
                            : CustomStyle.lightHeading4TextStyle,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: Dimensions.heightSize * 4),

                // Submit Button
                Consumer<CryptoDepositProvider>(
                  builder: (context, provider, child) {
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: provider.isLoading ? null : _submitDeposit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primaryColor,
                          disabledBackgroundColor: theme.primaryColor.withOpacity(0.5),
                          padding: EdgeInsets.symmetric(
                            vertical: Dimensions.paddingSize * 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Dimensions.radius),
                          ),
                        ),
                        child: provider.isLoading
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: isDarkMode
                                          ? CustomColor.whiteColor
                                          : CustomColor.blackColor,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  SizedBox(width: Dimensions.widthSize),
                                  Text(
                                    'Processing...',
                                    style: TextStyle(
                                      color: isDarkMode
                                          ? CustomColor.whiteColor
                                          : CustomColor.blackColor,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                'Confirm Deposit',
                                style: TextStyle(
                                  color: isDarkMode
                                      ? CustomColor.whiteColor
                                      : CustomColor.blackColor,
                                ),
                              ),
                      ),
                    );
                  },
                ),

                SizedBox(height: Dimensions.heightSize * 2),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAmountButton(String label, double amount, bool isDarkMode) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _amountController.text = amount.toStringAsFixed(8);
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: Dimensions.paddingSize * 0.8,
          ),
          decoration: BoxDecoration(
            color: isDarkMode
                ? CustomColor.primaryDarkColor.withOpacity(0.3)
                : CustomColor.primaryLightColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
            border: Border.all(
              color: Theme.of(context).primaryColor.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Text(
            label,
            style: isDarkMode
                ? CustomStyle.darkHeading5TextStyle
                : CustomStyle.lightHeading5TextStyle,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  void _submitDeposit() async {
    if (_formKey.currentState!.validate()) {
      final amount = double.parse(_amountController.text);
      final isDarkMode = Theme.of(context).brightness == Brightness.dark;
      
      final confirm = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: isDarkMode
                ? CustomColor.primaryDarkColor
                : CustomColor.primaryLightColor,
            title: Text(
              'Confirm Deposit',
              style: isDarkMode
                  ? CustomStyle.darkHeading3TextStyle
                  : CustomStyle.lightHeading3TextStyle,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Please confirm your deposit details:',
                  style: isDarkMode
                      ? CustomStyle.darkHeading4TextStyle
                      : CustomStyle.lightHeading4TextStyle,
                ),
                SizedBox(height: Dimensions.heightSize),
                _buildConfirmationRow('Currency:', widget.currency.name, isDarkMode),
                _buildConfirmationRow('Amount:', '${amount.toStringAsFixed(3)} ${widget.currency.symbol}', isDarkMode),
                _buildConfirmationRow('Wallet Currency:', _selectedWalletCurrency, isDarkMode),
                SizedBox(height: Dimensions.heightSize),
                Text(
                  'This action cannot be undone.',
                  style: CustomStyle.yellowTextStyle,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  'Cancel',
                  style: isDarkMode
                      ? CustomStyle.darkHeading5TextStyle
                      : CustomStyle.lightHeading5TextStyle,
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                ),
                child: Text(
                  'Confirm',
                  style: TextStyle(
                    color: isDarkMode
                        ? CustomColor.whiteColor
                        : CustomColor.blackColor,
                  ),
                ),
              ),
            ],
          );
        },
      );

      if (confirm == true) {
        final checkoutUrl = await context.read<CryptoDepositProvider>().submitDeposit(
          walletCurrency: _selectedWalletCurrency,
          assets: widget.currency.id,
          amount: amount,
        );

        if (checkoutUrl != null && checkoutUrl.isNotEmpty) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return AlertDialog(
                backgroundColor: isDarkMode
                    ? CustomColor.primaryDarkColor
                    : CustomColor.primaryLightColor,
                title: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 30,
                    ),
                    SizedBox(width: Dimensions.widthSize),
                    Text(
                      'Success!',
                      style: isDarkMode
                          ? CustomStyle.darkHeading3TextStyle
                          : CustomStyle.lightHeading3TextStyle,
                    ),
                  ],
                ),
                content: Text(
                  'Your deposit request has been created successfully. You will be redirected to the payment page.',
                  style: isDarkMode
                      ? CustomStyle.darkHeading4TextStyle
                      : CustomStyle.lightHeading4TextStyle,
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () async {
                      Navigator.of(context).pop();
                      await _launchURL(checkoutUrl);
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                    ),
                    child: Text(
                      'Continue to Payment',
                      style: TextStyle(
                        color: isDarkMode
                            ? CustomColor.whiteColor
                            : CustomColor.blackColor,
                      ),
                    ),
                  ),
                ],
              );
            },
          );

          Timer(const Duration(seconds: 2), () {
            if (Navigator.canPop(context)) {
              Navigator.of(context).pop();
              _launchURL(checkoutUrl);
              Navigator.of(context).pop();
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            }
          });

        } else {
          _showErrorDialog(
            context.read<CryptoDepositProvider>().error.isEmpty
                ? 'Failed to process deposit. Please try again.'
                : context.read<CryptoDepositProvider>().error
          );
        }
      }
    }
  }

  void _showErrorDialog(String message) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDarkMode
              ? CustomColor.primaryDarkColor
              : CustomColor.primaryLightColor,
          title: Row(
            children: [
              const Icon(
                Icons.error_outline,
                color: CustomColor.yellowColor,
                size: 30,
              ),
              SizedBox(width: Dimensions.widthSize),
              Text(
                'Error',
                style: isDarkMode
                    ? CustomStyle.darkHeading3TextStyle
                    : CustomStyle.lightHeading3TextStyle,
              ),
            ],
          ),
          content: Text(
            message,
            style: isDarkMode
                ? CustomStyle.darkHeading4TextStyle
                : CustomStyle.lightHeading4TextStyle,
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
              ),
              child: Text(
                'OK',
                style: TextStyle(
                  color: isDarkMode
                      ? CustomColor.whiteColor
                      : CustomColor.blackColor,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildConfirmationRow(String label, String value, bool isDarkMode) {
    return Padding(
      padding: EdgeInsets.only(bottom: Dimensions.heightSize * 0.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isDarkMode
                ? CustomStyle.darkHeading5TextStyle
                : CustomStyle.lightHeading5TextStyle,
          ),
          Text(
            value,
            style: isDarkMode
                ? CustomStyle.darkHeading5TextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                  )
                : CustomStyle.lightHeading5TextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
          ),
        ],
      ),
    );
  }
}