import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/views/categories/withdraw/withdraw_safehaven_screen.dart';
import 'package:qrpay/views/categories/withdraw/withdraw_screen.dart';
import 'package:qrpay/views/fcmb/fcmb_wallet_transfer_screen.dart';
import 'package:qrpay/views/fcmb/fcmb_to_fcmb_transfer_screen.dart';
import 'package:qrpay/views/fcmb/accountScreen.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/views/categories/transfer/fcmb_transfer_explanation_screen.dart';

class TransferOptionsScreen extends StatefulWidget {
  const TransferOptionsScreen({super.key});

  @override
  _TransferOptionsScreenState createState() => _TransferOptionsScreenState();
}

class _TransferOptionsScreenState extends State<TransferOptionsScreen> {
  bool _showTutorial = false;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBar(
          title: const Text("Transfer Options"),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.help_outline),
              onPressed: () => _showHelpDialog(),
            ),
          ],
        ),
        body: Stack(
          children: [
            _bodyWidget(context),
            if (_showTutorial) _buildTutorialOverlay(),
          ],
        ),
        // floatingActionButton: FloatingActionButton(
        //   mini: true,
        //   backgroundColor: CustomColor.primaryLightColor,
        //   onPressed: () => setState(() => _showTutorial = !_showTutorial),
        //   child: Icon(_showTutorial ? Icons.close : Icons.help_outline),
        // ),
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transfer Options Guide'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '💸 ZerthPay to ZerthPay',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Send money instantly to other ZerthPay users using their phone number or username.'),
              SizedBox(height: 16),
              Text(
                '🏦 ZerthPay to Banks',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Send money directly to any Nigerian bank account. Perfect for paying friends, family, or businesses.'),
              SizedBox(height: 16),
              Text(
                '💳 ZerthPay to FCMB',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Transfer between FCMB accounts:'),
              SizedBox(height: 4),
              Text('• My FCMB Wallet: Move funds from ZerthPay to your personal FCMB wallet'),
              Text('• FCMB to FCMB: Send to other FCMB account holders'),
              SizedBox(height: 16),
              Text(
                '💡 Tips:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('• ZerthPay transfers are instant and free'),
              Text('• Bank transfers are instant during banking hours'),
              Text('• FCMB transfers are always instant'),
              Text('• All transfers are secured with your PIN'),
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
          // ZerthPay to ZerthPay Tutorial
          Positioned(
            top: 120,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '💸 ZerthPay to ZerthPay',
              'Send money instantly to other ZerthPay users. Fast, free, and secure transfers.',
              Colors.purple,
            ),
          ),
          // ZerthPay to FCMB Tutorial
          Positioned(
            top: 280,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '💳 ZerthPay to FCMB',
              'Transfer to FCMB wallets. Move funds to your FCMB account or send to other FCMB users.',
              Colors.green,
            ),
          ),
          // Bank Transfer Tutorial
          Positioned(
            top: 440,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '🏦 ZerthPay to Banks',
              'Send money to any Nigerian bank account. Perfect for payments and transfers.',
              Colors.blue,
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
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          TitleHeading2Widget(
            text: "Choose Transfer Type",
            color: Get.isDarkMode ? Colors.white : Colors.black,
          ),
          verticalSpace(Dimensions.heightSize),
          Text(
            "Select how you want to send money",
            style: Get.isDarkMode 
                ? CustomStyle.darkHeading4TextStyle.copyWith()
                : CustomStyle.lightHeading4TextStyle.copyWith(),
          ),
          verticalSpace(Dimensions.heightSize * 3),
          
          _transferOptionCard(
            context: context,
            icon: Icons.send,
            title: "ZerthPay to ZerthPay",
            subtitle: "Send money instantly",
            onTap: () {
              Get.toNamed(Routes.moneyTransferScreen);
            },
          ),
          
          verticalSpace(Dimensions.heightSize * 2),
          
          _transferOptionCard(
           context: context,
           icon: Icons.account_balance,
           title: "Zerth to Other Banks",
           subtitle: "Transfer to any bank account",
           onTap: () {
             Get.to(() => const FCMBTransferExplanationScreen());
           },
         ),
          
          // Direct bank transfer option commented out - users must go through FCMB first
          // This ensures proper transfer flow: ZerthPay -> FCMB -> Other Banks
        ],
      ),
    );
  }

  Widget _transferOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Dimensions.paddingSize),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? CustomColor.whiteColor.withOpacity(0.06)
              : CustomColor.whiteColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: Colors.grey.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.paddingSize * 0.6),
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Icon(
                icon,
                size: Dimensions.heightSize * 1.5,
                color: CustomColor.primaryLightColor,
              ),
            ),
            horizontalSpace(Dimensions.widthSize * 0.8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading3TextStyle.copyWith(fontWeight: FontWeight.w600)
                        : CustomStyle.lightHeading3TextStyle.copyWith(fontWeight: FontWeight.w600),
                  ),
                  verticalSpace(Dimensions.heightSize * 0.2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          )
                        : CustomStyle.lightHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey.withOpacity(0.5),
              size: Dimensions.iconSizeDefault * 0.6,
            ),
          ],
        ),
      ),
    );
  }
}

class FCMBTransferOptionsScreen extends StatefulWidget {
  const FCMBTransferOptionsScreen({super.key});

  @override
  State<FCMBTransferOptionsScreen> createState() => _FCMBTransferOptionsScreenState();
}

class _FCMBTransferOptionsScreenState extends State<FCMBTransferOptionsScreen> {
  @override
  void initState() {
    super.initState();
    // Automatically navigate to FCMB wallet transfer
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAccountAndNavigate();
    });
  }

  void _checkAccountAndNavigate() async {
    final accountProvider = Provider.of<AccountProvider>(context, listen: false);
    
    // Check if user has FCMB wallet account
    await accountProvider.fetchAccountDetails();
    
    if (accountProvider.currentAccount != null) {
      // User has account, go to FCMB wallet transfer screen
      Get.off(() => const FCMBWalletTransferScreen());
    } else {
      // User doesn't have account, prompt to create
      _showCreateAccountDialog();
    }
  }

  void _showCreateAccountDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("FCMB Wallet Required"),
          content: const Text(
            "You need to create an FCMB wallet account before you can transfer money. Would you like to create one now?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Get.back(); // Go back to previous screen
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Get.off(() => const CreateAccountScreen()); // Navigate to account creation
              },
              child: const Text("Create Account"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: "FCMB Transfer"),
        body: _bodyWidget(context),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _transferOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Dimensions.paddingSize),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? CustomColor.whiteColor.withOpacity(0.06)
              : CustomColor.whiteColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: Colors.grey.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.paddingSize * 0.6),
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Icon(
                icon,
                size: Dimensions.heightSize * 1.5,
                color: CustomColor.primaryLightColor,
              ),
            ),
            horizontalSpace(Dimensions.widthSize * 0.8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading3TextStyle.copyWith(fontWeight: FontWeight.w600)
                        : CustomStyle.lightHeading3TextStyle.copyWith(fontWeight: FontWeight.w600),
                  ),
                  verticalSpace(Dimensions.heightSize * 0.2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          )
                        : CustomStyle.lightHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey.withOpacity(0.5),
              size: Dimensions.iconSizeDefault * 0.6,
            ),
          ],
        ),
      ),
    );
  }
}

class MyFCMBTransferScreen extends StatelessWidget {
  const MyFCMBTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: "FCMB Wallet Transfer"),
        body: _bodyWidget(context),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      child: Column(
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          Container(
            padding: EdgeInsets.all(Dimensions.paddingSize),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(Dimensions.radius),
              border: Border.all(
                color: Colors.orange.withOpacity(0.3),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: Colors.orange,
                    ),
                    horizontalSpace(Dimensions.widthSize),
                    Expanded(
                      child: Text(
                        "Important Transfer Information",
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: Dimensions.headingTextSize4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                verticalSpace(Dimensions.heightSize),
                Text(
                  "To transfer money to other Nigerian banks, you must first transfer to your FCMB wallet. From your FCMB wallet, you can then transfer to any Nigerian bank.",
                  style: TextStyle(
                    color: Colors.orange.shade700,
                    fontSize: Dimensions.headingTextSize5,
                  ),
                ),
              ],
            ),
          ),
          verticalSpace(Dimensions.heightSize * 3),
          PrimaryButton(
            title: "Continue to FCMB Wallet",
            onPressed: () {
              Get.to(() => WithdrawScreen(autoFill: true));
            },
          ),
        ],
      ),
    );
  }
}