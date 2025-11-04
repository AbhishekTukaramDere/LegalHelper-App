// lib/core/services/image_service.dart
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

enum ImageSourceType { camera, gallery }

class ImageService extends GetxService {
  final ImagePicker _picker = ImagePicker();
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // 1. Show a dialog to let the user choose Camera or Gallery
  Future<XFile?> pickImage() async {
    final source = await Get.bottomSheet<ImageSourceType>(
      Container(
        color: Get.theme.colorScheme.surface,
        child: SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take Photo'),
                onTap: () => Get.back(result: ImageSourceType.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from Gallery'),
                onTap: () => Get.back(result: ImageSourceType.gallery),
              ),
            ],
          ),
        ),
      ),
    );

    if (source == null) return null;

    if (source == ImageSourceType.camera) {
      return await _picker.pickImage(source: ImageSource.camera);
    } else {
      return await _picker.pickImage(source: ImageSource.gallery);
    }
  }

  // 2. Upload the picked file to Firebase Storage
  Future<String> uploadImage(XFile image, String userId, String path) async {
    try {
      // Create a reference path
      // e.g., users/{userId}/uploads/profile_photo.jpg
      final fileExtension = image.name.split('.').last;
      final fileName =
          '${path}_${DateTime.now().millisecondsSinceEpoch}.$fileExtension';
      final ref = _storage.ref().child('users/$userId/uploads/$fileName');

      // Upload the file
      final uploadTask = await ref.putFile(File(image.path));

      // Get the download URL
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } on FirebaseException catch (e) {
      // This is the real error (e.g., 'unauthorized')
      Get.snackbar(
        'Upload Error',
        'Failed to upload image: ${e.message}',
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
      rethrow; // Re-throw the specific error
    }
  }

  // 3. Combined public method
  Future<String?> pickAndUploadImage(String userId, String path) async {
    final XFile? image = await pickImage();
    if (image == null) return null;

    // Show loading snackbar
    Get.snackbar(
      'Uploading...',
      'Please wait while your image is being uploaded.',
      showProgressIndicator: true,
      snackPosition: SnackPosition.BOTTOM,
      isDismissible: false,
    );

    try {
      final downloadUrl = await uploadImage(image, userId, path);
      Get.back(); // Close the loading snackbar
      return downloadUrl;
    } catch (e) {
      Get.back(); // Close the loading snackbar

      // *** MODIFICATION: Show the error snackbar ***
      // This will now display the "unauthorized" message from Firebase
      Get.snackbar(
        'Upload Failed',
        'Image could not be uploaded. Please check permissions. Error: ${e.toString()}',
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
      // *** END MODIFICATION ***
      return null;
    }
  }
}
