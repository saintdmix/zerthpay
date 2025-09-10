import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PassiveLivenessScreen extends StatelessWidget {
  PassiveLivenessScreen({super.key});

  final Rx<XFile?> faceVideo = Rx<XFile?>(null);
  final RxBool isUploading = false.obs;
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Face Verification'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Verify Your Face',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Record a short video of your face to confirm liveness',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            
            Center(
              child: GestureDetector(
                onTap: () => _captureFaceVideo(),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.blue, width: 3),
                    color: Colors.blue.withOpacity(0.1),
                  ),
                  child: Obx(
                    () => faceVideo.value != null
                        ? ClipOval(
                            child: Image.file(
                              File(faceVideo.value!.path),
                              fit: BoxFit.cover,
                              width: 200,
                              height: 200,
                            ),
                          )
                        : const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.videocam, size: 48, color: Colors.blue),
                              SizedBox(height: 8),
                              Text('Tap to record', style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            const Text(
              'Instructions:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            _buildInstructionItem('Look directly at the camera'),
            _buildInstructionItem('Keep your face in the circle'),
            _buildInstructionItem('Move your head slowly left and right'),
            _buildInstructionItem('Keep good lighting on your face'),
            const SizedBox(height: 32),
            
            Obx(
              () => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: faceVideo.value != null && !isUploading.value
                      ? () => _uploadLivenessVerification()
                      : null,
                  child: isUploading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Complete Verification', style: TextStyle(fontSize: 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.blue, size: 20),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Future<void> _captureFaceVideo() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.camera,
        maxDuration: const Duration(seconds: 10),
      );
      
      if (video != null) {
        faceVideo.value = video;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to capture video: ${e.toString()}');
    }
  }

  Future<void> _uploadLivenessVerification() async {
    if (faceVideo.value == null) {
      Get.snackbar('Error', 'Please record a video first');
      return;
    }

    isUploading.value = true;

    try {
      // Simulate API call to Didit passive liveness API
      await Future.delayed(const Duration(seconds: 2));
      
      // Navigate to result screen with success
      Get.offAll(() => const KYCResultScreen(
        isApproved: true,
        message: 'Your identity has been successfully verified!',
      ));
    } catch (e) {
      Get.snackbar('Error', 'Liveness verification failed: ${e.toString()}');
    } finally {
      isUploading.value = false;
    }
  }
}

class KYCResultScreen extends StatelessWidget {
  final bool isApproved;
  final String message;

  const KYCResultScreen({
    super.key,
    required this.isApproved,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isApproved ? Icons.check_circle : Icons.cancel,
                size: 100,
                color: isApproved ? Colors.green : Colors.red,
              ),
              const SizedBox(height: 32),
              Text(
                isApproved ? 'Approved!' : 'Verification Failed',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isApproved ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (isApproved) {
                      Get.back();
                    } else {
                      Get.offAllNamed('/idVerificationScreen');
                    }
                  },
                  child: Text(isApproved ? 'Continue' : 'Try Again'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
