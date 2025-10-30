// File: /lib/features/lawyer_directory/controllers/lawyer_profile_controller.dart

import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:url_launcher/url_launcher.dart'; // Import url_launcher
import '../../../data/models/lawyer_model.dart'; // Import model

class LawyerProfileController extends GetxController {
  // Use Rxn to allow null initially before data is loaded via arguments
  final Rxn<LawyerModel> lawyer = Rxn<LawyerModel>();

  @override
  void onInit() {
    super.onInit();
    // Retrieve the LawyerModel passed as arguments during navigation
    if (Get.arguments is LawyerModel) {
      lawyer.value = Get.arguments as LawyerModel;
    } else {
      // Handle error: No lawyer data passed
      Get.snackbar(
        'Error',
        'Could not load lawyer profile.',
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
      // Optionally navigate back
      // Get.back();
    }
  }

  // --- Actions ---

  // Function to initiate a phone call
  Future<void> makePhoneCall() async {
    if (lawyer.value?.phone != null && lawyer.value!.phone!.isNotEmpty) {
      final Uri launchUri = Uri(
        scheme: 'tel',
        path: lawyer.value!.phone!,
      );
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        _showErrorSnackbar('Could not launch phone dialer.');
      }
    } else {
      _showErrorSnackbar('Phone number not available.');
    }
  }

  // Function to compose an email
  Future<void> sendEmail() async {
    if (lawyer.value?.email != null && lawyer.value!.email!.isNotEmpty) {
      final Uri launchUri = Uri(
        scheme: 'mailto',
        path: lawyer.value!.email!,
        query:
            'subject=Legal Inquiry via LegalHelper App', // Optional pre-filled subject
      );
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        _showErrorSnackbar('Could not launch email app.');
      }
    } else {
      _showErrorSnackbar('Email address not available.');
    }
  }

  // Function to show location on map (if address exists)
  Future<void> openMap() async {
    if (lawyer.value?.address != null && lawyer.value!.address!.isNotEmpty) {
      // Try to encode the address for a map query
      String query = Uri.encodeComponent(lawyer.value!.address!);
      // Universal map URI (should work on both iOS and Android)
      final Uri mapUri = Uri.parse("https://maps.google.com/maps?q=$query");

      if (await canLaunchUrl(mapUri)) {
        await launchUrl(mapUri);
      } else {
        _showErrorSnackbar('Could not open map application.');
      }
    } else {
      _showErrorSnackbar('Address not available.');
    }
  }

  // Helper for showing error messages
  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Action Failed',
      message,
      backgroundColor: AppColors.warning,
      colorText: AppColors.textWhite,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
