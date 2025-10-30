// File: /lib/features/lawyer_directory/widgets/lawyer_card.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/lawyer_model.dart';
import '../controllers/lawyer_directory_controller.dart';

class LawyerCard extends StatelessWidget {
  final LawyerModel lawyer;

  const LawyerCard({Key? key, required this.lawyer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final LawyerDirectoryController controller =
        Get.find<LawyerDirectoryController>();
    final theme = Theme.of(context); // Get theme data

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            // Use theme shadow color for consistency
            color: theme.shadowColor.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => controller.viewProfile(lawyer), // Navigate on tap
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16), // Consistent padding
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start, // Align items to top
            children: [
              // Avatar
              CircleAvatar(
                radius: 30, // Slightly smaller avatar
                backgroundColor: AppColors.lawyerColor.withOpacity(0.1),
                backgroundImage:
                    lawyer.photoUrl != null && lawyer.photoUrl!.isNotEmpty
                        ? NetworkImage(lawyer.photoUrl!)
                        : null,
                child: (lawyer.photoUrl == null || lawyer.photoUrl!.isEmpty)
                    ? const Icon(Icons.person,
                        color: AppColors.lawyerColor, size: 30)
                    : null,
              ),
              const SizedBox(width: 16),
              // Details Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lawyer.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        // Slightly smaller title
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onBackground,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lawyer.specialization,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10), // Increased spacing
                    // Row for Location and Experience
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 14, color: theme.colorScheme.secondary),
                        const SizedBox(width: 4),
                        Text(lawyer.city,
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: theme.colorScheme.secondary)),
                        const SizedBox(width: 12),
                        Icon(Icons.work_outline,
                            size: 14, color: theme.colorScheme.secondary),
                        const SizedBox(width: 4),
                        Text('${lawyer.experience} years exp.',
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: theme.colorScheme.secondary)),
                      ],
                    ),
                    const SizedBox(height: 6), // Spacing before rating/cases
                    // Row for Rating and Cases
                    Row(
                      children: [
                        Icon(Icons.star_rounded,
                            size: 16, color: AppColors.warning), // Changed icon
                        const SizedBox(width: 4),
                        Text(
                          '${lawyer.rating}',
                          style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onBackground),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.folder_copy_outlined,
                            size: 14, color: theme.colorScheme.secondary),
                        const SizedBox(width: 4),
                        Text('${lawyer.cases} cases',
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: theme.colorScheme.secondary)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8), // Spacing before button
              // Contact Button (smaller)
              SizedBox(
                height: 32, // Smaller height
                child: ElevatedButton.icon(
                  onPressed: () => controller.showContactInfo(lawyer),
                  icon: const Icon(Icons.phone_outlined, size: 14), // Add icon
                  label: const Text('Contact'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                    foregroundColor: AppColors.primaryBlue,
                    elevation: 0, // No shadow for subtle look
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10), // Adjust padding
                    textStyle: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold), // Smaller text
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              // Removed the explicit "View Profile" button
            ],
          ),
        ),
      ),
    );
  }
}
