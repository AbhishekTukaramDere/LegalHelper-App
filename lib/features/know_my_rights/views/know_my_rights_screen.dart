// File: /lib/features/know_my_rights/views/know_my_rights_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart'; // Ensure correct path
import '../controllers/know_my_rights_controller.dart';
import '../widgets/right_info_card.dart'; // Import the card widget

class KnowMyRightsScreen extends GetView<KnowMyRightsController> {
  const KnowMyRightsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize controller using Get.put to ensure it's available
    final KnowMyRightsController ctrl = Get.put(KnowMyRightsController());

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue, // Or a relevant color
        foregroundColor: AppColors.textWhite,
        title: const Text('Know Your Rights'),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).colorScheme.surface,
            child: TextField(
              controller: ctrl.searchController,
              onChanged: ctrl.searchRights,
              decoration: InputDecoration(
                hintText: 'Search rights...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Theme.of(context).colorScheme.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              ),
            ),
          ),

          // Category Filter Chips
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: ctrl.categories.length,
              itemBuilder: (context, index) {
                final category = ctrl.categories[index];
                // Obx ensures the chip rebuilds when selection changes
                return Obx(() {
                  final isSelected = ctrl.selectedCategory.value == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) => ctrl.filterByCategory(category),
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .surface
                          .withOpacity(0.5),
                      selectedColor: AppColors.citizenColor, // Example color
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.textWhite
                            : Theme.of(context).colorScheme.onBackground,
                        fontWeight: FontWeight.w600,
                      ),
                      checkmarkColor: AppColors.textWhite,
                      showCheckmark: false, // Cleaner look
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.citizenColor
                              : Theme.of(context).dividerColor,
                          width: 1,
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),

          // List of Rights
          Expanded(
            child: Obx(() {
              // Rebuilds the list when filteredRights changes
              if (ctrl.isLoading.value && ctrl.filteredRights.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (ctrl.filteredRights.isEmpty) {
                return Center(
                  child: Text(
                    'No rights found matching your criteria.',
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary),
                  ),
                );
              }

              // Display the list using the RightInfoCard widget
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: ctrl.filteredRights.length,
                itemBuilder: (context, index) {
                  final right = ctrl.filteredRights[index];
                  return RightInfoCard(rightInfo: right); // Use the custom card
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
