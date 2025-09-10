import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class IDVerificationController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  
  // Observable variables
  var isLoading = false.obs;
  var isUploading = false.obs;
  var idFrontImage = Rxn<XFile>();
  var idBackImage = Rxn<XFile>();
  var extractedData = {}.obs;

  // Getters
  bool get isIDScanned =>
      idFrontImage.value != null && idBackImage.value != null;

  // Capture ID Front
  Future<void> captureIDFront() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxWidth: 1920,
        maxHeight: 1080,
      );
      
      if (image != null) {
        idFrontImage.value = image;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to capture ID front: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Capture ID Back
  Future<void> captureIDBack() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxWidth: 1920,
        maxHeight: 1080,
      );
      
      if (image != null) {
        idBackImage.value = image;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to capture ID back: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Upload ID verification to Didit API
  Future<void> uploadIDVerification() async {
    if (!isIDScanned) {
      Get.snackbar(
        'Error',
        'Please scan both sides of your ID',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isUploading.value = true;

    try {
      // Simulate API call to Didit API
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock successful response
      extractedData.value = {
        'first_name': 'John',
        'last_name': 'Doe',
        'document_number': 'A12345678',
        'date_of_birth': '1990-01-01',
        'expiry_date': '2025-12-31',
      };
      
      Get.snackbar(
        'Success',
        'ID verification completed successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      
      // Navigate to next step (passive liveness)
      Get.toNamed('/passiveLivenessScreen');
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to upload ID: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isUploading.value = false;
    }
  }
}
