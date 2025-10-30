// File: /lib/features/lawyer_directory/controllers/lawyer_directory_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/features/lawyer_directory/controllers/lawyer_profile_controller.dart';
import '../../../data/models/lawyer_model.dart';
import '../../../routes/app_routes.dart'; // Import routes

class LawyerDirectoryController extends GetxController {
  final searchController = TextEditingController();
  final isLoading = false.obs;
  final lawyers = <LawyerModel>[].obs;
  final filteredLawyers = <LawyerModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadLawyers();
  }

  Future<void> loadLawyers() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1)); // Simulate loading
    // Updated hardcoded data
    lawyers.value = [
      LawyerModel(
        id: '1',
        name: 'Adv. Rajesh Kumar',
        specialization: 'Criminal Law',
        city: 'Mumbai',
        experience: 15,
        rating: 4.8,
        cases: 245,
        phone: '+919876543210',
        email: 'rajesh.kumar@lawfirm.com',
        address: '12B, Legal Towers, Fort, Mumbai',
        bio:
            'Experienced criminal lawyer with a focus on bail matters and trials. Practicing since 2010.',
        photoUrl:
            'https://example.com/rajesh.jpg', // Replace with actual URLs if available
      ),
      LawyerModel(
        id: '2',
        name: 'Adv. Priya Sharma',
        specialization: 'Family Law',
        city: 'Delhi',
        experience: 10,
        rating: 4.6,
        cases: 178,
        phone: '+919123456789',
        email: 'priya.sharma@legal.in',
        address: 'Suite 404, Justice Hub, Connaught Place, Delhi',
        bio:
            'Specializes in divorce, child custody, and maintenance cases. Empathetic and result-oriented approach.',
      ),
      LawyerModel(
        id: '3',
        name: 'Adv. Amit Patel',
        specialization: 'Corporate Law',
        city: 'Pune',
        experience: 12,
        rating: 4.9,
        cases: 312,
        email: 'amit.patel@corporatelegal.co',
        address: '5th Floor, Business Central, Hinjewadi, Pune',
        bio:
            'Expertise in corporate structuring, mergers & acquisitions, and compliance. Advisor to several tech startups.',
      ),
      LawyerModel(
        id: '4',
        name: 'Adv. Sneha Desai',
        specialization: 'Civil Law',
        city: 'Bangalore',
        experience: 8,
        rating: 4.5,
        cases: 156,
        phone: '+918887776665',
        email: 'sneha.d@desailaw.org',
        address: 'Office #10, Prestige Plaza, MG Road, Bangalore',
        bio:
            'Handles property disputes, contract breaches, and recovery suits. Known for meticulous case preparation.',
      ),
      // Add more lawyers as needed
    ];
    filteredLawyers.value = lawyers; // Initialize filtered list
    isLoading.value = false;
  }

  void searchLawyers(String query) {
    if (query.isEmpty) {
      filteredLawyers.value = lawyers;
      return;
    }
    // Filter logic remains the same
    filteredLawyers.value = lawyers.where((l) {
      final lowerQuery = query.toLowerCase();
      return l.name.toLowerCase().contains(lowerQuery) ||
          l.specialization.toLowerCase().contains(lowerQuery) ||
          l.city.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  // --- Navigation Action ---
  void viewProfile(LawyerModel lawyer) {
    // Navigate to the Lawyer Profile screen, passing the lawyer object
    Get.toNamed(Routes.LAWYER_PROFILE, arguments: lawyer);
  }

  // --- Contact Action (Example: Show Dialog) ---
  void showContactInfo(LawyerModel lawyer) {
    Get.defaultDialog(
      title: "Contact ${lawyer.name}",
      titlePadding: const EdgeInsets.only(top: 20, bottom: 10),
      contentPadding: const EdgeInsets.all(20),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (lawyer.phone != null && lawyer.phone!.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.phone),
              title: Text(lawyer.phone!),
              onTap: () {
                Get.find<LawyerProfileController>().lawyer.value =
                    lawyer; // Temporarily set for action
                Get.find<LawyerProfileController>().makePhoneCall();
                // Get.back(); // Optional: close dialog after initiating call
              },
            ),
          if (lawyer.email != null && lawyer.email!.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.email),
              title: Text(lawyer.email!),
              onTap: () {
                Get.find<LawyerProfileController>().lawyer.value =
                    lawyer; // Temporarily set for action
                Get.find<LawyerProfileController>().sendEmail();
                // Get.back(); // Optional: close dialog after initiating email
              },
            ),
          if (lawyer.address != null && lawyer.address!.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.location_on),
              title: Text(lawyer.address!),
              onTap: () {
                Get.find<LawyerProfileController>().lawyer.value =
                    lawyer; // Temporarily set for action
                Get.find<LawyerProfileController>().openMap();
              },
            ),
          if (lawyer.phone == null &&
              lawyer.email == null &&
              lawyer.address == null)
            const Text("No contact information available."),
        ],
      ),
      confirm: TextButton(
        onPressed: () => Get.back(),
        child: const Text("Close"),
      ),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
