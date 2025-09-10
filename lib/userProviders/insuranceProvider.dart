// insurance_provider.dart
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';

import 'package:qrpay/model/insuranceModl.dart';

class InsuranceProvider extends ChangeNotifier {
  static const String baseUrl = "${ApiEndpoint.baseUrl}/user";

  bool _isLoading = false;
  bool _isVehicleModelLoading = false;
  bool _isLgaLoading = false;
  bool _isPackageLoading = false;
  bool _isPurchaseLoading = false;

  InsuranceData? _insuranceData;
  List<VehicleModel> _vehicleModels = [];
  List<LgaModel> _lgas = [];
  List<InsurancePackage> _insurancePackages = [];

  String _errorMessage = '';

  // Getters
  bool get isLoading => _isLoading;
  bool get isVehicleModelLoading => _isVehicleModelLoading;
  bool get isLgaLoading => _isLgaLoading;
  bool get isPackageLoading => _isPackageLoading;
  bool get isPurchaseLoading => _isPurchaseLoading;

  InsuranceData? get insuranceData => _insuranceData;
  List<VehicleModel> get vehicleModels => _vehicleModels;
  List<LgaModel> get lgas => _lgas;
  List<InsurancePackage> get insurancePackages => _insurancePackages;
  String? get _bearerToken {
    // Replace this with your actual token retrieval logic
    // return SharedPreferences or your auth service token
    return LocalStorages.getToken()!;
  }

  String get errorMessage => _errorMessage;

  // Get Insurance Providers
  Future<void> getInsuranceProviders() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/insurance'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',

          // Add your authorization headers here if needed
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final insuranceResponse = InsuranceDataResponse.fromJson(jsonData);
        _insuranceData = insuranceResponse.data;
      } else {
        _errorMessage = 'Failed to load insurance data';
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
      if (kDebugMode) {
        print('Insurance Provider Error: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get Vehicle Models
  Future<void> getVehicleModels(String modelCode) async {
    _isVehicleModelLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/insurance/vehicle-model'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',

          // Add your authorization headers here if needed
        },
        body: json.encode({
          'model_code': modelCode,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final vehicleModelResponse = VehicleModelResponse.fromJson(jsonData);
        _vehicleModels = vehicleModelResponse.data;
      } else {
        _errorMessage = 'Failed to load vehicle models';
        _vehicleModels = [];
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
      _vehicleModels = [];
      if (kDebugMode) {
        print('Vehicle Model Error: $e');
      }
    } finally {
      _isVehicleModelLoading = false;
      notifyListeners();
    }
  }

  // Get LGAs
  Future<void> getLgas(String stateCode) async {
    _isLgaLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/insurance/lga'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',

          // Add your authorization headers here if needed
        },
        body: json.encode({
          'state_code': stateCode,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final lgaResponse = LgaResponse.fromJson(jsonData);
        _lgas = lgaResponse.data;
      } else {
        _errorMessage = 'Failed to load LGAs';
        _lgas = [];
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
      _lgas = [];
      if (kDebugMode) {
        print('LGA Error: $e');
      }
    } finally {
      _isLgaLoading = false;
      notifyListeners();
    }
  }

  // Get Insurance Packages
  Future<void> getInsurancePackages(String billType) async {
    _isPackageLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/insurance/get-insurance-packages'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',

          // Add your authorization headers here if needed
        },
        body: json.encode({
          'bill_type': billType,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final packageResponse = InsurancePackageResponse.fromJson(jsonData);
        _insurancePackages = packageResponse.data;
      } else {
        _errorMessage = 'Failed to load insurance packages';
        _insurancePackages = [];
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
      _insurancePackages = [];
      if (kDebugMode) {
        print('Insurance Package Error: $e');
      }
    } finally {
      _isPackageLoading = false;
      notifyListeners();
    }
  }

  // Purchase Insurance
  Future<Map<String, dynamic>?> purchaseInsurance({
    required String billType,
    required String phone,
    required String packageCode,
    required String insuredName,
    required String chasisNumber,
    required String plateNumber,
    required String vehicleMake,
    required String vehicleModel,
    required String vehicleColor,
    required String yearOfMake,
    required String state,
    required String lga,
    required String email,
    required String amount,
    required String pin,
  }) async {
    _isPurchaseLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/insurance/purchase-insurance'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',

          // Add your authorization headers here if needed
        },
        body: json.encode({
          'bill_type': billType,
          'phone': phone,
          'package': packageCode,
          'insured_name': insuredName,
          'chasis_number': chasisNumber,
          'plate_number': plateNumber,
          'vehicle_make': vehicleMake,
          'engine_capacity': "1",
          'vehicle_model': vehicleModel,
          'vehicle_color': vehicleColor,
          'yearOfMake': yearOfMake,
          'state': state,
          'lga': lga,
          'email': email,
          'amount': amount,
          'pin': pin,
        }),
      );
      print("this is the reposne of insurance  ${response.body}");
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData;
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
        return null;
      }
    } catch (e) {
      _errorMessage = 'Error: ${e.toString()}';
      if (kDebugMode) {
        print('Purchase Insurance Error: $e');
      }
      return null;
    } finally {
      _isPurchaseLoading = false;
      notifyListeners();
    }
  }

  // Clear data when needed
  void clearData() {
    _vehicleModels = [];
    _lgas = [];
    _insurancePackages = [];
    notifyListeners();
  }
}
