
// crypto_currencies_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/utils/custom_style.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositScreen.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoMinimumAmount.dart';
class CryptoCurrenciesScreen extends StatefulWidget {
  const CryptoCurrenciesScreen({super.key});

  @override
  _CryptoCurrenciesScreenState createState() => _CryptoCurrenciesScreenState();
}

class _CryptoCurrenciesScreenState extends State<CryptoCurrenciesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CryptoDepositProvider>().fetchCryptoCurrencies();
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
          icon: const Icon(Icons.arrow_back, color: CustomColor.whiteColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Select Cryptocurrency',
          style: isDarkMode
              ? CustomStyle.darkHeading3TextStyle
              : CustomStyle.lightHeading3TextStyle,
        ),
        centerTitle: true,
      ),
      body: Container(
        child: Consumer<CryptoDepositProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).primaryColor,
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
                      'Error loading currencies',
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
                        provider.fetchCryptoCurrencies();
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

            return ListView.builder(
              padding: EdgeInsets.all(Dimensions.paddingSize),
              itemCount: provider.currencies.length,
              itemBuilder: (context, index) {
                final currency = provider.currencies[index];
                return _buildCurrencyTile(context, currency, isDarkMode);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildCurrencyTile(
      BuildContext context, CryptoCurrency currency, bool isDarkMode) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CryptoMinimumAmountScreen(
                  currency: currency,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(Dimensions.radius),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * 1,
              vertical: Dimensions.paddingSize * 0.5,
            ),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? CustomColor.primaryDarkColor.withOpacity(0.5)
                  : CustomColor.primaryLightColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(Dimensions.radius),
              border: Border.all(
                color: Theme.of(context).primaryColor.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Image.network(
                      height: 20,
                      width: 20,
                      currency.image,
                    ),
                  ),
                ),
                SizedBox(width: Dimensions.widthSize * 1.5),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currency.name,
                        style: isDarkMode
                            ? CustomStyle.darkHeading3TextStyle
                            : CustomStyle.lightHeading3TextStyle,
                      ),
                      SizedBox(height: Dimensions.heightSize * 0.2),
                      Text(
                        currency.symbol,
                        style: isDarkMode
                            ? CustomStyle.darkHeading4TextStyle
                            : CustomStyle.lightHeading4TextStyle,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: isDarkMode
                      ? CustomColor.whiteColor.withOpacity(0.7)
                      : CustomColor.blackColor.withOpacity(0.7),
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
