// File: /lib/features/lawyer_directory/views/lawyer_directory_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/lawyer_directory_controller.dart';
import '../widgets/lawyer_card.dart';

class LawyerDirectoryScreen extends GetView<LawyerDirectoryController> {
  const LawyerDirectoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final LawyerDirectoryController ctrl = Get.put(LawyerDirectoryController());
    final theme = Theme.of(context); // Get theme data

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.lawyerColor, // Consistent with Lawyer role
        foregroundColor: AppColors.textWhite,
        title: const Text('Find Lawyer / NGO'),
      ),
      body: Column(
        children: [
          // Search Bar Area - Modified Container
          Padding(
            // Added padding instead of container with color
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: ctrl.searchController,
              onChanged: ctrl.searchLawyers,
              decoration: InputDecoration(
                hintText: 'Search by name, specialization, or city...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                // Use background color for subtle fill
                fillColor: theme.inputDecorationTheme.fillColor ??
                    theme.colorScheme.surface.withOpacity(0.5),
                hintStyle:
                    TextStyle(color: theme.hintColor), // Use theme hint color
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 14, horizontal: 16), // Adjust padding if needed
              ),
            ),
          ),
          // Lawyer List
          Expanded(
            child: Obx(() {
              if (ctrl.isLoading.value && ctrl.filteredLawyers.isEmpty) {
                // Check if loading AND empty
                return const Center(child: CircularProgressIndicator());
              }

              if (ctrl.filteredLawyers.isEmpty) {
                return Center(
                    child: Text(
                  'No lawyers found matching your criteria.',
                  style: TextStyle(color: theme.colorScheme.secondary),
                ));
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                    16, 0, 16, 16), // Adjusted padding
                itemCount: ctrl.filteredLawyers.length,
                itemBuilder: (context, index) {
                  final lawyer = ctrl.filteredLawyers[index];
                  return LawyerCard(lawyer: lawyer);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
