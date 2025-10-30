// File path: lib/features/notifications/views/notification_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/controllers/theme_controller.dart';
import '../../../core/constants/app_colors.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({Key? key}) : super(key: key);

  final ThemeController themeController = Get.find<ThemeController>();

  final List<Map<String, String>> notifications = [
    {
      'title': 'New Legal Update',
      'body': 'A new amendment has been passed in the IPC.',
      'time': '2h ago',
    },
    {
      'title': 'Appointment Reminder',
      'body': 'Your appointment with Lawyer Sharma is tomorrow at 3 PM.',
      'time': '1d ago',
    },
    {
      'title': 'Weekly Digest',
      'body': 'Check out the latest case summaries and legal articles.',
      'time': '3d ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = Theme.of(context);
      final isDarkMode = themeController.themeMode == ThemeMode.dark;

      return Scaffold(
        appBar: AppBar(
          title: const Text('Notifications'),
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        backgroundColor: theme.colorScheme.background,
        body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: notifications.length,
          separatorBuilder: (_, __) => Divider(
            color: theme.dividerColor,
            height: 16,
          ),
          itemBuilder: (context, index) {
            final notification = notifications[index];

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                // color: AppColors.cardDark, // dynamic based on dark mode
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: isDarkMode
                        ? Colors.black.withOpacity(0.4)
                        : Colors.grey.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.notifications,
                    color: AppColors.primaryBlue,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notification['title'] ?? '',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          notification['body'] ?? '',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          notification['time'] ?? '',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    });
  }
}
