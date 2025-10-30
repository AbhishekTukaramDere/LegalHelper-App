// File: /lib/features/internships/views/internships_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/internships_controller.dart';
import '../widgets/internship_card.dart'; // We'll update or reuse this card widget

class InternshipsScreen extends GetView<InternshipsController> {
  const InternshipsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final InternshipsController ctrl = Get.put(InternshipsController());
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.studentColor, // Keep student theme color
        foregroundColor: AppColors.textWhite,
        title: const Text('Internships & Jobs'),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: theme.colorScheme.surface,
            child: TextField(
              controller: ctrl.searchController,
              onChanged: ctrl.searchPostings, // Updated method name
              decoration: InputDecoration(
                hintText: 'Search title, company, location...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: theme.colorScheme.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              ),
            ),
          ),
          // Filter Chips
          SizedBox(
            height: 50,
            child: Obx(
              // Rebuilds when filter options change
              () => ListView.builder(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: ctrl.filters.length,
                itemBuilder: (context, index) {
                  final filter = ctrl.filters[index];
                  final isSelected = ctrl.selectedFilter.value == filter;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(filter),
                      selected: isSelected,
                      onSelected: (_) =>
                          ctrl.filterPostings(filter), // Updated method name
                      backgroundColor:
                          theme.colorScheme.surface.withOpacity(0.5),
                      selectedColor:
                          AppColors.studentColor, // Use student theme color
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.textWhite
                            : theme.colorScheme.onBackground,
                        fontWeight: FontWeight.w600,
                      ),
                      checkmarkColor: AppColors.textWhite,
                      showCheckmark: false,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.studentColor
                              : theme.dividerColor,
                          width: 1,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // List of Postings
          Expanded(
            child: Obx(() {
              // Rebuilds when postings or loading state change
              if (ctrl.isLoading.value && ctrl.filteredPostings.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (ctrl.filteredPostings.isEmpty) {
                return Center(
                    child: Text(
                  'No opportunities found matching your criteria.',
                  style: TextStyle(color: theme.colorScheme.secondary),
                ));
              }

              // Use ListView.builder for efficiency
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: ctrl.filteredPostings.length,
                itemBuilder: (context, index) {
                  final posting = ctrl.filteredPostings[index];
                  // Use InternshipCard, ensure it accepts JobPostingModel
                  return InternshipCard(
                    posting: posting, // Pass the JobPostingModel
                    onApply: () => ctrl.applyToOpportunity(
                        posting), // Pass the model to apply function
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
