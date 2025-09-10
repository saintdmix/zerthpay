import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/views/fcmb/fcmbdashboard.dart';

// Provider

class AccountProvider extends ChangeNotifier {
  static const String BASE_URL = ApiEndpoint.mainDomain;

  final List<AccountDetails> _accounts = [];
  AccountDetails? _currentAccount;
  WalletBalance? _currentBalance;
  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String? _error;

  List<AccountDetails> get accounts => _accounts;
  AccountDetails? get currentAccount => _currentAccount;
  WalletBalance? get currentBalance => _currentBalance;
  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  String? get _bearerToken {
    // Replace this with your actual token retrieval logic
    // return SharedPreferences or your auth service token
    return LocalStorages.getToken()!;
  }

  Future<void> fetchWalletBalance() async {
    try {
      final response = await http.get(
        Uri.parse('$BASE_URL/api/wallet-balance'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List && data.isNotEmpty) {
          _currentBalance = WalletBalance.fromJson(data[0]['data']);
        }
      }
    } catch (e) {
      print('Error fetching wallet balance: $e');
    }
    notifyListeners();
  }

  Future<bool> createAccount(String dob, BuildContext context) async {
    print("\n=== PROVIDER CREATE ACCOUNT START ===");
    print("DOB: $dob");
    print("Base URL: $BASE_URL");
    print("Bearer Token: ${_bearerToken != null ? 'Present (${_bearerToken!.length} chars)' : 'Missing'}");
    
    setLoading(true);
    setError(null);

    try {
      const url = '$BASE_URL/api/create-zerthpay-wallet';
      final requestBody = {'dob': dob};
      
      print("Making request to: $url");
      print("Request body: $requestBody");
      
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: json.encode(requestBody),
      );

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        print("✅ Account creation successful!");
        await fetchAccountDetails();
        setError(null);
        setLoading(false);
        
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const FCMBDashboardScreen()),
        );
        return true;
      } else {
        print("❌ Account creation failed with status: ${response.statusCode}");
        
        try {
          final resp = json.decode(response.body);
          print("Parsed error response: $resp");
          
          String errorMessage = "Failed to create account";

          if (resp.containsKey("error")) {
            try {
              final errorString = resp["error"].toString();
              if (errorString.startsWith("API Request Failed: ")) {
                final cleanedError = errorString.replaceFirst("API Request Failed: ", "");
                final errorData = json.decode(cleanedError);
                
                // Extract specific field errors (like BVN validation)
                if (errorData["errors"] != null) {
                  final errors = errorData["errors"];
                  if (errors["bvn"] != null && errors["bvn"].isNotEmpty) {
                    errorMessage = errors["bvn"][0];
                  } else {
                    // Get first error from any field
                    for (var field in errors.keys) {
                      if (errors[field] != null && errors[field].isNotEmpty) {
                        errorMessage = errors[field][0];
                        break;
                      }
                    }
                  }
                } else if (errorData["messages"] != null && errorData["messages"].isNotEmpty) {
                  errorMessage = errorData["messages"][0];
                } else if (errorData["message"] != null) {
                  errorMessage = errorData["message"];
                }
              } else {
                errorMessage = errorString;
              }
            } catch (parseError) {
              errorMessage = resp["message"] ?? resp["error"].toString();
            }
          } else if (resp.containsKey("message")) {
            errorMessage = resp["message"];
          }

          print("Final error message: $errorMessage");
          setError(errorMessage);
        } catch (jsonError) {
          print("Failed to parse JSON response: $jsonError");
          setError("Server returned invalid response: ${response.body}");
        }
      }
    } catch (e, stackTrace) {
      print("❌ Network/Exception error: $e");
      print("Stack trace: $stackTrace");
      String errorMessage = 'Network error: Unable to connect to server. Details: $e';
      setError(errorMessage);
    }

    setLoading(false);
    print("=== PROVIDER CREATE ACCOUNT END ===");
    return false;
  }

// Enhanced error handling for other methods as well
  Future<void> fetchAccountDetails() async {
    print("\n=== FETCH ACCOUNT DETAILS START ===");
    setLoading(true);
    setError(null);

    try {
      const url = '$BASE_URL/api/account-details';
      print("Fetching account details from: $url");
      print("Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}");
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      print("Account details response status: ${response.statusCode}");
      print("Account details response body: ${response.body}");

      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          print("Successfully parsed response: $data");
          
          // Check if response indicates no wallet found
          if (data.containsKey('message') && 
              data['message'].toString().toLowerCase().contains('no wallet')) {
            print("ℹ️ No wallet found - user needs to create account");
            setError(null);
            _currentAccount = null;
            _accounts.clear();
          } else {
            // Parse actual account details
            _currentAccount = AccountDetails.fromJson(data);
            if (!_accounts.any((acc) => acc.account == _currentAccount!.account)) {
              _accounts.add(_currentAccount!);
            }
            await fetchWalletBalance();
            print("✅ Account details fetched successfully");
          }
        } catch (jsonError) {
          print("JSON parsing error: $jsonError");
          // If parsing fails and it's a 'no wallet' message, treat as no wallet
          final data = json.decode(response.body);
          if (data.containsKey('message') && 
              data['message'].toString().toLowerCase().contains('no wallet')) {
            print("ℹ️ No wallet found (parsing failed but message detected)");
            setError(null);
            _currentAccount = null;
            _accounts.clear();
          } else {
            setError('Invalid response format from server');
          }
        }
      } else {
        // Handle non-200 responses
        print("❌ Account details failed with status: ${response.statusCode}");
        
        try {
          final errorBody = json.decode(response.body);
          print("Parsed error response: $errorBody");
          
          // Check if this is a "no wallet found" scenario
          if (response.statusCode == 500 && 
              (errorBody.toString().toLowerCase().contains('no wallet') ||
               errorBody.toString().toLowerCase().contains('wallet not found') ||
               errorBody.toString().toLowerCase().contains('account not found'))) {
            print("ℹ️ No wallet found - user needs to create account");
            setError(null); // Clear error since this is expected for new users
            _currentAccount = null;
            _accounts.clear();
          } else {
            // Handle other errors
            String errorMessage;
            if (response.statusCode == 401) {
              errorMessage = 'Authentication failed. Please log in again.';
            } else if (response.statusCode == 404) {
              errorMessage = 'Account not found.';
            } else {
              errorMessage = errorBody['message'] ?? 'Failed to fetch account details';
            }
            print("Setting error: $errorMessage");
            setError(errorMessage);
          }
        } catch (jsonError) {
          print("Failed to parse error response: $jsonError");
          // Check if response is HTML (server error page)
          if (response.body.trim().startsWith('<!DOCTYPE html>') || 
              response.body.trim().startsWith('<html')) {
            print("ℹ️ Server returned HTML error page, assuming no wallet found");
            setError(null);
            _currentAccount = null;
            _accounts.clear();
          } else if (response.statusCode == 500) {
            print("ℹ️ Assuming no wallet found due to 500 error");
            setError(null);
            _currentAccount = null;
            _accounts.clear();
          } else {
            setError('Server returned an error. Please try again later.');
          }
        }
      }
    } catch (e, stackTrace) {
      print("❌ Network error fetching account details: $e");
      print("Stack trace: $stackTrace");
      setError('Network error: Unable to fetch account details');
    }

    setLoading(false);
    print("=== FETCH ACCOUNT DETAILS END ===");
  }

  Future<void> fetchTransactionHistory(
      String account, String startDate, String endDate) async {
    setLoading(true);
    setError(null);

    try {
      final response = await http.post(
        Uri.parse('$BASE_URL/api/wallet-history'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: json.encode({
          'account': account,
          'start_date': startDate,
          'end_date': endDate,
        }),
      );
      log("this is the response body ${response.body}");
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List && data.isNotEmpty && data[0]['data'] is List) {
          _transactions = (data[0]['data'] as List)
              .map((item) => Transaction.fromJson(item))
              .toList();
        }
      } else {
        log("this isthe error else  from history ${response.body}");

        setError('Failed to fetch transaction history');
      }
    } catch (e) {
      log("this isthe error from history $e");
      setError('Network error: ${e.toString()}');
    }

    setLoading(false);
  }

  Future<void> fetchDetailedTransactionHistory({
    required String account,
    required String startDate,
    required String endDate,
    String? minimumAmount,
    String? maximumAmount,
  }) async {
    setLoading(true);
    setError(null);

    try {
      String url =
          '$BASE_URL/api/wallet-transaction-history?account=$account&start_date=$startDate&end_date=$endDate';
      if (minimumAmount != null) url += '&minimum_amount=$minimumAmount';
      if (maximumAmount != null) url += '&maximum_amount=$maximumAmount';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['data']['data'] is List) {
          _transactions = (data['data']['data'] as List)
              .map((item) => Transaction.fromJson(item))
              .toList();
        }
      } else {
        setError('Failed to fetch detailed transaction history');
      }
    } catch (e) {
      setError('Network error: ${e.toString()}');
    }

    setLoading(false);
  }

  void switchAccount(AccountDetails account) {
    _currentAccount = account;
    fetchWalletBalance();
    notifyListeners();
  }

  Future<Map<String, dynamic>> transferToFCMBWallet({
    required String amount,
    required String pin,
  }) async {
    print("\n=== FCMB WALLET TRANSFER START ===");
    print("Amount: $amount");
    print("PIN: ${pin.isNotEmpty ? 'Present (${pin.length} digits)' : 'Missing'}");
    print("Base URL: $BASE_URL");
    print("Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}");

    try {
      final url = '$BASE_URL/api/user/wallet/transfer-zerthpay-wallet';
      final bodyString = 'amount=${Uri.encodeComponent(amount)}&pin=${Uri.encodeComponent(pin)}';

      print("Making request to: $url");
      print("Request body: ${bodyString.replaceAll(RegExp(r'pin=[^&]*'), 'pin=****')}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: bodyString,
      );

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        print("✅ Transfer successful! Response: $responseData");

        await fetchAccountDetails();
        notifyListeners();
        print("=== FCMB WALLET TRANSFER END ===");
        return responseData;
      } else {
        print("❌ Transfer failed with status: ${response.statusCode}");
        print("Error response: ${response.body}");
        throw Exception('Transfer failed: ${response.body}');
      }
    } catch (e, stackTrace) {
      print("❌ Transfer error: $e");
      print("Stack trace: $stackTrace");
      throw Exception('Transfer error: $e');
    }
  }

  Future<Map<String, dynamic>> transferToFCMBAccount({
    required String amount,
    required String remark,
    required String walletAccount,
    required String pin,
  }) async {
    try {
      const url = '$BASE_URL/api/user/wallet/transfer-wallet';
      
      final finalRemark = remark.isNotEmpty ? remark : 'FCMB Transfer';
      final bodyString = 'amount=${Uri.encodeComponent(amount)}&wallet_account=${Uri.encodeComponent(walletAccount.trim())}&remark=${Uri.encodeComponent(finalRemark)}&pin=${Uri.encodeComponent(pin)}';

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: bodyString,
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        await fetchAccountDetails();
        await _refreshRecentTransactions();
        notifyListeners();
        return responseData;
      } else {
        throw Exception('Transfer failed: ${response.body}');
      }
    } catch (e) {
      throw Exception('Transfer error: $e');
    }
  }

  Future<Map<String, dynamic>> transferToZerthPayWallet({
    required String amount,
    required String pin,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$BASE_URL/api/user/wallet/transfer-wallet-zerthpay'),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: 'amount=${Uri.encodeComponent(amount)}&pin=${Uri.encodeComponent(pin)}',
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        // Refresh account details after successful transfer
        await fetchAccountDetails();
        await _refreshRecentTransactions();

        notifyListeners();
        return responseData;
      } else {
        print("this is the response for fcmb to zerthpay ${response.body}");

        throw Exception('Transfer failed: ${response.body}');
      }
    } catch (e) {
      throw Exception('Transfer error: $e');
    }
  }

  // Fetch available banks
  Future<List<Bank>> fetchBanks() async {
    log("Starting fetchBanks method");
    log("BASE_URL: $BASE_URL");
    log("Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}");

    try {
      const url = '$BASE_URL/api/user/wallet';
      log("Making request to: $url");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      // log("fetchBanks response status: ${response.statusCode}");
      // log("fetchBanks response body: ${response.body}");

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        // log("Parsed response data: $responseData");

        final banksJson = responseData['data']['banks'] ?? [];
        // log("Banks found: ${banksJson.length} banks");
        // log("Banks data: $banksJson");

        final banks = (banksJson as List)
            .map((bankJson) => Bank.fromJson(bankJson))
            .toList();

        // log("Parsed ${banks.length} bank objects");
        return banks;
      } else {
        log("fetchBanks failed with status ${response.statusCode}: ${response.body}");
        throw Exception('Failed to fetch banks: ${response.body}');
      }
    } catch (e, stackTrace) {
      log("Error in fetchBanks: $e");
      log("Stack trace: $stackTrace");
      throw Exception('Error fetching banks: $e');
    }
  }

  // Verify bank account
  Future<Map<String, dynamic>> verifyBankAccount({
    required String accountNumber,
    required String bankCode,
  }) async {
    log("Starting verifyBankAccount method");
    log("Account Number: $accountNumber");
    log("Bank Code: $bankCode");
    log("Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}");

    try {
      const url = '$BASE_URL/api/user/wallet/confirm/account';
      log("Making verification request to: $url");

      final requestBody = {
        'account_number': accountNumber.trim(),
        'bank_code': bankCode,
      };
      log("Request body: $requestBody");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: json.encode(requestBody),
      );

      log("verifyBankAccount response status: ${response.statusCode}");
      log("verifyBankAccount response body: ${response.body}");

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        log("Parsed verification response: $responseData");

        if (responseData['data'] != null &&
            responseData['data']['status'] == 'SUCCESSFUL') {
          log("Account verification successful. Account Name: ${responseData['data']['accountName']}");
          return responseData['data'];
        } else {
          log("Account verification failed. Response data: ${responseData['data']}");
          throw Exception(
              'Account verification failed: ${responseData['data']['message'] ?? responseData['message'] ?? 'Unknown error'}');
        }
      } else {
        log("verifyBankAccount failed with status ${response.statusCode}: ${response.body}");
        throw Exception('Verification failed: ${response.body}');
      }
    } catch (e, stackTrace) {
      log("Error in verifyBankAccount: $e");
      log("Stack trace: $stackTrace");
      throw Exception('Verification error: $e');
    }
  }

  // Transfer to bank
  Future<Map<String, dynamic>> transferToBank({
    required String accountNumber,
    required String amount,
    required String bankCode,
    required String pin,
    String? remark,
  }) async {
    log("Starting transferToBank method");
    log("Account Number: $accountNumber");
    log("Amount: $amount");
    log("Bank Code: $bankCode");
    log("PIN: ${pin.isNotEmpty ? 'Present' : 'Missing'}");
    log("Remark: ${remark ?? 'None'}");
    log("Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}");

    try {
      const url = '$BASE_URL/api/user/wallet/transfer-wallet-bank';
      log("Making transfer request to: $url");
      
      final finalRemark = remark?.isNotEmpty == true ? remark! : 'Transfer to User';
      final bodyString = 'account_number=${Uri.encodeComponent(accountNumber.trim())}&bank_code=${Uri.encodeComponent(bankCode)}&amount=${Uri.encodeComponent(amount)}&remark=${Uri.encodeComponent(finalRemark)}&pin=${Uri.encodeComponent(pin)}';
      log("Request body: ${bodyString.replaceAll(RegExp(r'pin=[^&]*'), 'pin=****')}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $_bearerToken',
          'User-Agent': 'PostmanRuntime/7.32.3',
          'Accept': '*/*',
          'Accept-Encoding': 'gzip, deflate, br',
          'Connection': 'keep-alive',
        },
        body: bodyString,
      );

      log("transferToBank response status: ${response.statusCode}");
      log("transferToBank response body: ${response.body}");

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        log("Transfer successful. Response: $responseData");
        await fetchAccountDetails();
        await _refreshRecentTransactions();
        notifyListeners();
        return responseData;
      } else {
        log("transferToBank failed with status ${response.statusCode}: ${response.body}");
        throw Exception('Transfer failed: ${response.body}');
      }
    } catch (e, stackTrace) {
      log("Error in transferToBank: $e");
      log("Stack trace: $stackTrace");
      throw Exception('Transfer error: $e');
    }
  }

  // Helper method to refresh recent transactions
  Future<void> _refreshRecentTransactions() async {
    if (_currentAccount != null) {
      final now = DateTime.now();
      final thirtyDaysAgo = now.subtract(const Duration(days: 30));

      await fetchTransactionHistory(
        _currentAccount!.account,
        thirtyDaysAgo.toIso8601String().split('T')[0],
        now.toIso8601String().split('T')[0],
      );
    }
  }

  // Helper method to format currency
  String formatCurrency(String amount) {
    if (amount.isEmpty) return '0.00';

    try {
      final number = double.parse(amount);
      return number.toStringAsFixed(2).replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    } catch (e) {
      return amount;
    }
  }

  // Upgrade to Tier 2
  Future<void> upgradeToTier2() async {
    try {
      final response = await http.post(
        Uri.parse('$BASE_URL/api/upgrade-to-tier2'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      if (response.statusCode == 200) {
        await fetchAccountDetails(); // Refresh account data
        notifyListeners();
      } else {
        throw Exception('Failed to upgrade to Tier 2: ${response.body}');
      }
    } catch (e) {
      throw Exception('Tier 2 upgrade error: $e');
    }
  }

  // Upgrade to Tier 3
  Future<void> upgradeToTier3(String utilityBillImagePath) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$BASE_URL/api/upgrade-to-tier3'),
      );
      
      request.headers['Authorization'] = 'Bearer $_bearerToken';
      request.files.add(
        await http.MultipartFile.fromPath(
          'utilityBillImage',
          utilityBillImagePath,
        ),
      );

      final response = await request.send();
      
      if (response.statusCode == 200) {
        await fetchAccountDetails(); // Refresh account data
        notifyListeners();
      } else {
        final responseBody = await response.stream.bytesToString();
        throw Exception('Failed to upgrade to Tier 3: $responseBody');
      }
    } catch (e) {
      throw Exception('Tier 3 upgrade error: $e');
    }
  }

  // Check if user has a wallet and navigate accordingly
  Future<void> checkWalletAndNavigate(BuildContext context) async {
    print("\n=== CHECK WALLET AND NAVIGATE START ===");
    
    await fetchAccountDetails();
    
    if (_currentAccount != null && _accounts.isNotEmpty) {
      print("✅ User has wallet, navigating to dashboard");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const FCMBDashboardScreen()),
      );
    } else {
      print("ℹ️ No wallet found, staying on account creation screen");
      // User stays on the current screen (CreateAccountScreen)
    }
    
    print("=== CHECK WALLET AND NAVIGATE END ===");
  }

  // Method to handle errors consistently
  void handleError(String error) {
    // You can implement your error handling logic here
    // For example, showing a snackbar or logging the error
    print('AccountProvider Error: $error');
    notifyListeners();
  }
}

// Models
class AccountDetails {
  final String status;
  final String account;
  final String name;
  final String bank;
  final int? tier;
  final AccountData data;

  AccountDetails({
    required this.status,
    required this.account,
    required this.name,
    required this.bank,
    this.tier,
    required this.data,
  });

  factory AccountDetails.fromJson(Map<String, dynamic> json) {
    return AccountDetails(
      status: json['status'],
      account: json['account'],
      name: json['name'] ?? '',
      bank: json['bank'] ?? '',
      tier: json['tier'],
      data: AccountData.fromJson(json['data']),
    );
  }
}

class AccountData {
  final int totalCredits;
  final int totalDebits;
  final String? accountType; // Made nullable
  final int debitCount;
  final int creditCount;
  final String account;
  final int tier;

  AccountData({
    required this.totalCredits,
    required this.totalDebits,
    this.accountType, // Made optional
    required this.debitCount,
    required this.creditCount,
    required this.account,
    required this.tier,
  });

  factory AccountData.fromJson(Map<String, dynamic> json) {
    return AccountData(
      totalCredits: json['totalCredits'] ?? 0, // Safe null handling
      totalDebits: json['totalDebits'] ?? 0,
      accountType: json['accountType'] ?? "Tier 2", // Can be null
      debitCount: json['debitCount'] ?? 0,
      creditCount: json['creditCount'] ?? 0,
      account: json['account'] ?? '', // Provide default empty string
      tier: json['tier'] ?? 1, // Default to tier 1
    );
  }
}

class WalletBalance {
  final String accountBalance;
  final String availableBalance;
  final String currency;

  WalletBalance({
    required this.accountBalance,
    required this.availableBalance,
    required this.currency,
  });

  factory WalletBalance.fromJson(Map<String, dynamic> json) {
    return WalletBalance(
      accountBalance: json['accountBalance'],
      availableBalance: json['availableBalance'],
      currency: json['currency'],
    );
  }
}

class Transaction {
  final String transactionType;
  final String accountNo;
  final String? nubanAccountNo;
  final String currency;
  final String amount;
  final String runningBalance;
  final String refNo;
  final String date;

  Transaction({
    required this.transactionType,
    required this.accountNo,
    this.nubanAccountNo,
    required this.currency,
    required this.amount,
    required this.runningBalance,
    required this.refNo,
    required this.date,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      transactionType: json['transactionType'],
      accountNo: json['accountNo'],
      nubanAccountNo: json['nubanAccountNo'],
      currency: json['currency'],
      amount: json['amount'],
      runningBalance: json['runningBalance'],
      refNo: json['refNo'],
      date: json['date'],
    );
  }
}

class Bank {
  final int bankCode;
  final String bankName;
  final String bankShortName;
  final int domBankCode;

  Bank({
    required this.bankCode,
    required this.bankName,
    required this.bankShortName,
    required this.domBankCode,
  });

  factory Bank.fromJson(Map<String, dynamic> json) {
    return Bank(
      bankCode: json['bankCode'] ?? 0,
      bankName: json['bankName'] ?? '',
      bankShortName: json['bankShortName'] ?? '',
      domBankCode: json['domBankCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bankCode': bankCode,
      'bankName': bankName,
      'bankShortName': bankShortName,
      'domBankCode': domBankCode,
    };
  }
}
