import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  _CreateAccountScreenState createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    // Don't automatically clear errors - let user see them
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1B23),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.account_balance_wallet,
                color: Color(0xFF00D4B4),
                size: 80,
              ),
              const SizedBox(height: 24),
              const Text(
                'Create Your Account',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Please provide your date of birth to create a new FCMB wallet account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),
              GestureDetector(
                onTap: () => _selectDate(context),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2D3A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedDate != null
                          ? const Color(0xFF00D4B4)
                          : Colors.white.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: selectedDate != null
                            ? const Color(0xFF00D4B4)
                            : Colors.white.withOpacity(0.5),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        selectedDate != null
                            ? DateFormat('yyyy-MM-dd').format(selectedDate!)
                            : 'Select Date of Birth',
                        style: TextStyle(
                          color: selectedDate != null
                              ? Colors.white
                              : Colors.white.withOpacity(0.5),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Consumer<AccountProvider>(
                builder: (context, provider, child) {
                  print("UI Consumer rebuild - Error: '${provider.error}', Loading: ${provider.isLoading}");
                  
                  return Column(
                    children: [
                      // Error message display
                      if (provider.error != null && provider.error!.isNotEmpty)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.red.shade900.withOpacity(0.3),
                            border: Border.all(color: Colors.red.shade600),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.error_outline,
                                color: Colors.red.shade300,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  provider.error!,
                                  style: TextStyle(
                                    color: Colors.red.shade200,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () => provider.setError(null),
                                child: Icon(
                                  Icons.close,
                                  color: Colors.red.shade300,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      // Debug info
                    
                      // Create account button
                      GestureDetector(
                        onTap: selectedDate != null && !provider.isLoading
                            ? () => _createAccount(provider, context)
                            : null,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: selectedDate != null && !provider.isLoading
                                ? const LinearGradient(
                                    colors: [Color(0xFF00D4B4), Color(0xFF007A6B)],
                                  )
                                : null,
                            color: selectedDate != null && !provider.isLoading
                                ? null
                                : Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: provider.isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Text(
                                  'Create Account',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF00D4B4),
              surface: Color(0xFF2A2D3A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _createAccount(AccountProvider provider, BuildContext context) async {
    if (selectedDate != null) {
      print("=== ACCOUNT CREATION DEBUG START ===");
      print("Selected Date: ${DateFormat('yyyy-MM-dd').format(selectedDate!)}");
      
      final success = await provider.createAccount(DateFormat('yyyy-MM-dd').format(selectedDate!), context);
      
      print("Account creation success: $success");
      print("Provider Error After: ${provider.error}");
      print("=== ACCOUNT CREATION DEBUG END ===");
    }
  }
}







// Enhanced Create Account Dialog with Error Handling
class CreateAccountDialog extends StatefulWidget {
  const CreateAccountDialog({super.key});

  @override
  _CreateAccountDialogState createState() => _CreateAccountDialogState();
}

class _CreateAccountDialogState extends State<CreateAccountDialog> {
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF2A2D3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Consumer<AccountProvider>(
          builder: (context, provider, child) {
            print("DEBUG: Consumer rebuilding - error: ${provider.error}, isLoading: ${provider.isLoading}");
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Add New Account',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Date selection container
                GestureDetector(
                  onTap: provider.isLoading ? null : () => _selectDate(context),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1B23),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selectedDate != null
                            ? const Color(0xFF00D4B4)
                            : Colors.white.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: selectedDate != null
                              ? const Color(0xFF00D4B4)
                              : Colors.white.withOpacity(0.5),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          selectedDate != null
                              ? DateFormat('yyyy-MM-dd').format(selectedDate!)
                              : 'Select Date of Birth',
                          style: TextStyle(
                            color: selectedDate != null
                                ? Colors.white
                                : Colors.white.withOpacity(0.5),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Error message display - Always visible for debugging
                Container(
                  margin: const EdgeInsets.only(top: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: provider.error != null && provider.error!.isNotEmpty 
                        ? Colors.red.shade900.withOpacity(0.3)
                        : Colors.blue.shade900.withOpacity(0.3),
                    border: Border.all(color: provider.error != null && provider.error!.isNotEmpty 
                        ? Colors.red.shade600 
                        : Colors.blue.shade600),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'DEBUG INFO:',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Error: ${provider.error ?? "null"}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      Text(
                        'IsLoading: ${provider.isLoading}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      if (provider.error != null && provider.error!.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: Colors.red.shade300,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    provider.error!,
                                    style: TextStyle(
                                      color: Colors.red.shade200,
                                      fontSize: 14,
                                    ),
                                  ),
                                  // Show additional help for BVN errors
                                  if (provider.error!.toLowerCase().contains('bvn') || 
                                      provider.error!.toLowerCase().contains('names'))
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: Text(
                                        'Please ensure the names match exactly with your BVN record.',
                                        style: TextStyle(
                                          color: Colors.amber.shade300,
                                          fontSize: 12,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => provider.setError(null),
                              child: Icon(
                                Icons.close,
                                color: Colors.red.shade300,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: provider.isLoading ? null : () {
                          provider.setError(null); // Clear error when closing
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Cancel',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: selectedDate != null && !provider.isLoading
                            ? () => _createAccount(provider, context)
                            : null,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: selectedDate != null && !provider.isLoading
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFF00D4B4),
                                      Color(0xFF007A6B)
                                    ],
                                  )
                                : null,
                            color: selectedDate != null && !provider.isLoading
                                ? null
                                : Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: provider.isLoading
                              ? const Center(
                                  child: SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                    ),
                                  ),
                                )
                              : const Text(
                                  'Create',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF00D4B4),
              surface: Color(0xFF2A2D3A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _createAccount(AccountProvider provider, BuildContext context) async {
    if (selectedDate != null) {
      // Clear any existing error before attempting to create account
      provider.setError(null);
      
      print("DEBUG: About to create account, current error: ${provider.error}");
      
      await provider.createAccount(
        DateFormat('yyyy-MM-dd').format(selectedDate!), 
        context
      );
      
      print("DEBUG: After create account, error: ${provider.error}");
      print("DEBUG: After create account, isLoading: ${provider.isLoading}");
      
      // Only close dialog if account creation was successful (no error)
      if (provider.error == null || provider.error!.isEmpty) {
        print("DEBUG: No error, closing dialog");
        Navigator.pop(context);
      } else {
        print("DEBUG: Error exists, keeping dialog open: ${provider.error}");
      }
      // If there's an error, the dialog stays open and shows the error
    }
  }
}




// Account Switcher Sheet
class AccountSwitcherSheet extends StatelessWidget {
  final AccountProvider provider;

  const AccountSwitcherSheet({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF2A2D3A),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Switch Account',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...provider.accounts.map(
              (account) => _buildAccountOption(context, account, provider)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildAccountOption(
      BuildContext context, AccountDetails account, AccountProvider provider) {
    final isSelected = provider.currentAccount?.account == account.account;

    return GestureDetector(
      onTap: () {
        provider.switchAccount(account);
        Navigator.pop(context);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF00D4B4).withOpacity(0.1)
              : const Color(0xFF1A1B23),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF00D4B4) : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF00D4B4).withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.account_balance_wallet,
                color: Color(0xFF00D4B4),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.data.accountType??"Tier 2",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    account.account,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF00D4B4),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
