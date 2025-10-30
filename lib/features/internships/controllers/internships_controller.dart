// File: /lib/features/internships/controllers/internships_controller.dart

import 'dart:async'; // For StreamSubscription
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/job_posting_model.dart'; // Import Job Posting Model
import 'package:legal_helper/data/repositories/job_posting_repository.dart';
import 'package:url_launcher/url_launcher.dart'; // Import Repository

class InternshipsController extends GetxController {
  final JobPostingRepository _postingRepository =
      JobPostingRepository(); // Instantiate repository
  StreamSubscription? _postingsSubscription; // To manage the Firestore stream

  final searchController = TextEditingController();
  final isLoading = true.obs; // Start as true since we fetch data initially
  final allPostings = <JobPostingModel>[].obs; // Store all fetched postings
  final filteredPostings = <JobPostingModel>[].obs; // Postings to display
  final selectedFilter = 'All'.obs;

  // Updated filters based on JobPostingModel
  final filters = [
    'All',
    'Internship',
    'Job',
    'Remote',
    'On-site',
    'Hybrid'
  ]; // Reflect model types

  @override
  void onInit() {
    super.onInit();
    _listenToPostings(); // Start listening to Firestore stream
  }

  // Listen to real-time updates from Firestore
  void _listenToPostings() {
    isLoading.value = true;
    _postingsSubscription = _postingRepository.getAllPostingsStream().listen(
      (postings) {
        allPostings.value = postings;
        filterPostings(selectedFilter.value); // Apply current filter
        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
        Get.snackbar(
          'Error',
          'Failed to load opportunities: ${error.toString()}',
          backgroundColor: AppColors.error,
          colorText: AppColors.textWhite,
        );
        print("Error listening to postings: $error");
      },
    );
  }

  // Filter based on selected chip
  void filterPostings(String filter) {
    selectedFilter.value = filter;
    _applyFiltersAndSearch(); // Apply filter and search
  }

  // Search based on text input
  void searchPostings(String query) {
    _applyFiltersAndSearch(); // Apply search and filter
  }

  // Combined filter and search logic
  void _applyFiltersAndSearch() {
    final query = searchController.text.toLowerCase().trim();
    final filter = selectedFilter.value;

    filteredPostings.value = allPostings.where((posting) {
      bool matchesFilter = false;
      if (filter == 'All') {
        matchesFilter = true;
      } else if (filter == 'Internship' &&
          posting.postingType == PostingType.internship) {
        matchesFilter = true;
      } else if (filter == 'Job' && posting.postingType == PostingType.job) {
        matchesFilter = true;
      } else if (filter == 'Remote' &&
          posting.locationType == LocationType.remote) {
        matchesFilter = true;
      } else if (filter == 'On-site' &&
          posting.locationType == LocationType.onSite) {
        matchesFilter = true;
      } else if (filter == 'Hybrid' &&
          posting.locationType == LocationType.hybrid) {
        matchesFilter = true;
      }
      // Add more specific filter checks if needed (e.g., location based on On-site/Hybrid)

      final matchesSearch = query.isEmpty ||
          posting.title.toLowerCase().contains(query) ||
          posting.companyName.toLowerCase().contains(query) ||
          posting.location
              .toLowerCase()
              .contains(query) || // Search location text
          posting.description.toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  // Simulate applying (in a real app, this might open a link or email)
  void applyToOpportunity(JobPostingModel posting) {
    // Example: Try to launch URL if available
    if (posting.applicationInstructions != null &&
        Uri.tryParse(posting.applicationInstructions!) != null &&
        Uri.tryParse(posting.applicationInstructions!)!.isAbsolute) {
      launchUrl(Uri.parse(posting.applicationInstructions!),
          mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        'Application',
        'Applied to "${posting.title}" (Simulated). Instructions: ${posting.applicationInstructions ?? 'Check details'}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
      );
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    _postingsSubscription?.cancel(); // Important: Cancel Firestore listener
    super.onClose();
  }
}

// Helper extension for capitalizing string
extension StringExtension on String {
  String? get capitalizeFirst {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
