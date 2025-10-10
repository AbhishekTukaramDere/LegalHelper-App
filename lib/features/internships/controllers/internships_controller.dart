import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';

class InternshipsController extends GetxController {
  final searchController = TextEditingController();
  final isLoading = false.obs;
  final internships = <Map<String, dynamic>>[].obs;
  final filteredInternships = <Map<String, dynamic>>[].obs;
  final selectedFilter = 'All'.obs;

  final filters = ['All', 'Internship', 'Job', 'Remote', 'On-site'];

  @override
  void onInit() {
    super.onInit();
    loadInternships();
  }

  Future<void> loadInternships() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    internships.value = [
      {
        'id': '1',
        'title': 'Legal Intern',
        'company': 'ABC Law Firm',
        'location': 'Mumbai',
        'type': 'Internship',
        'duration': '3 months',
        'stipend': '₹10,000/month',
        'posted': '2 days ago',
      },
      {
        'id': '2',
        'title': 'Junior Associate',
        'company': 'XYZ Legal Associates',
        'location': 'Delhi',
        'type': 'Job',
        'duration': 'Full-time',
        'stipend': '₹30,000/month',
        'posted': '5 days ago',
      },
      {
        'id': '3',
        'title': 'Legal Research Intern',
        'company': 'LMN Law Chambers',
        'location': 'Remote',
        'type': 'Remote',
        'duration': '6 months',
        'stipend': '₹8,000/month',
        'posted': '1 week ago',
      },
      {
        'id': '4',
        'title': 'Corporate Legal Intern',
        'company': 'Tech Corp India',
        'location': 'Bangalore',
        'type': 'Internship',
        'duration': '4 months',
        'stipend': '₹15,000/month',
        'posted': '3 days ago',
      },
    ];

    filteredInternships.value = internships;
    isLoading.value = false;
  }

  void filterInternships(String filter) {
    selectedFilter.value = filter;

    if (filter == 'All') {
      filteredInternships.value = internships;
    } else {
      filteredInternships.value = internships.where((i) {
        return i['type'] == filter || i['location'] == filter;
      }).toList();
    }
  }

  void searchInternships(String query) {
    if (query.isEmpty) {
      filteredInternships.value = selectedFilter.value == 'All'
          ? internships
          : internships
              .where(
                (i) =>
                    i['type'] == selectedFilter.value ||
                    i['location'] == selectedFilter.value,
              )
              .toList();
      return;
    }

    filteredInternships.value = internships.where((i) {
      return i['title'].toString().toLowerCase().contains(
                query.toLowerCase(),
              ) ||
          i['company'].toString().toLowerCase().contains(query.toLowerCase()) ||
          i['location'].toString().toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  void applyToInternship(String id) {
    Get.snackbar(
      'Application Sent',
      'Your application has been submitted successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.success,
      colorText: AppColors.textWhite,
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
