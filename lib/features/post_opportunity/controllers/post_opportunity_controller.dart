// File: /lib/features/post_opportunity/controllers/post_opportunity_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/job_posting_model.dart';
import 'package:legal_helper/data/repositories/job_posting_repository.dart';
import 'package:legal_helper/data/repositories/auth_repository.dart'; // To get user info

class PostOpportunityController extends GetxController {
  final JobPostingRepository _postingRepository = JobPostingRepository();
  final AuthRepository _authRepository =
      Get.find<AuthRepository>(); // Assuming AuthRepository is registered

  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final companyController =
      TextEditingController(); // Pre-fill with lawyer's name/firm later
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();
  final stipendController = TextEditingController();
  final durationController = TextEditingController();
  final skillsController = TextEditingController();
  final applicationInstructionsController = TextEditingController();

  final Rx<PostingType> selectedPostingType = PostingType.internship.obs;
  final Rx<LocationType> selectedLocationType = LocationType.onSite.obs;
  final Rxn<DateTime> selectedDeadline = Rxn<DateTime>();

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Pre-fill company name if user is logged in
    final currentUser = _authRepository.currentFirebaseUser;
    if (currentUser != null) {
      companyController.text =
          currentUser.displayName ?? 'My Firm/Organization';
    }
    // Update location field visibility based on location type
    ever(selectedLocationType, (locationType) {
      if (locationType == LocationType.remote) {
        locationController.text = 'Remote'; // Set text for remote
      } else if (locationController.text == 'Remote') {
        locationController.clear(); // Clear if switching away from remote
      }
    });
  }

  String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  void selectDeadline(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDeadline.value ??
          DateTime.now().add(const Duration(days: 14)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now()
          .add(const Duration(days: 365 * 2)), // Allow up to 2 years
    );
    if (picked != null && picked != selectedDeadline.value) {
      selectedDeadline.value = picked;
    }
  }

  Future<void> submitPosting() async {
    if (formKey.currentState?.validate() ?? false) {
      isLoading.value = true;
      try {
        final currentUser = _authRepository.currentFirebaseUser;
        if (currentUser == null) {
          throw Exception('User not logged in.');
        }

        final newPosting = JobPostingModel(
          id: '', // Firestore generates ID
          title: titleController.text.trim(),
          companyName: companyController.text.trim(),
          description: descriptionController.text.trim(),
          location: locationController.text.trim(),
          postingType: selectedPostingType.value,
          locationType: selectedLocationType.value,
          stipendOrSalary: stipendController.text.trim().isNotEmpty
              ? stipendController.text.trim()
              : null,
          duration: durationController.text.trim().isNotEmpty
              ? durationController.text.trim()
              : null,
          postedDate: DateTime.now(),
          applicationDeadline: selectedDeadline.value,
          requiredSkills: skillsController.text.trim().isNotEmpty
              ? skillsController.text.trim()
              : null,
          applicationInstructions:
              applicationInstructionsController.text.trim().isNotEmpty
                  ? applicationInstructionsController.text.trim()
                  : null,
          posterUid: currentUser.uid,
          // posterRole: 'lawyer', // Or fetch from storage if needed
        );

        await _postingRepository.addPosting(newPosting);

        Get.back(); // Go back after successful posting
        Get.snackbar(
          'Success',
          'Opportunity posted successfully!',
          backgroundColor: AppColors.success,
          colorText: AppColors.textWhite,
          snackPosition: SnackPosition.BOTTOM,
        );
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to post opportunity: ${e.toString()}',
          backgroundColor: AppColors.error,
          colorText: AppColors.textWhite,
          snackPosition: SnackPosition.BOTTOM,
        );
      } finally {
        isLoading.value = false;
      }
    } else {
      Get.snackbar(
        'Validation Error',
        'Please fill all required fields correctly.',
        backgroundColor: AppColors.warning,
        colorText: AppColors.textWhite,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    companyController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    stipendController.dispose();
    durationController.dispose();
    skillsController.dispose();
    applicationInstructionsController.dispose();
    super.onClose();
  }
}
