import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/lawyer_directory_controller.dart';
import '../widgets/lawyer_card.dart';

class LawyerDirectoryScreen extends GetView<LawyerDirectoryController> {
  const LawyerDirectoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.lawyerColor,
        foregroundColor: AppColors.textWhite,
        title: const Text('Find Lawyer'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.cardLight,
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchLawyers,
              decoration: InputDecoration(
                hintText: 'Search by name, specialization, or city...',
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

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.filteredLawyers.isEmpty) {
                return const Center(child: Text('No lawyers found'));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredLawyers.length,
                itemBuilder: (context, index) {
                  final lawyer = controller.filteredLawyers[index];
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
