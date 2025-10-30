// lib/widget/menu_drawer.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/controllers/theme_controller.dart'; // Ensure this is imported
import '../core/constants/app_colors.dart';
import '../core/services/storage_service.dart';
import '../routes/app_routes.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = Get.find<StorageService>();
    final themeController = Get.find<ThemeController>();

    final name = storage.read<String>('user_name') ?? 'User';
    final role = storage.userRole; // 'citizen' | 'lawyer' | 'student'
    final email = storage.read<String>('user_email') ?? '';

    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 12),
              _buildProfileCard(
                context: context,
                name: name,
                role: role,
                email: email,
              ),
              const SizedBox(height: 16),
              _buildSectionHeader(context, 'Preferences'),
              const SizedBox(height: 8),
              Obx(() => _buildMenuItem(
                    context: context,
                    icon: Icons.dark_mode_outlined,
                    title: 'Dark Mode',
                    subtitle: themeController.themeMode == ThemeMode.dark
                        ? 'Dark theme enabled'
                        : 'Light theme enabled',
                    trailing: Switch(
                      value: themeController.themeMode == ThemeMode.dark,
                      onChanged: (_) => themeController.toggleTheme(),
                    ),
                    onTap: themeController.toggleTheme,
                  )),
              // Language Menu Item - Subtitle will now update reactively thanks to ThemeController
              // Obx(() => _buildMenuItem(
              //       // ✨ Wrap this in Obx
              //       context: context,
              //       icon: Icons.language_outlined,
              //       title: 'Language',
              //       subtitle: _langLabel(themeController
              //           .locale.languageCode), // ✨ Use controller's locale
              //       showArrow: true,
              //       onTap: () {
              //         Get.back();
              //         _showLanguageDialog();
              //       },
              //     )),

              //////////////////////////////////////////////////
              ///
              ///
              ///
              ///

              // ------------------------------------------------------------
              const SizedBox(height: 16),
              _buildSectionHeader(context, 'Navigate'),
              const SizedBox(height: 8),
              _buildMenuItem(
                context: context,
                icon: Icons.switch_account_outlined,
                title: 'Switch Role',
                subtitle: 'Change your user type',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.ROLE_SELECTION);
                },
              ),
              _buildMenuItem(
                // <-- Add this new item
                context: context,
                icon: Icons.shield_outlined, // Choose an appropriate icon
                title: 'Know Your Rights',
                subtitle: 'Learn about your legal rights', // Optional subtitle
                showArrow: true,
                onTap: () {
                  Get.back(); // Close the drawer first
                  Get.toNamed(
                      Routes.KNOW_YOUR_RIGHTS); // Navigate to the screen
                },
              ),
              _buildMenuItem(
                context: context,
                icon: Icons.balance_outlined,
                title: 'Law Library',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.LAW_LIBRARY);
                },
              ),
              _buildMenuItem(
                context: context,
                icon: Icons.description_outlined,
                title: 'Documents',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.DOCUMENTS);
                },
              ),
              if (role == 'student')
                _buildMenuItem(
                  context: context,
                  icon: Icons.work_outline,
                  title: 'Internships / Jobs',
                  showArrow: true,
                  onTap: () {
                    Get.back();
                    Get.toNamed(Routes.INTERNSHIPS);
                  },
                ),
              ////////////////////////////////////////////////////
              ///const SizedBox(height: 16),
              _buildSectionHeader(context, 'Information'),
              const SizedBox(height: 8),
              _buildMenuItem(
                context: context,
                icon: Icons.info_outline_rounded,
                title: 'About Us',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.ABOUT);
                },
              ),
              _buildMenuItem(
                context: context,
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.PRIVACY_POLICY);
                },
              ),
              _buildMenuItem(
                context: context,
                icon: Icons.question_mark_rounded,
                title: 'FAQs',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.FAQS);
                },
              ),

              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    Get.back();
                    Get.defaultDialog(
                      title: 'Logout',
                      middleText: 'Are you sure you want to logout?',
                      textConfirm: 'Yes',
                      textCancel: 'No',
                      confirmTextColor: AppColors.textWhite,
                      onConfirm: () async {
                        // Use AuthRepository for sign out which handles storage clearing
                        // final authRepo = Get.find<AuthRepository>();
                        // await authRepo.signOut();
                        // Instead of direct storage clear, prefer AuthRepository's method
                        await Get.find<StorageService>()
                            .clearAllOnLogout(); // Keep if AuthRepo doesn't cover all cases
                        Get.back(); // Close dialog
                        Get.offAllNamed(Routes.LOGIN);
                      },
                    );
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: AppColors.textWhite,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  // Show language selection dialog
  void _showLanguageDialog() {
    final storage = Get.find<StorageService>();
    // ✅ GET THE THEME CONTROLLER
    final themeController = Get.find<ThemeController>();

    Get.defaultDialog(
      title: 'Select Language',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('English'),
            leading: Radio<String>(
              value: 'en',
              groupValue: storage.selectedLanguage,
              onChanged: (value) {
                // ✅ USE THEME CONTROLLER
                if (value != null) {
                  themeController.changeLanguage(value);
                }
                Get.back();
              },
            ),
            onTap: () {
              // ✅ USE THEME CONTROLLER
              themeController.changeLanguage('en');
              Get.back();
            },
          ),
          ListTile(
            title: const Text('Hindi'),
            leading: Radio<String>(
              value: 'hi',
              groupValue: storage.selectedLanguage,
              onChanged: (value) {
                // ✅ USE THEME CONTROLLER
                if (value != null) {
                  themeController.changeLanguage(value);
                }
                Get.back();
              },
            ),
            onTap: () {
              // ✅ USE THEME CONTROLLER
              themeController.changeLanguage('hi');
              Get.back();
            },
          ),
          ListTile(
            title: const Text('Marathi'),
            leading: Radio<String>(
              value: 'mr',
              groupValue: storage.selectedLanguage,
              onChanged: (value) {
                // ✅ USE THEME CONTROLLER
                if (value != null) {
                  themeController.changeLanguage(value);
                }
                Get.back();
              },
            ),
            onTap: () {
              // ✅ USE THEME CONTROLLER
              themeController.changeLanguage('mr');
              Get.back();
            },
          ),
        ],
      ),
    );
  }

  // Helper method to get language label
  String _langLabel(String code) {
    switch (code) {
      case 'hi':
        return 'Hindi';
      case 'mr':
        return 'Marathi';
      default:
        return 'English';
    }
  }

  // Build profile card widget
  Widget _buildProfileCard({
    required BuildContext context,
    required String name,
    required String role,
    required String email,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
              : [const Color(0xFFFFFFFF), const Color(0xFFF8FAFC)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withOpacity(0.1),
              ),
              child: Icon(
                Icons.person,
                size: 40,
                color: AppColors.primaryBlue,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onBackground,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  _getRoleDisplayName(role),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (email.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    email,
                    style: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {
              Get.back();
              Get.toNamed(Routes.PROFILE);
            },
            icon: const Icon(Icons.edit_outlined),
            color: AppColors.primaryBlue,
            tooltip: 'Edit Profile',
          ),
        ],
      ),
    );
  }

  // Get display name for role
  String _getRoleDisplayName(String role) {
    switch (role) {
      case 'citizen':
        return 'Citizen';
      case 'lawyer':
        return 'Lawyer';
      case 'student':
        return 'Student';
      default:
        return 'User';
    }
  }

  // Build section header widget
  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: isDark
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.1),
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onBackground,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Build menu item widget
  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? subtitle,
    bool showArrow = false,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: isDark
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.1),
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.primaryBlue.withOpacity(0.08),
                  ),
                  child: Icon(icon, color: AppColors.primaryBlue, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onBackground,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null)
                  trailing
                else if (showArrow)
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppColors.textTertiary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
