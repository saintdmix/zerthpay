import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:qrpay/backend/services/api_endpoint.dart';

import 'package:qrpay/backend/local_storage/local_storage.dart';

class TvSubscriptionProvider extends ChangeNotifier {
  static const String baseUrl = "${ApiEndpoint.baseUrl}/user";

  // Loading states
  bool _isLoading = false;
  bool _isProviderLoading = false;
  bool _isPackageLoading = false;
  bool _isVerifyLoading = false;
  bool _isSubscribeLoading = false;

  // Data models
  Map<String, String>? _tvProviders;
  List<TvPackage>? _tvPackages;
  TvCardVerification? _cardVerification;

  // Selected values
  String? _selectedProvider;
  String? _selectedPackage;
  String? _selectedPackageName;
  String? _selectedAmount;
  String? _cardNumber;
  String? _customerName;
  String? _currentBouquet;

  // Error handling
  String? _errorMessage;
  String? _successMessage;

  // Access token - you should get this from your auth service
  String _accessToken = LocalStorages.getToken()!;

  // Getters
  bool get isLoading => _isLoading;
  bool get isProviderLoading => _isProviderLoading;
  bool get isPackageLoading => _isPackageLoading;
  bool get isVerifyLoading => _isVerifyLoading;
  bool get isSubscribeLoading => _isSubscribeLoading;

  Map<String, String>? get tvProviders => _tvProviders;
  List<TvPackage>? get tvPackages => _tvPackages;
  TvCardVerification? get cardVerification => _cardVerification;
  void clearVerificationData() {
    _cardVerification = null;
    _customerName = null;
    _currentBouquet = null;
    _errorMessage = null;
    notifyListeners();
  }

  String? get selectedProvider => _selectedProvider;
  String? get selectedPackage => _selectedPackage;
  String? get selectedPackageName => _selectedPackageName;
  String? get selectedAmount => _selectedAmount;
  String? get cardNumber => _cardNumber;
  String? get customerName => _customerName;
  String? get currentBouquet => _currentBouquet;

  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  // Setters
  void setAccessToken(String token) {
    _accessToken = token;
  }

  void setSelectedProvider(String? provider) {
    _selectedProvider = provider;
    _selectedPackage = null;
    _selectedPackageName = null;
    _selectedAmount = null;
    _tvPackages = null;
    _cardVerification = null;
    _customerName = null;
    _currentBouquet = null;
    notifyListeners();
  }

  void setSelectedPackage(
      String? packageCode, String? packageName, String? amount) {
    _selectedPackage = packageCode;
    _selectedPackageName = packageName;
    _selectedAmount = amount;
    notifyListeners();
  }

  void setCardNumber(String? cardNumber) {
    _cardNumber = cardNumber;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearSuccess() {
    _successMessage = null;
    notifyListeners();
  }

  // API Headers
  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $_accessToken',
      };

  Map<String, String> get _formHeaders => {
        'Accept': 'application/json',
        'Authorization': 'Bearer $_accessToken',
      };

  // Get TV Providers
  Future<void> getTvProviders() async {
    _isProviderLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tv'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _tvProviders = Map<String, String>.from(data['data']);
        _errorMessage = null;
      } else {
        final errorData = json.decode(response.body);
        _errorMessage = errorData['message']['error']?.first ??
            'Failed to fetch TV providers';
      }
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
    } finally {
      _isProviderLoading = false;
      notifyListeners();
    }
  }

  // Get TV Packages
  Future<void> getTvPackages(String serviceCategoryId) async {
    _isPackageLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/tv/tv-packages'),
      );

      request.headers.addAll(_formHeaders);
      request.fields['serviceCategoryId'] = serviceCategoryId;

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _tvPackages = (data['data'] as List)
            .map((item) => TvPackage.fromJson(item))
            .toList();
        _errorMessage = null;
      } else {
        final errorData = json.decode(response.body);
        _errorMessage = errorData['message']['error']?.first ??
            'Failed to fetch TV packages';
      }
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
    } finally {
      _isPackageLoading = false;
      notifyListeners();
    }
  }

  // Verify Card Number
  Future<void> verifyCardNumber(
      String serviceCategoryId, String cardNumber) async {
    _isVerifyLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/tv/verify-card-number'),
      );

      request.headers.addAll(_formHeaders);
      request.fields['serviceCategoryId'] = serviceCategoryId;
      request.fields['cardNumber'] = cardNumber;

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _cardVerification = TvCardVerification.fromJson(data['data']);
        _customerName = _cardVerification?.customerName;
        _currentBouquet = _cardVerification?.currentBouquet;
        _errorMessage = null;
        _successMessage =
            data['message']['status'] ?? 'Card verified successfully';
      } else {
        final errorData = json.decode(response.body);
        _errorMessage =
            errorData['message']['error']?.first ?? 'Failed to verify card';
        _cardVerification = null;
        _customerName = null;
        _currentBouquet = null;
      }
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
      _cardVerification = null;
      _customerName = null;
      _currentBouquet = null;
    } finally {
      _isVerifyLoading = false;
      notifyListeners();
    }
  }

  // Subscribe to TV Bundle
  Future<bool> subscribeTvBundle({
    required String currentBundle,
    required String serviceCategoryId,
    required String bundle,
    required String amount,
    required String cardNumber,
    required String pin,
  }) async {
    _isSubscribeLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/tv/subscribe-tv-bundle'),
      );

      request.headers.addAll(_formHeaders);
      request.fields['current_bundle'] = currentBundle;
      request.fields['serviceCategoryId'] = serviceCategoryId;
      request.fields['bundle'] = bundle;
      request.fields['amount'] = amount;
      request.fields['cardNumber'] = cardNumber;
      request.fields['pin'] = pin;

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _successMessage = data['message']?['success']?.first ??
            'Subscription successful';
        _errorMessage = null;
        return true;
      } else {
        final errorData = json.decode(response.body);
        _errorMessage = errorData['message']?['error']?.first ??
            'Subscription failed';
        return false;
      }
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
      return false;
    } finally {
      _isSubscribeLoading = false;
      notifyListeners();
    }
  }

  // Reset all data
  void reset() {
    _isLoading = false;
    _isProviderLoading = false;
    _isPackageLoading = false;
    _isVerifyLoading = false;
    _isSubscribeLoading = false;
    _tvProviders = null;
    _tvPackages = null;
    _cardVerification = null;
    _selectedProvider = null;
    _selectedPackage = null;
    _selectedPackageName = null;
    _selectedAmount = null;
    _cardNumber = null;
    _customerName = null;
    _currentBouquet = null;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }
}

// Data Models
class TvPackage {
  final String variationCode;
  final String name;
  final String variationAmount;
  final String fixedPrice;

  TvPackage({
    required this.variationCode,
    required this.name,
    required this.variationAmount,
    required this.fixedPrice,
  });

  factory TvPackage.fromJson(Map<String, dynamic> json) {
    return TvPackage(
      variationCode: json['variation_code'] ?? '',
      name: json['name'] ?? '',
      variationAmount: json['variation_amount'] ?? '',
      fixedPrice: json['fixedPrice'] ?? '',
    );
  }
}

class TvCardVerification {
  final String customerName;
  final String status;
  final String dueDate;
  final String currentBouquet;
  final String currentBouquetPrice;
  final String currentBouquetCode;
  final String renewalAmount;
  final String customerType;
  final String customerNumber;
  final CommissionDetails? commissionDetails;

  TvCardVerification({
    required this.customerName,
    required this.status,
    required this.dueDate,
    required this.currentBouquet,
    required this.currentBouquetPrice,
    required this.currentBouquetCode,
    required this.renewalAmount,
    required this.customerType,
    required this.customerNumber,
    this.commissionDetails,
  });

  factory TvCardVerification.fromJson(Map<String, dynamic> json) {
    return TvCardVerification(
      customerName: json['Customer_Name'] ?? '',
      status: json['Status'] ?? '',
      dueDate: json['Due_Date'] ?? '',
      currentBouquet: json['Current_Bouquet'] ?? '',
      currentBouquetPrice: json['Current_Bouquet_Price'] ?? '',
      currentBouquetCode: json['Current_Bouquet_Code'] ?? '',
      renewalAmount: json['Renewal_Amount'] ?? '',
      customerType: json['Customer_Type'] ?? '',
      customerNumber: json['Customer_Number'] ?? '',
      commissionDetails: json['commission_details'] != null
          ? CommissionDetails.fromJson(json['commission_details'])
          : null,
    );
  }
}

class CommissionDetails {
  final String? amount;
  final String rate;
  final String rateType;
  final String computationType;
  final String? cappedAt;

  CommissionDetails({
    this.amount,
    required this.rate,
    required this.rateType,
    required this.computationType,
    this.cappedAt,
  });

  factory CommissionDetails.fromJson(Map<String, dynamic> json) {
    return CommissionDetails(
      amount: json['amount'],
      rate: json['rate'] ?? '',
      rateType: json['rate_type'] ?? '',
      computationType: json['computation_type'] ?? '',
      cappedAt: json['capped_at'],
    );
  }
}
