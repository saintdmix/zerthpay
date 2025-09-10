import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/drawer/pn/resetPinProv.dart' as resetPinPage;
import 'package:get/get.dart';

class FCMBWalletTransferScreen extends StatefulWidget {
  const FCMBWalletTransferScreen({super.key});

  @override
  _FCMBWalletTransferScreenState createState() => _FCMBWalletTransferScreenState();
}

class _FCMBWalletTransferScreenState extends State<FCMBWalletTransferScreen> {
  final TextEditingController _amountController = TextEditingController();
  String _enteredPin = '';
  bool _isLoading = false;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Color _getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1A1B23)
        : const Color(0xFFF5F7FA);
  }

  Color _getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2A2D3A)
        : Colors.white;
  }

  Color _getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF1A1B23);
  }

  Color _getSecondaryTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withOpacity(0.6)
        : const Color(0xFF6B7280);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: _getBackgroundColor(context),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _getTextColor(context)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Transfer to FCMB Wallet',
          style: TextStyle(
            color: _getTextColor(context),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildTransferCard(),
            const SizedBox(height: 24),
            _buildAmountSection(),
            const SizedBox(height: 32),
            _buildTransferButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTransferCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF00D4B4),
            Color(0xFF007A6B),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D4B4).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.wallet,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Transfer to FCMB Wallet',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Transfer from ZerthPay to your FCMB wallet',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: Theme.of(context).brightness == Brightness.light
            ? [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Amount',
            style: TextStyle(
              color: _getTextColor(context),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: _getBackgroundColor(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF00D4B4).withOpacity(0.2),
              ),
            ),
            child: TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              onChanged: (value) {
                setState(() {});
              },
              style: TextStyle(
                color: _getTextColor(context),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                prefixIcon: Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00D4B4).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '₦',
                    style: TextStyle(
                      color: Color(0xFF00D4B4),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                hintText: '0.00',
                hintStyle: TextStyle(
                  color: _getSecondaryTextColor(context),
                  fontSize: 18,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildQuickAmountButton('1,000'),
              const SizedBox(width: 12),
              _buildQuickAmountButton('5,000'),
              const SizedBox(width: 12),
              _buildQuickAmountButton('10,000'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAmountButton(String amount) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _amountController.text = amount.replaceAll(',', '');
          setState(() {});
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF00D4B4).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF00D4B4).withOpacity(0.2),
            ),
          ),
          child: Text(
            '₦$amount',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF00D4B4),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransferButton() {
    bool canTransfer = _amountController.text.isNotEmpty && 
                      int.tryParse(_amountController.text) != null && 
                      int.parse(_amountController.text) > 0;

    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: canTransfer
            ? const LinearGradient(
                colors: [Color(0xFF00D4B4), Color(0xFF007A6B)],
              )
            : null,
        color: canTransfer ? null : _getSecondaryTextColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: canTransfer
            ? [
                BoxShadow(
                  color: const Color(0xFF00D4B4).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: canTransfer && !_isLoading ? _showPinBottomSheet : null,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            alignment: Alignment.center,
            child: _isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    'Transfer to FCMB Wallet',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  void _showPinBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 500,
          child: Padding(
            padding: EdgeInsets.only(
              left: Dimensions.marginSizeHorizontal,
              right: Dimensions.marginSizeVertical,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: Dimensions.widthSize * 4.5,
                    height: Dimensions.heightSize * 0.55,
                    margin: EdgeInsets.only(
                      top: Dimensions.heightSize,
                      bottom: Dimensions.heightSize * 1.5,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        Dimensions.radius,
                      ),
                      color: Colors.grey.shade400,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Enter your transaction PIN to authorize this transfer',
                  style: TextStyle(
                    fontSize: 14, 
                    fontWeight: FontWeight.w500
                  ),
                ),
                const SizedBox(height: 16),
                PinInputFieldWidget(
                  onChanged: (v) {
                    _enteredPin = v;
                  },
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Get.toNamed(Routes.verEmalPinScreen);
                  },
                  child: const Text(
                    "Forgot PIN?, Reset here",
                    style: TextStyle(
                      fontSize: 14, 
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => resetPinPage.ResetPinPage()
                      )
                    );
                  },
                  child: const Text(
                    "Reset Pin",
                    style: TextStyle(
                      fontSize: 14, 
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                _buildProceedButton(),
              ]
            ),
          ),
        );
      },
    );
  }

  Widget _buildProceedButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00D4B4), Color(0xFF007A6B)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _isLoading ? null : _handleTransfer,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            alignment: Alignment.center,
            child: _isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    'Complete Transfer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleTransfer() async {
    if (_amountController.text.isEmpty) return;

    if (_enteredPin.length != 4) {
      _showErrorDialog('Please enter your 4-digit PIN');
      return;
    }

    // Close the PIN bottom sheet first so user can see loading indicator
    Navigator.pop(context);

    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<AccountProvider>().transferToFCMBWallet(
        amount: _amountController.text,
        pin: _enteredPin,
      );

      _showSuccessDialog();
    } catch (e) {
      _showErrorDialog('Transfer failed: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: _getCardColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Transfer Successful!',
                style: TextStyle(
                  color: _getTextColor(context),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '₦${_amountController.text} has been transferred to your FCMB wallet successfully.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _getSecondaryTextColor(context),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00D4B4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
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

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _getCardColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          'Error',
          style: TextStyle(color: _getTextColor(context)),
        ),
        content: Text(
          message,
          style: TextStyle(color: _getSecondaryTextColor(context)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFF00D4B4)),
            ),
          ),
        ],
      ),
    );
  }
}