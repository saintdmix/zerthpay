import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';

class ChangePinResponse {
  final List<String> success;

  ChangePinResponse({required this.success});

  factory ChangePinResponse.fromJson(Map<String, dynamic> json) {
    return ChangePinResponse(
      success: List<String>.from(json['success']),
    );
  }
}

// providers/pin_provider.dart

class PinProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _oldPin = '';
  String _newPin = '';
  String _confirmPin = '';
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String get oldPin => _oldPin;
  String get newPin => _newPin;
  String get confirmPin => _confirmPin;
  String? get errorMessage => _errorMessage;

  void setOldPin(String pin) {
    _oldPin = pin;
    _clearError();
    notifyListeners();
  }

  String? _getBearerToken() {
    final token = LocalStorages.getToken();
    if (token == null || token.isEmpty) {
      print("Warning: No valid token found");
      return null;
    }
    return token;
  }

  void setNewPin(String pin) {
    _newPin = pin;
    _clearError();
    notifyListeners();
  }

  void setConfirmPin(String pin) {
    _confirmPin = pin;
    _clearError();
    notifyListeners();
  }

  void _clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  bool _validateInput() {
    if (_oldPin.isEmpty || _oldPin.length != 4) {
      _errorMessage = 'Old PIN must be 4 digits';
      return false;
    }
    if (_newPin.isEmpty || _newPin.length != 4) {
      _errorMessage = 'New PIN must be 4 digits';
      return false;
    }
    if (_confirmPin.isEmpty || _confirmPin.length != 4) {
      _errorMessage = 'Confirm PIN must be 4 digits';
      return false;
    }
    if (_newPin != _confirmPin) {
      _errorMessage = 'New PIN and confirm PIN do not match';
      return false;
    }
    return true;
  }

  Future<bool> changePinProcess() async {
    if (!_validateInput()) {
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    print("this is the token $_getBearerToken");
    try {
      const String baseUrl = ApiEndpoint.baseUrl;
      final response = await http.post(
        Uri.parse('$baseUrl/user/user/reset-pin'),
        headers: {
          'Content-Type': 'application/json',
          // Add authorization header if needed
          'Authorization': 'Bearer ${_getBearerToken() ?? ''}',
        },
        body: jsonEncode({
          'current_pin': _oldPin,
          'pin': _newPin,
          'pin_confirmation': _confirmPin,
        }),
      );
      print("this is th ereposne body for reset pin ${response.body}");
      print("this is th ereposne code for reset pin ${response.statusCode}");

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        final changePinResponse = ChangePinResponse.fromJson(responseData);

        // Clear the form
        _oldPin = '';
        _newPin = '';
        _confirmPin = '';

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Failed to change PIN. Please try again.';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Network error. Please check your connection.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearForm() {
    _oldPin = '';
    _newPin = '';
    _confirmPin = '';
    _errorMessage = null;
    notifyListeners();
  }
}
