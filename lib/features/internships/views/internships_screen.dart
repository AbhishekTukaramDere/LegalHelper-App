import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/internships_controller.dart';
import '../widgets/internship_card.dart';

class InternshipsScreen extends GetView<InternshipsController> {
  const InternshipsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.error,
        foregroundColor: AppColors.textWhite,
        title: const Text('Internships & Jobs'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.cardLight,
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchInternships,
              decoration: InputDecoration(
                hintText: 'Search internships or jobs...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.backgroundLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          SizedBox(
            height: 50,
            child: Obx(
              () => ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: controller.filters.length,
                itemBuilder: (context, index) {
                  final filter = controller.filters[index];
                  final isSelected = controller.selectedFilter.value == filter;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(filter),
                      selected: isSelected,
                      onSelected: (_) => controller.filterInternships(filter),
                      backgroundColor: AppColors.cardLight,
                      selectedColor: AppColors.error,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.textWhite
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.filteredInternships.isEmpty) {
                return const Center(child: Text('No opportunities found'));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredInternships.length,
                itemBuilder: (context, index) {
                  final internship = controller.filteredInternships[index];
                  return InternshipCard(
                    internship: internship,
                    onApply: () =>
                        controller.applyToInternship(internship['id']),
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
