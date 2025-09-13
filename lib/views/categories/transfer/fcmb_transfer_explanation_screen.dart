import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/views/fcmb/fcmb_wallet_transfer_screen.dart';
import 'package:qrpay/views/fcmb/accountScreen.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';

class FCMBTransferExplanationScreen extends StatelessWidget {
  const FCMBTransferExplanationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: "Transfer to Other Banks"),
        body: _bodyWidget(context),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          Container(
            padding: EdgeInsets.all(Dimensions.paddingSize),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(Dimensions.radius),
              border: Border.all(
                color: Colors.blue.withOpacity(0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.blue,
                    ),
                    horizontalSpace(Dimensions.widthSize),
                    Expanded(
                      child: Text(
                        "Transfer Process",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: Dimensions.headingTextSize4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                verticalSpace(Dimensions.heightSize),
                Text(
                  "To transfer money to other Nigerian banks, you must first transfer your funds to your FCMB MFB wallet. This is a required step to ensure secure and instant transfers.",
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontSize: Dimensions.headingTextSize5,
                  ),
                ),
                verticalSpace(Dimensions.heightSize),
                Text(
                  "Once your money is in your FCMB MFB wallet, you can then transfer it to any Nigerian bank account of your choice.",
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontSize: Dimensions.headingTextSize5,
                  ),
                ),
              ],
            ),
          ),
          verticalSpace(Dimensions.heightSize * 3),
          PrimaryButton(
            title: "Proceed to FCMB MFB Wallet",
            onPressed: () => _proceedToWallet(context),
          ),
          verticalSpace(Dimensions.heightSize * 2),
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _proceedToWallet(BuildContext context) async {
    final accountProvider = Provider.of<AccountProvider>(context, listen: false);

    // Check if user has FCMB wallet account
    await accountProvider.fetchAccountDetails();

    if (accountProvider.currentAccount != null) {
      // User has account, go to FCMB wallet transfer screen
      Get.to(() => const FCMBWalletTransferScreen());
    } else {
      // User doesn't have account, prompt to create
      _showCreateAccountDialog(context);
    }
  }

  void _showCreateAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("FCMB MFB Account Required"),
          content: const Text(
            "You need to create an FCMB MFB bank account before you can transfer money. Would you like to create one now?",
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
                Get.to(() => const CreateAccountScreen()); // Navigate to account creation
              },
              child: const Text("Create Account"),
            ),
          ],
        );
      },
    );
  }
}