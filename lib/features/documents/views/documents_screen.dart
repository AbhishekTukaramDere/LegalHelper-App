// File: /lib/features/documents/views/documents_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/documents_controller.dart';
import '../widgets/document_card.dart';

class DocumentsScreen extends GetView<DocumentsController> {
  const DocumentsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized if not already
    // Get.put ensures it's created only once
    final DocumentsController ctrl = Get.put(DocumentsController());

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue, // Consistent AppBar color
        foregroundColor: AppColors.textWhite,
        title: const Text('Document Templates'),
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context)
                .colorScheme
                .surface, // Background for search area
            child: TextField(
              controller: ctrl.searchController, // Use initialized controller
              onChanged: ctrl.searchDocuments, // Use initialized controller
              decoration: InputDecoration(
                hintText: 'Search documents by title or description...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Theme.of(context)
                    .colorScheme
                    .background, // Input field background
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
              itemCount: ctrl.categories.length, // Use initialized controller
              itemBuilder: (context, index) {
                final category =
                    ctrl.categories[index]; // Use initialized controller
                // Wrap each FilterChip with Obx to react to selection changes
                return Obx(() {
                  final isSelected = ctrl.selectedCategory.value ==
                      category; // Use initialized controller

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) => ctrl.filterByCategory(
                          category), // Use initialized controller
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .surface
                          .withOpacity(0.5),
                      selectedColor:
                          AppColors.warning, // Color for selected chip
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.textWhite // Text color for selected
                            : Theme.of(context)
                                .colorScheme
                                .onBackground, // Text color for unselected
                        fontWeight: FontWeight.w600,
                      ),
                      checkmarkColor:
                          AppColors.textWhite, // Color for the checkmark
                      showCheckmark: false, // Hide default checkmark
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.warning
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

          // Document List
          Expanded(
            child: Obx(() {
              // Reactive UI based on controller state
              if (ctrl.isLoading.value && ctrl.filteredDocuments.isEmpty) {
                // Show loading only initially
                return const Center(child: CircularProgressIndicator());
              }

              if (ctrl.filteredDocuments.isEmpty) {
                return Center(
                  child: Text(
                    'No documents found matching your criteria.',
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary),
                  ),
                );
              }

              // Display the list of documents
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount:
                    ctrl.filteredDocuments.length, // Use initialized controller
                itemBuilder: (context, index) {
                  final document = ctrl
                      .filteredDocuments[index]; // Use initialized controller
                  return DocumentCard(
                    document: document,
                    onDownload: () => ctrl.downloadDocument(
                        document), // Use initialized controller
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
