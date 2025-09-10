import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';

// Education Models
class EducationModel {
  final String key;
  final String name;

  EducationModel({
    required this.key,
    required this.name,
  });

  factory EducationModel.fromJson(String key, String value) {
    return EducationModel(
      key: key,
      name: value,
    );
  }
}

class EducationPayment {
  final String variationCode;
  final String name;
  final String variationAmount;
  final String fixedPrice;

  EducationPayment({
    required this.variationCode,
    required this.name,
    required this.variationAmount,
    required this.fixedPrice,
  });

  factory EducationPayment.fromJson(Map<String, dynamic> json) {
    return EducationPayment(
      variationCode: json['variation_code'] ?? '',
      name: json['name'] ?? '',
      variationAmount: json['variation_amount'] ?? '',
      fixedPrice: json['fixedPrice'] ?? '',
    );
  }
}

class EducationPurchaseResponse {
  final String status;
  final String productName;
  final String uniqueElement;
  final String unitPrice;
  final int quantity;
  final String totalAmount;
  final String transactionId;
  final String purchasedCode;
  final String pin;
  final String responseDescription;
  final String requestId;
  final String transactionDate;

  EducationPurchaseResponse({
    required this.status,
    required this.productName,
    required this.uniqueElement,
    required this.unitPrice,
    required this.quantity,
    required this.totalAmount,
    required this.transactionId,
    required this.purchasedCode,
    required this.pin,
    required this.responseDescription,
    required this.requestId,
    required this.transactionDate,
  });

  factory EducationPurchaseResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final content = data['content'];
    final transactions = content['transactions'];

    return EducationPurchaseResponse(
      status: transactions['status'] ?? '',
      productName: transactions['product_name'] ?? '',
      uniqueElement: transactions['unique_element'] ?? '',
      unitPrice: transactions['unit_price'] ?? '',
      quantity: transactions['quantity'] ?? 0,
      totalAmount: transactions['total_amount'].toString(),
      transactionId: transactions['transactionId'] ?? '',
      purchasedCode: data['purchased_code'] ?? '',
      pin: data['Pin'] ?? '',
      responseDescription: data['response_description'] ?? '',
      requestId: data['requestId'] ?? '',
      transactionDate: data['transaction_date'] ?? '',
    );
  }
}

// Education Provider Class
class EducationProvider with ChangeNotifier {
  static const String baseUrl = "${ApiEndpoint.baseUrl}/user";

  List<EducationModel> _educationProviders = [];
  List<EducationPayment> _educationPayments = [];
  EducationPurchaseResponse? _purchaseResponse;

  bool _isLoading = false;
  bool _isPaymentLoading = false;
  bool _isPurchasing = false;
  String _errorMessage = '';

  // Getters
  List<EducationModel> get educationProviders => _educationProviders;
  List<EducationPayment> get educationPayments => _educationPayments;
  EducationPurchaseResponse? get purchaseResponse => _purchaseResponse;
  bool get isLoading => _isLoading;
  bool get isPaymentLoading => _isPaymentLoading;
  bool get isPurchasing => _isPurchasing;
  String get errorMessage => _errorMessage;

  // Get Bearer Token (You'll need to implement this based on your auth system)
  String? _getBearerToken() {
    // Implement your token retrieval logic here
    // This could be from SharedPreferences, Secure Storage, etc.
    // Return the bearer token
    return LocalStorages.getToken()!;
  }

  // Get Education Providers
  Future<void> getEducationProviders() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final token = _getBearerToken();
      if (token == null) {
        throw Exception('Authentication token not found');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/education'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final data = jsonResponse['data'] as Map<String, dynamic>;

        _educationProviders = data.entries
            .map((entry) => EducationModel.fromJson(entry.key, entry.value))
            .toList();

        _errorMessage = '';
      } else {
        _errorMessage = 'Failed to load education providers';
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get Education Payments
  Future<void> getEducationPayments(String billType) async {
    _isPaymentLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final token = _getBearerToken();
      if (token == null) {
        throw Exception('Authentication token not found');
      }

      final response = await http.post(
        Uri.parse('$baseUrl/education/education-payments'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'bill_type': billType,
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final dataList = jsonResponse['data'] as List;

        _educationPayments =
            dataList.map((item) => EducationPayment.fromJson(item)).toList();

        _errorMessage = '';
      } else {
        _errorMessage = 'Failed to load education payments';
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
    } finally {
      _isPaymentLoading = false;
      notifyListeners();
    }
  }

  // Purchase Education
  Future<bool> purchaseEducation({
    required String payment,
    required String billType,
    required String amount,
    required String phoneNumber,
    required String profileId,
    required String pin,
  }) async {
    _isPurchasing = true;
    _errorMessage = '';
    _purchaseResponse = null;
    notifyListeners();

    try {
      final token = _getBearerToken();
      if (token == null) {
        throw Exception('Authentication token not found');
      }

      final response = await http.post(
        Uri.parse('$baseUrl/education/purchase-education'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'payment': payment,
          'bill_type': billType,
          'amount': amount,
          'phone_number': phoneNumber,
          'profile_id': profileId,
          'pin': pin,
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        _purchaseResponse = EducationPurchaseResponse.fromJson(jsonResponse);
        _errorMessage = '';
        return true;
      } else {
        final errorResponse = json.decode(response.body);
        final errorValue = errorResponse['message']['error'];
        if (errorValue is List) {
          _errorMessage = errorValue.isNotEmpty ? errorValue[0] : 'Purchase failed';
        } else if (errorValue is String) {
          _errorMessage = errorValue;
        } else {
          _errorMessage = 'Purchase failed';
        }
        return false;
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
      return false;
    } finally {
      _isPurchasing = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }

  // Clear purchase response
  void clearPurchaseResponse() {
    _purchaseResponse = null;
    notifyListeners();
  }
}
