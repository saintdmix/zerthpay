import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
class DataTopupProvider extends ChangeNotifier {
  static const String baseUrl = "${ApiEndpoint.baseUrl}/user";

  // Loading states
  bool _isNetworksLoading = false;
  bool _isBundlesLoading = false;
  bool _isPurchasing = false;

  // Data
  Map<String, String> _networks = {};
  List<DataBundle> _bundles = [];
  String _selectedNetworkId = '';
  String _selectedNetworkName = '';
  DataBundle? _selectedBundle;

  // Error handling
  String _errorMessage = '';

  // Getters
  bool get isNetworksLoading => _isNetworksLoading;
  bool get isBundlesLoading => _isBundlesLoading;
  bool get isPurchasing => _isPurchasing;
  Map<String, String> get networks => _networks;
  List<DataBundle> get bundles => _bundles;
  String get selectedNetworkId => _selectedNetworkId;
  String get selectedNetworkName => _selectedNetworkName;
  DataBundle? get selectedBundle => _selectedBundle;
  String get errorMessage => _errorMessage;

  // Get bearer token - you'll need to implement this based on your auth system
  String? get _bearerToken {
    // Replace this with your actual token retrieval logic
    // return SharedPreferences or your auth service token
    return LocalStorages.getToken()!;
  }

  // Get all networks
  Future<void> getNetworks() async {
    _isNetworksLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/bill-pay/data/'),
        headers: {
          'Authorization': 'Bearer $_bearerToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        _networks = Map<String, String>.from(jsonResponse['data']);
      } else {
        _errorMessage = 'Failed to fetch networks';
      }
    } catch (e) {
      _errorMessage = 'Network error: $e';
    } finally {
      _isNetworksLoading = false;
      notifyListeners();
    }
  }

  // Select network and get bundles
  Future<void> selectNetwork(String networkId, String networkName) async {
    _selectedNetworkId = networkId;
    _selectedNetworkName = networkName;
    _selectedBundle = null;
    _bundles.clear();
    notifyListeners();

    await getBundles(networkId);
  }

  // Get bundles for selected network
  Future<void> getBundles(String serviceCategoryId) async {
    _isBundlesLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/bill-pay/data/select-bundle'),
        headers: {
          'Authorization': 'Bearer $_bearerToken',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'serviceCategoryId': serviceCategoryId,
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final bundlesList = jsonResponse['data'] as List;
        _bundles =
            bundlesList.map((bundle) => DataBundle.fromJson(bundle)).toList();
      } else {
        _errorMessage = 'Failed to fetch bundles';
      }
    } catch (e) {
      _errorMessage = 'Network error: $e';
    } finally {
      _isBundlesLoading = false;
      notifyListeners();
    }
  }

  // Select bundle
  void selectBundle(DataBundle bundle) {
    _selectedBundle = bundle;
    notifyListeners();
  }

  // Purchase bundle
  Future<PurchaseResponse?> purchaseBundle(String phoneNumber, {String? pin}) async {
    if (_selectedBundle == null || _selectedNetworkId.isEmpty) {
      _errorMessage = 'Please select network and bundle first';
      return null;
    }

    _isPurchasing = true;
    _errorMessage = '';
    notifyListeners();

    print("\n=== DATA PURCHASE START ===");
    print("Phone Number: $phoneNumber");
    print("Network ID: $_selectedNetworkId");
    print("Bundle: ${_selectedBundle!.name}");
    print("Amount: ${_selectedBundle!.variationAmount}");
    print("Bundle Code: ${_selectedBundle!.variationCode}");
    print("PIN: ${pin != null && pin.isNotEmpty ? 'Present (${pin.length} digits)' : 'Missing'}");
    print("Base URL: $baseUrl");
    print("Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}");

    try {
      // Use form-encoded format like TV provider
      final bodyString = 'amount=${Uri.encodeComponent(_selectedBundle!.variationAmount)}&bundleCode=${Uri.encodeComponent(_selectedBundle!.variationCode)}&serviceCategoryId=${Uri.encodeComponent(_selectedNetworkId)}&phoneNumber=${Uri.encodeComponent(phoneNumber)}${pin != null && pin.isNotEmpty ? '&pin=${Uri.encodeComponent(pin)}' : ''}';

      print("Request body: ${bodyString.replaceAll(RegExp(r'pin=[^&]*'), 'pin=****')}");

      final response = await http.post(
        Uri.parse('$baseUrl/bill-pay/data/purchase-bundle'),
        headers: {
          'Authorization': 'Bearer $_bearerToken',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: bodyString,
      );

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print("✅ Purchase successful! Response: $jsonResponse");
        return PurchaseResponse.fromJson(jsonResponse['data']);
      } else {
        print("❌ Purchase failed with status: ${response.statusCode}");
        print("Error response: ${response.body}");
        _errorMessage = 'Purchase failed';
        return null;
      }
    } catch (e, stackTrace) {
      print("❌ Purchase error: $e");
      print("Stack trace: $stackTrace");
      _errorMessage = 'Network error: $e';
      return null;
    } finally {
      _isPurchasing = false;
      notifyListeners();
      print("=== DATA PURCHASE END ===");
    }
  }

  // Clear selection
  void clearSelection() {
    _selectedNetworkId = '';
    _selectedNetworkName = '';
    _selectedBundle = null;
    _bundles.clear();
    _errorMessage = '';
    notifyListeners();
  }
}

// Data Bundle Model
class DataBundle {
  final String variationCode;
  final String name;
  final String variationAmount;
  final String fixedPrice;

  DataBundle({
    required this.variationCode,
    required this.name,
    required this.variationAmount,
    required this.fixedPrice,
  });

  factory DataBundle.fromJson(Map<String, dynamic> json) {
    return DataBundle(
      variationCode: json['variation_code'] ?? '',
      name: json['name'] ?? '',
      variationAmount: json['variation_amount'] ?? '',
      fixedPrice: json['fixedPrice'] ?? '',
    );
  }
}

// Purchase Response Model
class PurchaseResponse {
  final String code;
  final String responseDescription;
  final String requestId;
  final String amount;
  final String transactionDate;
  final String purchasedCode;

  PurchaseResponse({
    required this.code,
    required this.responseDescription,
    required this.requestId,
    required this.amount,
    required this.transactionDate,
    required this.purchasedCode,
  });

  factory PurchaseResponse.fromJson(Map<String, dynamic> json) {
    return PurchaseResponse(
      code: json['code'] ?? '',
      responseDescription: json['response_description'] ?? '',
      requestId: json['requestId'] ?? '',
      amount: json['amount'] ?? '',
      transactionDate: json['transaction_date'] ?? '',
      purchasedCode: json['purchased_code'] ?? '',
    );
  }
}
