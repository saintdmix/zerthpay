import 'package:flutter/material.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';

class TransferTutorialScreen extends StatelessWidget {
  const TransferTutorialScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF1A1B23) : const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Transfer Methods Guide',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(isDarkMode),
            const SizedBox(height: 30),
            _buildMethodCard(
              isDarkMode: isDarkMode,
              icon: Icons.send_to_mobile,
              title: 'Send Money',
              description: 'Transfer money to other ZerthPay users instantly',
              features: [
                'Instant transfers to ZerthPay users',
                'Low transaction fees',
                'Send via phone number or username',
                'Real-time notifications',
              ],
              howItWorks: [
                'Select Send Money option',
                'Enter recipient details',
                'Enter amount to send',
                'Confirm and complete transfer',
              ],
            ),
            const SizedBox(height: 20),
            _buildMethodCard(
              isDarkMode: isDarkMode,
              icon: Icons.account_balance,
              title: 'Bank Transfer',
              description: 'Transfer money directly to any bank account',
              features: [
                'Transfer to any Nigerian bank',
                'Secure bank-to-bank transfers',
                'Real-time processing',
                'Transaction receipts provided',
              ],
              howItWorks: [
                'Select Bank Transfer option',
                'Choose recipient bank',
                'Enter account details',
                'Confirm transfer amount',
              ],
            ),
            const SizedBox(height: 20),
            _buildMethodCard(
              isDarkMode: isDarkMode,
              icon: Icons.swap_horiz,
              title: 'FCMB Transfer',
              description: 'Transfer to FCMB accounts and wallets',
              features: [
                'Direct FCMB integration',
                'Transfer to FCMB accounts',
                'Transfer to FCMB wallets',
                'Preferential rates for FCMB users',
              ],
              howItWorks: [
                'Select FCMB Transfer option',
                'Choose transfer type (Account/Wallet)',
                'Enter recipient details',
                'Complete secure transfer',
              ],
            ),
            const SizedBox(height: 20),
            _buildMethodCard(
              isDarkMode: isDarkMode,
              icon: Icons.qr_code_scanner,
              title: 'QR Code Transfer',
              description: 'Quick transfers using QR code scanning',
              features: [
                'Scan and pay instantly',
                'No need to type details',
                'Secure QR code encryption',
                'Perfect for in-person payments',
              ],
              howItWorks: [
                'Tap QR scanner icon',
                'Scan recipient QR code',
                'Enter transfer amount',
                'Confirm payment',
              ],
            ),
            const SizedBox(height: 30),
            _buildSecurityCard(isDarkMode),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.school,
            color: Colors.white,
            size: 40,
          ),
          const SizedBox(height: 16),
          const Text(
            'Transfer Methods Guide',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Learn about different ways to send money',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMethodCard({
    required bool isDarkMode,
    required IconData icon,
    required String title,
    required String description,
    required List<String> features,
    required List<String> howItWorks,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2A2D3A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDarkMode 
                ? Colors.black.withOpacity(0.2)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF6366F1).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF6366F1),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.black87,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Features Section
          Text(
            'Features:',
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFF6366F1),
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    feature,
                    style: TextStyle(
                      color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          )).toList(),
          
          const SizedBox(height: 16),
          
          // How it works Section
          Text(
            'How it works:',
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          ...howItWorks.asMap().entries.map((entry) {
            int index = entry.key;
            String step = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6366F1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      step,
                      style: TextStyle(
                        color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildSecurityCard(bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.red.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.security,
                color: Colors.red,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'Security Tips',
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black87,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSecurityTip('Always verify recipient details before sending'),
          _buildSecurityTip('Never share your PIN or password with anyone'),
          _buildSecurityTip('Double-check transfer amounts before confirming'),
          _buildSecurityTip('Report suspicious activities immediately'),
          _buildSecurityTip('Keep your app updated for latest security features'),
        ],
      ),
    );
  }

  Widget _buildSecurityTip(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.shield,
            color: Colors.red,
            size: 16,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              tip,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}