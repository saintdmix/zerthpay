import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';

class DepositProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _accountDetails;

  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get accountDetails => _accountDetails;

  String? get _bearerToken {
    // Replace this with your actual token retrieval logic
    // return SharedPreferences or your auth service token
    return LocalStorages.getToken()!;
  }

  Future<void> createStaticAccount() async {
    print('Starting createStaticAccount method');
    print('Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}');
    print('API Endpoint: ${ApiEndpoint.staticAccount}');

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final url = '${ApiEndpoint.staticAccount}';
      print('Making request to: $url');

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      print('createStaticAccount response status: ${response.statusCode}');
      print('createStaticAccount response body: ${response.body}');

      // Parse response regardless of status code
      String cleanResponseBody = response.body;
      int jsonStartIndex = cleanResponseBody.indexOf('{');
      if (jsonStartIndex > 0) {
        cleanResponseBody = cleanResponseBody.substring(jsonStartIndex);
      }

      final responseData = json.decode(cleanResponseBody);
      
      // Check if there's nested success data (API returns 400 but with success data)
      if (responseData['error'] != null && 
          responseData['error']['message'] != null &&
          responseData['error']['message']['success'] != null) {
        // Extract the actual success data and format it properly
        final successData = responseData['error']['message']['success'];
        if (successData['data'] != null) {
          _accountDetails = {
            'wallet': {
              'virtual_account_number': successData['data']['account_number'],
              'virtual_account_name': successData['data']['account_name'],
            }
          };
          print('Account created successfully from nested data: $_accountDetails');
        } else {
          _error = 'Invalid account data received';
        }
      } else if (response.statusCode == 200) {
        _accountDetails = responseData;
        print('Account details set successfully');
      } else {
        print('Request failed with status ${response.statusCode}');
        _error = responseData['message'] ?? 'Failed to create account';
        print('Parsed error message: $_error');
      }
    } catch (e, stackTrace) {
      print('Exception in createStaticAccount: $e');
      print('Stack trace: $stackTrace');
      _error = 'Network error occurred: $e';
    } finally {
      print('createStaticAccount completed. Loading: false, Error: $_error');
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void reset() {
    _accountDetails = null;
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
}
