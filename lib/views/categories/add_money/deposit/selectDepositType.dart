import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/utils/custom_style.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/views/categories/add_money/add_money_screen.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositScreen.dart';
import 'package:qrpay/views/categories/add_money/deposit/currenciesScreen.dart';
import 'package:qrpay/views/categories/add_money/deposit/depositMethods.dart';

import '../../../../paycom/paycom_dashboard.dart';
class DepositTypeSelectionScreen extends StatefulWidget {
  const DepositTypeSelectionScreen({super.key});

  @override
  _DepositTypeSelectionScreenState createState() => _DepositTypeSelectionScreenState();
}

class _DepositTypeSelectionScreenState extends State<DepositTypeSelectionScreen> {
  bool _showTutorial = false;

  @override
  Widget build(BuildContext context) {
    // Get the current theme
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      // backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode
                ? CustomColor.whiteColor
                : theme.colorScheme.onSurface,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Deposit Funds',
          style: isDarkMode
              ? CustomStyle.darkHeading3TextStyle
              : CustomStyle.lightHeading3TextStyle ??
                  TextStyle(
                    color: theme.colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Container(
              child: Padding(
                padding: EdgeInsets.all(Dimensions.paddingSize * 1),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      size: 50,
                      color: theme.primaryColor,
                    ),
                    SizedBox(height: Dimensions.heightSize * 2),
                    Text(
                      'Choose Deposit Method',
                      style: isDarkMode
                          ? CustomStyle.darkHeading2TextStyle
                          : CustomStyle.lightHeading2TextStyle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: Dimensions.heightSize),
                    Text(
                      'Select how you\'d like to fund your account',
                      style: isDarkMode
                          ? CustomStyle.darkHeading4TextStyle
                          : CustomStyle.lightHeading4TextStyle,
                      textAlign: TextAlign.center,
                    ),


                    
                    SizedBox(height: Dimensions.heightSize * 4),

                    // Naira Deposit Option
                    _buildDepositOption(
                      context,
                      icon: Icons.money,
                      title: 'Naira Deposit',
                      subtitle: 'Deposit using Nigerian Naira via bank transfer option',
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>DepositMethodScreen ()));
                      },
                    ),

                    SizedBox(height: Dimensions.heightSize * 2),

                    // Crypto Deposit Option
                    _buildDepositOption(
                      context,
                      icon: Icons.currency_bitcoin,
                      title: 'Crypto Deposit',
                      subtitle: 'Deposit using cryptocurrencies',
                      // subtitle: 'This option is coming soon. Thanks for your patience',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => PaycomDashboard(),
                            builder: (context) => CryptoCurrenciesScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_showTutorial) _buildTutorialOverlay(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        mini: true,
        backgroundColor: theme.primaryColor,
        onPressed: () => setState(() => _showTutorial = !_showTutorial),
        child: Icon(_showTutorial ? Icons.close : Icons.help_outline),
      ),
    );
  }

  Widget _buildDepositOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
        decoration: BoxDecoration(
          color: isDarkMode
              ? CustomColor.primaryDarkColor.withOpacity(0.5)
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: theme.primaryColor.withOpacity(0.3),
            width: 1,
          ),
          // Add subtle shadow for light mode
          boxShadow: !isDarkMode
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.paddingSize),
              decoration: BoxDecoration(
                color: theme.primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Icon(
                icon,
                color: theme.primaryColor,
                size: 30,
              ),
            ),
            SizedBox(width: Dimensions.widthSize * 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: isDarkMode
                        ? CustomStyle.darkHeading3TextStyle
                        : CustomStyle.lightHeading3TextStyle ??
                            TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                  ),
                  SizedBox(height: Dimensions.heightSize * 0.5),
                  Text(
                    subtitle,
                    style: isDarkMode
                        ? CustomStyle.darkHeading4TextStyle
                        : CustomStyle.lightHeading4TextStyle ??
                            TextStyle(
                              color:
                                  theme.colorScheme.onSurface.withOpacity(0.7),
                              fontSize: 14,
                            ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: isDarkMode
                  ? CustomColor.whiteColor.withOpacity(0.7)
                  : theme.colorScheme.onSurface.withOpacity(0.7),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Deposit Methods Guide'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '💰 Naira Deposit',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Deposit Nigerian Naira to your ZerthPay wallet using:'),
              SizedBox(height: 4),
              Text('• Static Account Number: Get a dedicated account number for instant deposits'),
              Text('• SafeHaven Portal: Use our secure web portal for bank transfers'),
              SizedBox(height: 16),
              Text(
                '₿ Crypto Deposit',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Deposit using cryptocurrencies like Bitcoin, Ethereum, USDT, and more. Crypto is converted to Naira automatically.'),
              SizedBox(height: 16),
              Text(
                '💡 Tips:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('• Naira deposits are instant during banking hours'),
              Text('• Crypto deposits may take 10-30 minutes for confirmation'),
              Text('• All deposits are secured and encrypted'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  Widget _buildTutorialOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: Stack(
        children: [
          // Naira Deposit Tutorial
          Positioned(
            top: 250,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '💰 Naira Deposit',
              'Deposit Nigerian Naira using static account number or SafeHaven portal. Funds appear instantly in your wallet.',
              Colors.green,
            ),
          ),
          // Crypto Deposit Tutorial
          Positioned(
            top: 400,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '₿ Crypto Deposit',
              'Deposit cryptocurrencies like Bitcoin, Ethereum, USDT. Automatically converted to Naira in your wallet.',
              Colors.orange,
            ),
          ),
          // Close button
          Positioned(
            top: 50,
            right: 20,
            child: GestureDetector(
              onTap: () => setState(() => _showTutorial = false),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTutorialCard(String title, String description, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
