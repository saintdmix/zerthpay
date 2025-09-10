import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';

class ElectricityProvider extends ChangeNotifier {
  static const String baseUrl = "${ApiEndpoint.baseUrl}/user";

  // Loading states
  bool _isProviderLoading = false;
  bool _isVerifying = false;
  bool _isPaying = false;
  String? get _bearerToken {
    // Replace this with your actual token retrieval logic
    // return SharedPreferences or your auth service token
    return LocalStorages.getToken()!;
  }

  // Data
  Map<String, String> _electricityProviders = {};
  Map<String, dynamic> _meterVerificationData = {};

  // Getters
  bool get isProviderLoading => _isProviderLoading;
  bool get isVerifying => _isVerifying;
  bool get isPaying => _isPaying;
  Map<String, String> get electricityProviders => _electricityProviders;
  Map<String, dynamic> get meterVerificationData => _meterVerificationData;

  // Get electricity providers
  Future<void> getElectricityProviders() async {
    _isProviderLoading = true;
    notifyListeners();

    try {
  
      
      print("i am inside electricity");
      final response = await http.get(
        Uri.parse('$baseUrl/bill-pay/electricity/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',

          // Add your authorization header here if needed
          // 'Authorization': 'Bearer $token',
        },
      );
      print("this is the electricity response ${response.body.toString()}");
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['data'] != null) {
          _electricityProviders = Map<String, String>.from(data['data']);
        }
      } else {
        throw Exception('Failed to load electricity providers');
      }
    } catch (e) {
      debugPrint('Error getting electricity providers: $e');
      // You might want to show a snackbar or handle error here
    } finally {
      _isProviderLoading = false;
      notifyListeners();
    }
  }

  // Verify meter number
  // Verify meter number
Future<bool> verifyMeterNumber({
  required String meterNumber,
  required String serviceCategoryId,
  required String meterType,
}) async {
  _isVerifying = true;
  _meterVerificationData = {};
  notifyListeners();

  try {
    print("this is what i am passing $meterNumber, $serviceCategoryId , $meterType");

    final response = await http.post(
      Uri.parse('$baseUrl/bill-pay/electricity/verify-meter'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_bearerToken',
      },
      body: json.encode({
        'meterNumber': meterNumber,
        'serviceCategoryId': serviceCategoryId,
        'meter_type': meterType,
      }),
    );

    print("this is the response of verify electricity ${response.body}");

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      // Check if data exists and WrongBillersCode is false
      if (data['data'] != null && 
          data['data']['WrongBillersCode'] == false) {
        _meterVerificationData = data['data'];
        return true;
      } else {
        // Handle wrong meter number case
        _meterVerificationData = {};
        return false;
      }
    }
    return false;
  } catch (e) {
    debugPrint('Error verifying meter: $e');
    return false;
  } finally {
    _isVerifying = false;
    notifyListeners();
  }
}

  // Pay electricity bill
  Future<bool> payElectricityBill({
    required String serviceCategoryId,
    required String amount,
    required String meterNumber,
    required String vendType,
    required String pin,
  }) async {
    _isPaying = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/bill-pay/electricity/pay-utility'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',

          // Add your authorization header here if needed
          // 'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'serviceCategoryId': serviceCategoryId,
          'amount': amount,
          'meterNumber': meterNumber,
          'vendType': vendType,
          'pin': pin,
        }),
      );


      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // Handle successful payment
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error paying electricity bill: $e');
      return false;
    } finally {
      _isPaying = false;
      notifyListeners();
    }
  }

  // Clear verification data
  void clearVerificationData() {
    _meterVerificationData = {};
    notifyListeners();
  }
}
