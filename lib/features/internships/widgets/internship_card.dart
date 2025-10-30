// File: /lib/features/internships/widgets/internship_card.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart'; // For date formatting
import '../../../core/constants/app_colors.dart';
import '../../../data/models/job_posting_model.dart'; // Import the new model

class InternshipCard extends StatelessWidget {
  final JobPostingModel posting; // Changed from Map to JobPostingModel
  final VoidCallback onApply;

  const InternshipCard({
    Key? key,
    required this.posting, // Updated parameter name
    required this.onApply,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Format the posted date nicely
    final formattedPostedDate =
        DateFormat('dd MMM yyyy').format(posting.postedDate);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color:
                theme.shadowColor.withOpacity(0.05), // Use theme shadow color
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon representing type
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _getTypeColor(context, posting.postingType)
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getTypeIcon(posting.postingType),
                    color: _getTypeColor(context, posting.postingType),
                    size: 24, // Slightly smaller icon
                  ),
                ),
                const SizedBox(width: 12),
                // Title and Company
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        posting.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onBackground,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        posting.companyName,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.primaryBlue, // Highlight company
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Type Badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getTypeColor(context, posting.postingType)
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    posting.postingTypeDisplay, // Use getter from model
                    style: TextStyle(
                      fontSize: 10,
                      color: _getTypeColor(context, posting.postingType),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Location and Duration Row
            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 16, color: theme.colorScheme.secondary),
                const SizedBox(width: 4),
                Expanded(
                  // Allow location text to wrap if needed
                  child: Text(
                    posting.locationTypeDisplay, // Use getter from model
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.secondary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (posting.duration != null &&
                    posting.duration!.isNotEmpty) ...[
                  const SizedBox(width: 16),
                  Icon(Icons.access_time_outlined,
                      size: 16, color: theme.colorScheme.secondary),
                  const SizedBox(width: 4),
                  Text(
                    posting.duration!,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.secondary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ]
              ],
            ),
            const SizedBox(height: 12),
            // Stipend and Posted Date Row
            Row(
              children: [
                Icon(Icons.currency_rupee, // Rupee icon
                    size: 16,
                    color: AppColors.success),
                const SizedBox(width: 4),
                Text(
                  posting.stipendOrSalary ?? 'Not specified',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600, // Make stipend bold
                    color: AppColors.success, // Use success color
                  ),
                ),
                const Spacer(), // Pushes date to the right
                Text(
                  'Posted: $formattedPostedDate',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: AppColors.textTertiary),
                ),
              ],
            ),
            const Divider(height: 24), // Add a divider
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // TODO: Implement View Details (maybe show full description in a dialog or new page)
                      Get.defaultDialog(
                        title: posting.title,
                        titleStyle: theme.textTheme.titleLarge,
                        content: SingleChildScrollView(
                            child: Text(posting.description)),
                        confirm: TextButton(
                            onPressed: Get.back, child: const Text("Close")),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: theme.colorScheme.primary),
                      padding: const EdgeInsets.symmetric(
                          vertical: 10), // Adjust padding
                      textStyle: const TextStyle(fontSize: 14),
                    ),
                    child: const Text('View Details'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onApply, // Use the passed callback
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(
                          vertical: 10), // Adjust padding
                      textStyle: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    child: const Text('Apply Now'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper to get color based on PostingType
  Color _getTypeColor(BuildContext context, PostingType type) {
    switch (type) {
      case PostingType.internship:
        return AppColors.primaryBlue;
      case PostingType.job:
        return AppColors.success;
      case PostingType.other:
      default:
        return Theme.of(context).colorScheme.secondary;
    }
  }

  // Helper to get icon based on PostingType
  IconData _getTypeIcon(PostingType type) {
    switch (type) {
      case PostingType.internship:
        return Icons.school_outlined;
      case PostingType.job:
        return Icons.work_outline;
      case PostingType.other:
      default:
        return Icons.assignment_ind_outlined;
    }
  }
}
