import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';

class BankTransferScreen extends StatefulWidget {
  const BankTransferScreen({Key? key}) : super(key: key);

  @override
  _BankTransferScreenState createState() => _BankTransferScreenState();
}

class _BankTransferScreenState extends State<BankTransferScreen>
    with TickerProviderStateMixin {
  final TextEditingController _accountNumberController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _remarkController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _bankSearchController = TextEditingController();
  
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  List<Bank> _banks = [];
  List<Bank> _filteredBanks = [];
  Bank? _selectedBank;
  Map<String, dynamic>? _accountDetails;
  bool _isLoadingBanks = false;
  bool _isVerifyingAccount = false;
  bool _isTransferring = false;
  bool _showPinInput = false;

  @override
  void initState() {
    super.initState();
    // Ensure all loading states are false on init
    _isLoadingBanks = false;
    _isVerifyingAccount = false;
    _isTransferring = false;
    _showPinInput = false;

    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: _animationController, curve: Curves.easeOutCubic));

    _animationController.forward();
    _fetchBanks();
    
    // Listen to account number changes
    _accountNumberController.addListener(_onAccountNumberChanged);
    // Listen to amount changes for button activation
    _amountController.addListener(() => setState(() {}));
    // Listen to bank search changes
    _bankSearchController.addListener(_filterBanks);
  }

Future<void> _verifyAccountNumber() async {
  setState(() {
    _isVerifyingAccount = true;
  });

  try {
    print('Selected Bank: ${_selectedBank!.bankName}');
    print('Bank Code: ${_selectedBank!.bankCode}');
    print('Dom Bank Code: ${_selectedBank!.domBankCode}');
    print('Account Number: ${_accountNumberController.text}');
    
    final accountDetails = await context.read<AccountProvider>().verifyBankAccount(
      accountNumber: _accountNumberController.text,
      bankCode: _selectedBank!.bankCode.toString(),
    );
    
    setState(() {
      _accountDetails = accountDetails;
    });
  } catch (e) {
    _showErrorDialog('Failed to verify account: $e');
    setState(() {
      _accountDetails = null;
    });
  } finally {
    setState(() {
      _isVerifyingAccount = false;
    });
  }
}
  @override
  void dispose() {
    _animationController.dispose();
    _accountNumberController.dispose();
    _amountController.dispose();
    _remarkController.dispose();
    _pinController.dispose();
    _bankSearchController.dispose();
    super.dispose();
  }

  void _onAccountNumberChanged() {
    String accountNumber = _accountNumberController.text;
    if (accountNumber.length == 10 && _selectedBank != null) {
      _verifyAccountNumber();
    } else {
      setState(() {
        _accountDetails = null;
        _showPinInput = false;
        _isTransferring = false;
      });
    }
  }

  void _resetTransferState() {
    setState(() {
      _isTransferring = false;
      _showPinInput = false;
      _pinController.clear();
    });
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
Future<void> _fetchBanks() async {
  if (_banks.isNotEmpty) return; // Don't fetch if already loaded
  
  setState(() {
    _isLoadingBanks = true;
  });

  try {
    final banks = await context.read<AccountProvider>().fetchBanks();
    setState(() {
      _banks = banks;
      _filteredBanks = banks;
    });
  } catch (e) {
    _showErrorDialog('Failed to load banks: $e');
  } finally {
    setState(() {
      _isLoadingBanks = false;
    });
  }
}

void _filterBanks() {
  String query = _bankSearchController.text.toLowerCase();
  setState(() {
    _filteredBanks = _banks.where((bank) => 
      bank.bankName.toLowerCase().contains(query)
    ).toList();
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _getBackgroundColor(context),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: SafeArea(
                child: Column(
                  children: [
                    _buildHeader(),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _buildTransferCard(),
                            const SizedBox(height: 24),
                            _buildBankSelection(),
                            const SizedBox(height: 20),
                            _buildAccountNumberSection(),
                            if (_accountDetails != null) ...[
                              const SizedBox(height: 20),
                              _buildAccountVerification(),
                            ],
                            const SizedBox(height: 20),
                            _buildAmountSection(),
                            const SizedBox(height: 20),
                            _buildRemarkSection(),
                            if (_showPinInput) ...[
                              const SizedBox(height: 20),
                              _buildPinSection(),
                            ],
                            const SizedBox(height: 32),
                            _buildTransferButton(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _getCardColor(context),
                borderRadius: BorderRadius.circular(12),
                boxShadow: Theme.of(context).brightness == Brightness.light
                    ? [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                Icons.arrow_back_ios,
                color: _getTextColor(context),
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'Bank Transfer',
            style: TextStyle(
              color: _getTextColor(context),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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
              Icons.account_balance_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Transfer to Bank',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Send money to any Nigerian bank account',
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

  Widget _buildBankSelection() {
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
            'Select Bank',
            style: TextStyle(
              color: _getTextColor(context),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: _showBankPicker,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _getBackgroundColor(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF00D4B4).withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.account_balance,
                    color: const Color(0xFF00D4B4),
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _selectedBank != null
                          ? _selectedBank!.bankName
                          : 'Choose a bank',
                      style: TextStyle(
                        color: _selectedBank != null
                            ? _getTextColor(context)
                            : _getSecondaryTextColor(context),
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: _getSecondaryTextColor(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountNumberSection() {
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
            'Account Number',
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
              controller: _accountNumberController,
              keyboardType: TextInputType.number,
              maxLength: 10,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: TextStyle(
                color: _getTextColor(context),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.account_box,
                  color: const Color(0xFF00D4B4),
                  size: 20,
                ),
                suffixIcon: _isVerifyingAccount
                    ? Container(
                        padding: const EdgeInsets.all(12),
                        child: const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Color(0xFF00D4B4),
                            strokeWidth: 2,
                          ),
                        ),
                      )
                    : null,
                hintText: 'Enter 10-digit account number',
                hintStyle: TextStyle(
                  color: _getSecondaryTextColor(context),
                  fontSize: 16,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
                counterText: '',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountVerification() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.green.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Account Verified',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _accountDetails!['accountName'],
                  style: TextStyle(
                    color: _getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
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
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRemarkSection() {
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
          Row(
            children: [
              Text(
                'Remark',
                style: TextStyle(
                  color: _getTextColor(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '(Optional)',
                style: TextStyle(
                  color: _getSecondaryTextColor(context),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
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
              controller: _remarkController,
              style: TextStyle(
                color: _getTextColor(context),
                fontSize: 16,
              ),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.message_outlined,
                  color: const Color(0xFF00D4B4),
                  size: 20,
                ),
                hintText: 'Enter transfer description',
                hintStyle: TextStyle(
                  color: _getSecondaryTextColor(context),
                  fontSize: 16,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF00D4B4).withOpacity(0.3),
        ),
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
          Row(
            children: [
              Icon(
                Icons.security,
                color: const Color(0xFF00D4B4),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Enter Transaction PIN',
                style: TextStyle(
                  color: _getTextColor(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(4, (index) {
              return Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: _getBackgroundColor(context),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _pinController.text.length > index
                        ? const Color(0xFF00D4B4)
                        : const Color(0xFF00D4B4).withOpacity(0.2),
                  ),
                ),
                child: Center(
                  child: _pinController.text.length > index
                      ? Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xFF00D4B4),
                            shape: BoxShape.circle,
                          ),
                        )
                      : null,
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          _buildPinKeypad(),
        ],
      ),
    );
  }

  Widget _buildPinKeypad() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 3,
      childAspectRatio: 1.5,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (int i = 1; i <= 9; i++) _buildPinKey(i.toString()),
        _buildPinKey(''),
        _buildPinKey('0'),
        _buildPinKey('⌫', isBackspace: true),
      ],
    );
  }

  Widget _buildPinKey(String value, {bool isBackspace = false}) {
    return GestureDetector(
      onTap: () {
        if (value.isEmpty) return;
        
        if (isBackspace) {
          if (_pinController.text.isNotEmpty) {
            _pinController.text = _pinController.text.substring(0, _pinController.text.length - 1);
          }
        } else {
          if (_pinController.text.length < 4) {
            _pinController.text += value;
          }
        }
        setState(() {});
      },
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: value.isEmpty ? Colors.transparent : _getBackgroundColor(context),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              color: _getTextColor(context),
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransferButton() {
    bool canTransfer = _selectedBank != null &&
        _accountNumberController.text.length == 10 &&
        _accountDetails != null &&
        _amountController.text.isNotEmpty &&
        double.tryParse(_amountController.text) != null &&
        double.parse(_amountController.text) > 0 &&
        (!_showPinInput || _pinController.text.length == 4);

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
          onTap: canTransfer && !_isTransferring ? _handleTransfer : null,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            alignment: Alignment.center,
            child: _isTransferring
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    _showPinInput ? 'Complete Transfer' : 'Continue',
                    style: const TextStyle(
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

  void _showBankPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          bool modalLoading = _banks.isEmpty;
          
          // Fetch banks if not loaded
          if (_banks.isEmpty) {
            context.read<AccountProvider>().fetchBanks().then((banks) {
              _banks = banks;
              _filteredBanks = banks;
              setModalState(() {}); // Rebuild modal when banks are loaded
            }).catchError((error) {
              // Handle error if needed
              print('Error loading banks: $error');
              setModalState(() {});
            });
          }
          
          return Container(
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: BoxDecoration(
              color: _getCardColor(context),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: _getSecondaryTextColor(context),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Select Bank',
                        style: TextStyle(
                          color: _getTextColor(context),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: _getBackgroundColor(context),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF00D4B4).withOpacity(0.2),
                          ),
                        ),
                        child: TextField(
                          controller: _bankSearchController,
                          style: TextStyle(
                            color: _getTextColor(context),
                            fontSize: 16,
                          ),
                          decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.search,
                              color: const Color(0xFF00D4B4),
                              size: 20,
                            ),
                            hintText: 'Search banks...',
                            hintStyle: TextStyle(
                              color: _getSecondaryTextColor(context),
                              fontSize: 16,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(16),
                          ),
                          onChanged: (value) {
                            String query = value.toLowerCase();
                            setModalState(() {
                              _filteredBanks = _banks.where((bank) => 
                                bank.bankName.toLowerCase().contains(query)
                              ).toList();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: modalLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF00D4B4),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _filteredBanks.length,
                          itemBuilder: (context, index) {
                            final bank = _filteredBanks[index];
                            return ListTile(
                              leading: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF00D4B4).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.account_balance,
                                  color: Color(0xFF00D4B4),
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                bank.bankName,
                                style: TextStyle(
                                  color: _getTextColor(context),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              onTap: () {
                                setState(() {
                                  _selectedBank = bank;
                                  _accountDetails = null;
                                  _accountNumberController.clear();
                                  _bankSearchController.clear();
                                  _filteredBanks = _banks;
                                });
                                Navigator.pop(context);
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
// Replace the _handleTransfer method in ZerthPayTransferScreen with this:

Future<void> _handleTransfer() async {
  if (!_showPinInput) {
    setState(() {
      _showPinInput = true;
    });
    return;
  }

  setState(() {
    _isTransferring = true;
  });

  try {
    print('Transfer - Selected Bank: ${_selectedBank!.bankName}');
    print('Transfer - Bank Code: ${_selectedBank!.bankCode}');
    print('Transfer - Dom Bank Code: ${_selectedBank!.domBankCode}');
    print('Transfer - Using bankCode: ${_selectedBank!.bankCode.toString()}');
    
    await context.read<AccountProvider>().transferToBank(
      accountNumber: _accountNumberController.text,
      amount: _amountController.text,
      bankCode: _selectedBank!.bankCode.toString(),
      remark: _remarkController.text.isEmpty ? null : _remarkController.text,
      pin: _pinController.text,
    );

    _showSuccessDialog();
  } catch (e) {
    _showErrorDialog('Transfer failed: $e');
  } finally {
    setState(() {
      _isTransferring = false;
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
                '₦${_amountController.text} has been sent to ${_accountDetails!['accountName']} successfully.',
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