// userProviders/airtimeProvider.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';

class AirtimeProvider extends ChangeNotifier {
  static const String baseUrl = "${ApiEndpoint.baseUrl}/user";

  // State variables
  bool _isNetworkLoading = false;
  bool _isPurchaseLoading = false;
  Map<String, String>? _networks;
  String? _selectedNetwork;
  String? _errorMessage;

  // Getters
  bool get isNetworkLoading => _isNetworkLoading;
  bool get isPurchaseLoading => _isPurchaseLoading;
  Map<String, String>? get networks => _networks;
  String? get selectedNetwork => _selectedNetwork;
  String? get errorMessage => _errorMessage;

  // Get Bearer token from your storage/auth system
  String? get _bearerToken {
    // Replace this with your actual token retrieval method
    // For example: return LocalStorages.getToken();
    return LocalStorages
        .getToken()!; // You'll need to implement this based on your auth system
  }

  // Get all networks
  Future<void> getNetworks() async {
    _isNetworkLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/mobile-topup/automatic-ngn/'),
        headers: {
          'Authorization': 'Bearer ${_bearerToken ?? ''}',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _networks = Map<String, String>.from(data['data']['billType']);
        _errorMessage = null;
      } else {
        _errorMessage = 'Failed to load networks: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Network error: $e';
    } finally {
      _isNetworkLoading = false;
      notifyListeners();
    }
  }

  // Set selected network
  void setSelectedNetwork(String networkKey) {
    _selectedNetwork = networkKey;
    notifyListeners();
  }

  // Purchase airtime
  Future<bool> purchaseAirtime({
    required String serviceCategoryId,
    required String amount,
    required String phoneNumber,
    required String pin,
  }) async {
    _isPurchaseLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/mobile-topup/automatic-ngn/buy-airtime-safe'),
        headers: {
          'Authorization': 'Bearer ${_bearerToken ?? ''}',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'serviceCategoryId': serviceCategoryId,
          'amount': amount,
          'phone_number': phoneNumber,
          'pin': pin,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // Check if the purchase was successful based on your API response structure
        // You might need to adjust this based on your actual API response
        _errorMessage = null;
        return true;
      } else {
        final errorData = json.decode(response.body);
        _errorMessage =
            errorData['message']["error"][0] ?? 'Purchase failed: ${response.statusCode}';
        return false;
      }
    } catch (e) {
      _errorMessage = 'Network error: $e';
      return false;
    } finally {
      _isPurchaseLoading = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Reset provider state
  void reset() {
    _selectedNetwork = null;
    _errorMessage = null;
    notifyListeners();
  }
}
