// File: /lib/features/lawyer_directory/views/lawyer_profile_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/lawyer_profile_controller.dart';
import '../../../data/models/lawyer_model.dart'; // Import model

class LawyerProfileScreen extends GetView<LawyerProfileController> {
  const LawyerProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.lawyerColor,
        foregroundColor: AppColors.textWhite,
        title:
            Obx(() => Text(controller.lawyer.value?.name ?? 'Lawyer Profile')),
      ),
      body: Obx(() {
        final lawyer =
            controller.lawyer.value; // Get the reactive lawyer object

        // Show loading or error if lawyer data isn't available yet
        if (lawyer == null) {
          return const Center(
            child: Text('Lawyer details not found.'),
            // Or you could show a loading indicator initially
            // child: CircularProgressIndicator(),
          );
        }

        // Build the profile UI once lawyer data is available
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, lawyer),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('About', theme),
                    const SizedBox(height: 8),
                    Text(
                      lawyer.bio ?? 'No biography available.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.secondary,
                        height: 1.5,
                      ),
                    ),
                    const Divider(height: 32),

                    _buildSectionTitle('Details', theme),
                    const SizedBox(height: 12),
                    _buildInfoRow(Icons.work_outline, 'Experience',
                        '${lawyer.experience} years', theme),
                    _buildInfoRow(Icons.star_border, 'Rating',
                        '${lawyer.rating} / 5.0', theme),
                    _buildInfoRow(Icons.folder_open_outlined, 'Cases Handled',
                        '${lawyer.cases}', theme),
                    _buildInfoRow(Icons.location_city_outlined, 'City',
                        lawyer.city, theme),

                    const Divider(height: 32),
                    _buildSectionTitle('Contact Information', theme),
                    const SizedBox(height: 12),
                    _buildContactRow(Icons.phone_outlined, lawyer.phone, 'Call',
                        controller.makePhoneCall, theme),
                    _buildContactRow(Icons.email_outlined, lawyer.email,
                        'Email', controller.sendEmail, theme),
                    _buildContactRow(Icons.location_on_outlined, lawyer.address,
                        'View Map', controller.openMap, theme),

                    const SizedBox(
                        height: 24), // Add some spacing at the bottom
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // --- Helper Widgets ---

  Widget _buildHeader(BuildContext context, LawyerModel lawyer) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          // gradient: LinearGradient( // Optional Gradient
          //   colors: [AppColors.lawyerColor.withOpacity(0.8), AppColors.lawyerColor],
          //   begin: Alignment.topLeft,
          //   end: Alignment.bottomRight,
          // ),
          boxShadow: [
            BoxShadow(
                color: theme.shadowColor.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4))
          ]),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.lawyerColor.withOpacity(0.1),
            backgroundImage:
                lawyer.photoUrl != null ? NetworkImage(lawyer.photoUrl!) : null,
            child: lawyer.photoUrl == null
                ? const Icon(Icons.person,
                    size: 50, color: AppColors.lawyerColor)
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            lawyer.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            lawyer.specialization,
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.primaryBlue, // Highlight specialization
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Text(
      title,
      style: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: theme.colorScheme.onBackground,
      ),
    );
  }

  Widget _buildInfoRow(
      IconData icon, String label, String value, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.secondary, size: 20),
          const SizedBox(width: 16),
          Text(
            '$label:',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onBackground,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String? value, String actionText,
      VoidCallback onAction, ThemeData theme) {
    bool hasValue = value != null && value.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.secondary, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              hasValue ? value : 'Not Available',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: hasValue
                    ? theme.colorScheme.onBackground
                    : theme.colorScheme.secondary.withOpacity(0.6),
                fontStyle: hasValue ? FontStyle.normal : FontStyle.italic,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (hasValue) const SizedBox(width: 8),
          if (hasValue)
            TextButton(
              onPressed: onAction,
              child: Text(actionText),
              style: TextButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                minimumSize: Size.zero, // Remove minimum size constraint
              ),
            ),
        ],
      ),
    );
  }
}
