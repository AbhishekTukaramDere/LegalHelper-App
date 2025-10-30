// File: lib/features/law_library/views/law_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/case_model.dart'; // Or your specific Law Info model

class LawDetailScreen extends StatelessWidget {
  const LawDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the passed CaseModel from arguments
    final CaseModel lawInfo = Get.arguments as CaseModel;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: Text(lawInfo.category), // Show category in AppBar
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.textWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lawInfo.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onBackground,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Chip(
                  label: Text(lawInfo.category),
                  backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                  labelStyle: const TextStyle(
                      color: AppColors.primaryBlue, fontSize: 12),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                const Spacer(),
                Text(
                  'Date: ${DateFormat('dd MMM yyyy').format(lawInfo.date)}',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: AppColors.textTertiary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Court/Authority: ${lawInfo.court}', // Display court/authority
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: AppColors.textTertiary),
            ),
            const Divider(height: 32),
            Text(
              'Description:',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              lawInfo.description, // Full description
              style: theme.textTheme.bodyLarge
                  ?.copyWith(height: 1.5, color: theme.colorScheme.secondary),
            ),
            const SizedBox(height: 24),

            // Placeholder for more comprehensive details (Sections, Full Text, Related Cases etc.)
            // You would add more widgets here based on the actual data model you develop
            if (lawInfo.verdict != null && lawInfo.verdict!.isNotEmpty) ...[
              Text(
                'Verdict/Key Points:',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                lawInfo.verdict!,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(height: 1.5, color: theme.colorScheme.secondary),
              ),
              const SizedBox(height: 24),
            ],

            if (lawInfo.tags.isNotEmpty) ...[
              Text(
                'Tags:',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: lawInfo.tags
                    .map((tag) => Chip(
                          label: Text(tag),
                          backgroundColor: theme.chipTheme.backgroundColor,
                          labelStyle: theme.chipTheme.labelStyle
                              ?.copyWith(fontSize: 11),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ))
                    .toList(),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
