// crypto_minimum_amount_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/utils/custom_style.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositScreen.dart';

class CryptoMinimumAmountScreen extends StatefulWidget {
  final CryptoCurrency currency;

  const CryptoMinimumAmountScreen({
    super.key,
    required this.currency,
  });

  @override
  _CryptoMinimumAmountScreenState createState() =>
      _CryptoMinimumAmountScreenState();
}

class _CryptoMinimumAmountScreenState extends State<CryptoMinimumAmountScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<CryptoDepositProvider>()
          .fetchMinimumAmount(widget.currency.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDarkMode
            ? CustomColor.primaryDarkColor
            : CustomColor.primaryLightColor,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
              color:
                  isDarkMode ? CustomColor.whiteColor : CustomColor.blackColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${widget.currency.name} Deposit',
          style: isDarkMode
              ? CustomStyle.darkHeading3TextStyle
              : CustomStyle.lightHeading3TextStyle,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Consumer<CryptoDepositProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: Theme.of(context).primaryColor,
                      ),
                      SizedBox(height: Dimensions.heightSize * 2),
                      Text(
                        'Getting minimum amount...',
                        style: isDarkMode
                            ? CustomStyle.darkHeading4TextStyle
                            : CustomStyle.lightHeading4TextStyle,
                      ),
                    ],
                  ),
                );
              }

              if (provider.error.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: CustomColor.yellowColor,
                        size: 60,
                      ),
                      SizedBox(height: Dimensions.heightSize),
                      Text(
                        'Error loading minimum amount',
                        style: isDarkMode
                            ? CustomStyle.darkHeading3TextStyle
                            : CustomStyle.lightHeading3TextStyle,
                      ),
                      SizedBox(height: Dimensions.heightSize),
                      Text(
                        provider.error,
                        style: isDarkMode
                            ? CustomStyle.darkHeading4TextStyle
                            : CustomStyle.lightHeading4TextStyle,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: Dimensions.heightSize * 2),
                      ElevatedButton(
                        onPressed: () {
                          provider.clearError();
                          provider.fetchMinimumAmount(widget.currency.id);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          padding: EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSize * 2,
                            vertical: Dimensions.paddingSize,
                          ),
                        ),
                        child: Text(
                          'Retry',
                          style: TextStyle(
                            color: isDarkMode
                                ? CustomColor.whiteColor
                                : CustomColor.blackColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              final minimumAmount = provider.minimumAmount;
              if (minimumAmount == null) {
                return Center(
                  child: Text(
                    'No data available',
                    style: isDarkMode
                        ? CustomStyle.darkHeading3TextStyle
                        : CustomStyle.lightHeading3TextStyle,
                  ),
                );
              }

              return Padding(
                padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Currency Info Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(Dimensions.paddingSize * 2),
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? CustomColor.primaryDarkColor.withOpacity(0.5)
                            : CustomColor.primaryLightColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(Dimensions.radius),
                        border: Border.all(
                          color:
                              Theme.of(context).primaryColor.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .primaryColor
                                  .withOpacity(0.2),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Center(
                              child: Image.network(
                                height: 20,
                                width: 20,
                                widget.currency.image,
                              ),
                            ),
                          ),
                          SizedBox(height: Dimensions.heightSize),
                          Text(
                            widget.currency.name,
                            style: isDarkMode
                                ? CustomStyle.darkHeading2TextStyle
                                : CustomStyle.lightHeading2TextStyle,
                          ),
                          SizedBox(height: Dimensions.heightSize * 0.5),
                          Text(
                            widget.currency.symbol,
                            style: isDarkMode
                                ? CustomStyle.darkHeading4TextStyle
                                : CustomStyle.lightHeading4TextStyle,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: Dimensions.heightSize * 3),

                    // Minimum Amount Info
                    Text(
                      'Minimum Deposit Information',
                      style: isDarkMode
                          ? CustomStyle.darkHeading3TextStyle
                          : CustomStyle.lightHeading3TextStyle,
                    ),

                    SizedBox(height: Dimensions.heightSize * 1.5),
                    _buildInfoRow(
                      context,
                      'Minimum Amount : ',
                      '${minimumAmount.minAmount.toStringAsFixed(2)} ${widget.currency.symbol}',
                      isDarkMode,
                    ),
                    _buildInfoRow(
                      context,
                      'Fiat Equivalent : ',
                      '\$${minimumAmount.fiatEquivalent.toStringAsFixed(2)}',
                      isDarkMode,
                    ),
                    _buildInfoRow(
                      context,
                      'NGN Conversion : ',
                      '₦${minimumAmount.ngnConversion.toStringAsFixed(2)}',
                      isDarkMode,
                    ),

                    const SizedBox(height: 20),

                    // Continue Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CryptoDepositScreen(
                                currency: widget.currency,
                                minimumAmount: minimumAmount,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          padding: EdgeInsets.symmetric(
                            vertical: Dimensions.paddingSize * 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(Dimensions.radius),
                          ),
                        ),
                        child: Text(
                          'Continue to Deposit',
                          style: TextStyle(
                            color: isDarkMode
                                ? CustomColor.whiteColor
                                : CustomColor.blackColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      BuildContext context, String label, String value, bool isDarkMode) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize),
      padding: EdgeInsets.all(Dimensions.paddingSize * 1),
      decoration: BoxDecoration(
        color: isDarkMode
            ? CustomColor.primaryDarkColor.withOpacity(0.3)
            : CustomColor.primaryLightColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isDarkMode
                ? CustomStyle.darkHeading4TextStyle
                : CustomStyle.lightHeading4TextStyle,
          ),
          Text(
            value,
            style: isDarkMode
                ? CustomStyle.darkHeading5TextStyle
                : CustomStyle.lightHeading5TextStyle,
          ),
        ],
      ),
    );
  }
}
