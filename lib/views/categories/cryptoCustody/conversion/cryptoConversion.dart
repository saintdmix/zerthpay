import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';

class CryptoConversionScreen extends StatefulWidget {
  const CryptoConversionScreen({super.key});

  @override
  State<CryptoConversionScreen> createState() => _CryptoConversionScreenState();
}

class _CryptoConversionScreenState extends State<CryptoConversionScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _swapController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _swapAnimation;

  final TextEditingController _amountController = TextEditingController();
  final FocusNode _amountFocusNode = FocusNode();

  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _swapController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));

    _swapAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _swapController,
      curve: Curves.elasticOut,
    ));

    // Start animations
    _slideController.forward();
    _fadeController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    _swapController.dispose();
    _amountController.dispose();
    _amountFocusNode.dispose();
    super.dispose();
  }

  void _swapConversionType() {
    final cryptoProvider = Provider.of<CryptoProvider>(context, listen: false);
    _swapController.forward().then((_) {
      final currentType = cryptoProvider.selectedConversionType;
      final newType = currentType == 'wallet-to-crypto'
          ? 'crypto-to-wallet'
          : 'wallet-to-crypto';
      cryptoProvider.setConversionType(newType);
      _swapController.reverse();
    });
  }

  void _performConversion() async {
    final cryptoProvider = Provider.of<CryptoProvider>(context, listen: false);
    final amount = _amountController.text.trim();

    if (amount.isEmpty || double.tryParse(amount) == null) {
      _showErrorDialog('Please enter a valid amount');
      return;
    }

    if (cryptoProvider.selectedCryptoAsset.isEmpty) {
      _showErrorDialog('Please select a crypto asset');
      return;
    }

    // Show loading dialog
    _showLoadingDialog();

    final token = LocalStorages.getToken()!;
    Map<String, dynamic>? result;

    if (cryptoProvider.selectedConversionType == 'wallet-to-crypto') {
      result = await cryptoProvider.walletToCryptoConversion(
        token: token,
        amount: amount,
        cryptoAsset: cryptoProvider.selectedCryptoAsset,
        walletCurrency: cryptoProvider.selectedWalletCurrency,
      );
    } else {
      result = await cryptoProvider.cryptoToWalletConversion(
        token: token,
        amount: amount,
        cryptoAsset: cryptoProvider.selectedCryptoAsset,
        walletCurrency: cryptoProvider.selectedWalletCurrency,
      );
    }

    Navigator.pop(context); // Close loading dialog

    if (result != null) {
      _showSuccessDialog(result);
    } else {
      _showErrorDialog(cryptoProvider.error ?? 'Conversion failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    _isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          _isDarkMode ? CustomColor.primaryBGDarkColor : CustomColor.whiteColor,
      body: Container(
        decoration: _isDarkMode ? CustomStyle.screenGradientBG2 : null,
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: Column(
                          children: [
                            _buildConversionCard(),
                            const SizedBox(height: 24),
                            _buildAmountInput(),
                            // const SizedBox(height: 24),
                            // _buildConversionPreview(),
                            const SizedBox(height: 32),
                            _buildConvertButton(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _isDarkMode
                    ? CustomColor.whiteColor.withOpacity(0.1)
                    : CustomColor.primaryLightColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.arrow_back_ios,
                color: _isDarkMode
                    ? CustomColor.whiteColor
                    : CustomColor.primaryTextColor,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'Convert Currency',
            style: _isDarkMode
                ? CustomStyle.darkHeading2TextStyle
                : CustomStyle.lightHeading2TextStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildConversionCard() {
    return Consumer<CryptoProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: _isDarkMode
                ? CustomColor.whiteColor.withOpacity(0.05)
                : CustomColor.whiteColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _isDarkMode
                    ? Colors.black.withOpacity(0.2)
                    : Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildCurrencySelector(
                isSource: true,
                title: provider.selectedConversionType == 'wallet-to-crypto'
                    ? 'From Wallet'
                    : 'From Crypto',
                currency: provider.selectedConversionType == 'wallet-to-crypto'
                    ? provider.selectedWalletCurrency
                    : provider.selectedCryptoAsset,
                onTap: () => _showCurrencySelector(true),
              ),
              const SizedBox(height: 16),
              _buildSwapButton(),
              const SizedBox(height: 16),
              _buildCurrencySelector(
                isSource: false,
                title: provider.selectedConversionType == 'wallet-to-crypto'
                    ? 'To Crypto'
                    : 'To Wallet',
                currency: provider.selectedConversionType == 'wallet-to-crypto'
                    ? provider.selectedCryptoAsset
                    : provider.selectedWalletCurrency,
                onTap: () => _showCurrencySelector(false),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCurrencySelector({
    required bool isSource,
    required String title,
    required String currency,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _isDarkMode
              ? CustomColor.whiteColor.withOpacity(0.03)
              : CustomColor.primaryLightColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _isDarkMode
                ? CustomColor.whiteColor.withOpacity(0.1)
                : CustomColor.primaryLightColor.withOpacity(0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _isDarkMode
                    ? CustomColor.primaryLightColor.withOpacity(0.2)
                    : CustomColor.primaryLightColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isSource
                    ? Icons.account_balance_wallet
                    : Icons.currency_bitcoin,
                color: CustomColor.primaryLightColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: _isDarkMode
                        ? CustomStyle.darkHeading5TextStyle
                        : CustomStyle.lightHeading5TextStyle,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currency.isEmpty ? 'Select Currency' : currency,
                    style: _isDarkMode
                        ? CustomStyle.darkHeading3TextStyle
                        : CustomStyle.lightHeading3TextStyle,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: _isDarkMode
                  ? CustomColor.whiteColor
                  : CustomColor.primaryTextColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwapButton() {
    return GestureDetector(
      onTap: _swapConversionType,
      child: AnimatedBuilder(
        animation: _swapAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _swapAnimation.value * 3.14159,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: CustomColor.primaryLightColor.withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.swap_vert,
                color: Colors.white,
                size: 24,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAmountInput() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _isDarkMode
            ? CustomColor.whiteColor.withOpacity(0.05)
            : CustomColor.whiteColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _isDarkMode
                ? Colors.black.withOpacity(0.2)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Amount',
            style: _isDarkMode
                ? CustomStyle.darkHeading4TextStyle
                : CustomStyle.lightHeading4TextStyle,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            focusNode: _amountFocusNode,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: _isDarkMode
                ? CustomStyle.darkHeading2TextStyle
                : CustomStyle.lightHeading2TextStyle,
            decoration: InputDecoration(
              hintText: '0.00',
              hintStyle: _isDarkMode
                  ? CustomStyle.darkHeading4TextStyle
                  : CustomStyle.lightHeading4TextStyle,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: _isDarkMode
                      ? CustomColor.whiteColor.withOpacity(0.1)
                      : CustomColor.primaryLightColor.withOpacity(0.2),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: _isDarkMode
                      ? CustomColor.whiteColor.withOpacity(0.1)
                      : CustomColor.primaryLightColor.withOpacity(0.2),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: CustomColor.primaryLightColor,
                  width: 2,
                ),
              ),
              filled: true,
              fillColor: _isDarkMode
                  ? CustomColor.whiteColor.withOpacity(0.03)
                  : CustomColor.primaryLightColor.withOpacity(0.05),
            ),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
            ],
          ),
        ],
      ),
    );
  }

  // Widget _buildConversionPreview() {
  //   return Consumer<CryptoProvider>(
  //     builder: (context, provider, child) {
  //       final amount = double.tryParse(_amountController.text) ?? 0.0;
  //       if (amount == 0 || provider.selectedCryptoAsset.isEmpty) {
  //         return const SizedBox.shrink();
  //       }

  //       final preview = provider.calculateConversionPreview(
  //         amount: amount,
  //         fromCurrency: provider.selectedConversionType == 'wallet-to-crypto'
  //             ? provider.selectedWalletCurrency
  //             : provider.selectedCryptoAsset,
  //         toCurrency: provider.selectedConversionType == 'wallet-to-crypto'
  //             ? provider.selectedCryptoAsset
  //             : provider.selectedWalletCurrency,
  //       );

  //       return Container(
  //         padding: const EdgeInsets.all(20),
  //         decoration: BoxDecoration(
  //           color: CustomColor.primaryLightColor.withOpacity(0.1),
  //           borderRadius: BorderRadius.circular(16),
  //           border: Border.all(
  //             color: CustomColor.primaryLightColor.withOpacity(0.2),
  //           ),
  //         ),
  //         child: Row(
  //           children: [
  //             Icon(
  //               Icons.info_outline,
  //               color: CustomColor.primaryLightColor,
  //               size: 20,
  //             ),
  //             const SizedBox(width: 12),
  //             Expanded(
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Text(
  //                     'You will receive approximately',
  //                     style: _isDarkMode
  //                         ? CustomStyle.darkHeading5TextStyle
  //                         : CustomStyle.lightHeading5TextStyle,
  //                   ),
  //                   const SizedBox(height: 4),
  //                   Text(
  //                     '${preview.toStringAsFixed(6)} ${provider.selectedConversionType == 'wallet-to-crypto' ? provider.selectedCryptoAsset : provider.selectedWalletCurrency}',
  //                     style: _isDarkMode
  //                         ? CustomStyle.darkHeading3TextStyle
  //                         : CustomStyle.lightHeading3TextStyle,
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  Widget _buildConvertButton() {
    return Consumer<CryptoProvider>(
      builder: (context, provider, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: provider.isConverting ? null : _performConversion,
            style: ElevatedButton.styleFrom(
              backgroundColor: CustomColor.primaryLightColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child: provider.isConverting
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    'Convert Now',
                    style: CustomStyle.whiteTextStyle,
                  ),
          ),
        );
      },
    );
  }

  void _showCurrencySelector(bool isSource) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildCurrencyBottomSheet(isSource),
    );
  }

  Widget _buildCurrencyBottomSheet(bool isSource) {
    return Consumer<CryptoProvider>(
      builder: (context, provider, child) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: _isDarkMode
                ? CustomColor.primaryBGDarkColor
                : CustomColor.whiteColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: _isDarkMode
                            ? CustomColor.whiteColor.withOpacity(0.3)
                            : CustomColor.primaryTextColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isSource
                          ? 'Select Source Currency'
                          : 'Select Target Currency',
                      style: _isDarkMode
                          ? CustomStyle.darkHeading2TextStyle
                          : CustomStyle.lightHeading2TextStyle,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: _buildCurrencyList(isSource, provider),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildCurrencyList(bool isSource, CryptoProvider provider) {
    List<Widget> items = [];

    if (isSource) {
      if (provider.selectedConversionType == 'wallet-to-crypto') {
        // Show wallet currencies
        for (String currency in provider.getAvailableWalletCurrencies()) {
          items.add(_buildCurrencyItem(currency, currency, isSource));
        }
      } else {
        // Show crypto assets with balance
        for (var crypto in provider.getCryptoAssetsWithBalance()) {
          items.add(
              _buildCurrencyItem(crypto['symbol'], crypto['name'], isSource));
        }
      }
    } else {
      if (provider.selectedConversionType == 'wallet-to-crypto') {
        // Show all crypto assets
        for (var crypto in provider.currencies) {
          items.add(
              _buildCurrencyItem(crypto['symbol'], crypto['name'], isSource));
        }
      } else {
        // Show wallet currencies
        for (String currency in provider.getAvailableWalletCurrencies()) {
          items.add(_buildCurrencyItem(currency, currency, isSource));
        }
      }
    }

    return items;
  }

  Widget _buildCurrencyItem(String symbol, String name, bool isSource) {
    return Consumer<CryptoProvider>(
      builder: (context, provider, child) {
        return GestureDetector(
          onTap: () {
            if (isSource) {
              if (provider.selectedConversionType == 'wallet-to-crypto') {
                provider.setSelectedWalletCurrency(symbol);
              } else {
                provider.setSelectedCryptoAsset(symbol);
              }
            } else {
              if (provider.selectedConversionType == 'wallet-to-crypto') {
                provider.setSelectedCryptoAsset(symbol);
              } else {
                provider.setSelectedWalletCurrency(symbol);
              }
            }
            Navigator.pop(context);
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _isDarkMode
                  ? CustomColor.whiteColor.withOpacity(0.05)
                  : CustomColor.primaryLightColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isDarkMode
                    ? CustomColor.whiteColor.withOpacity(0.1)
                    : CustomColor.primaryLightColor.withOpacity(0.2),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor:
                      CustomColor.primaryLightColor.withOpacity(0.2),
                  child: Text(
                    symbol.substring(0, 1).toUpperCase(),
                    style: TextStyle(
                      color: CustomColor.primaryLightColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        symbol,
                        style: _isDarkMode
                            ? CustomStyle.darkHeading3TextStyle
                            : CustomStyle.lightHeading3TextStyle,
                      ),
                      if (name != symbol)
                        Text(
                          name,
                          style: _isDarkMode
                              ? CustomStyle.darkHeading5TextStyle
                              : CustomStyle.lightHeading5TextStyle,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: _isDarkMode
            ? CustomColor.primaryBGDarkColor
            : CustomColor.whiteColor,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Processing conversion...',
              style: _isDarkMode
                  ? CustomStyle.darkHeading4TextStyle
                  : CustomStyle.lightHeading4TextStyle,
            ),
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog(Map<String, dynamic> result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _isDarkMode
            ? CustomColor.primaryBGDarkColor
            : CustomColor.whiteColor,
        title: Text(
          'Conversion Successful!',
          style: _isDarkMode
              ? CustomStyle.darkHeading3TextStyle
              : CustomStyle.lightHeading3TextStyle,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Transaction ID: ${result['trx_id']}',
              style: _isDarkMode
                  ? CustomStyle.darkHeading5TextStyle
                  : CustomStyle.lightHeading5TextStyle,
            ),
            const SizedBox(height: 8),
            Text(
              'Amount: ${result['amount']} ${result['currency']}',
              style: _isDarkMode
                  ? CustomStyle.darkHeading5TextStyle
                  : CustomStyle.lightHeading5TextStyle,
            ),
            const SizedBox(height: 8),
            Text(
              'Status: ${result['status']}',
              style: _isDarkMode
                  ? CustomStyle.darkHeading5TextStyle
                  : CustomStyle.lightHeading5TextStyle,
            ),
            if (result['payable'] != null) ...[
              const SizedBox(height: 8),
              Text(
                'Payable: ${result['payable']}',
                style: _isDarkMode
                    ? CustomStyle.darkHeading5TextStyle
                    : CustomStyle.lightHeading5TextStyle,
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Go back to previous screen
            },
            child: Text(
              'OK',
              style: TextStyle(color: CustomColor.primaryLightColor),
            ),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _isDarkMode
            ? CustomColor.primaryBGDarkColor
            : CustomColor.whiteColor,
        title: Text(
          'Conversion Failed',
          style: _isDarkMode
              ? CustomStyle.darkHeading3TextStyle
              : CustomStyle.lightHeading3TextStyle,
        ),
        content: Text(
          message,
          style: _isDarkMode
              ? CustomStyle.darkHeading5TextStyle
              : CustomStyle.lightHeading5TextStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'OK',
              style: TextStyle(color: CustomColor.primaryLightColor),
            ),
          ),
        ],
      ),
    );
  }
}
