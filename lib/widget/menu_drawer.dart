import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/app_colors.dart';
import '../core/services/storage_service.dart';
import '../features/settings/controllers/settings_controller.dart';
import '../routes/app_routes.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = Get.find<StorageService>();
    final settings = Get.put(SettingsController(), permanent: true);

    final name = storage.read<String>('user_name') ?? 'User';
    final role = storage.userRole; // e.g., 'Citizen' | 'Lawyer' | 'Student'
    final email = storage.read<String>('user_email') ?? '';

    return Drawer(
      backgroundColor: AppColors.backgroundLight,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 12),
              _buildProfileCard(name: name, role: role, email: email),
              const SizedBox(height: 16),
              _buildSectionHeader('Preferences'),
              const SizedBox(height: 8),
              Obx(() => _buildMenuItem(
                    icon: Icons.dark_mode_outlined,
                    title: 'Dark Mode',
                    subtitle: settings.isDarkMode.value
                        ? 'Dark theme enabled'
                        : 'Light theme enabled',
                    trailing: Switch(
                      value: settings.isDarkMode.value,
                      onChanged: settings.toggleDarkMode,
                    ),
                    onTap: () {
                      settings.toggleDarkMode(!settings.isDarkMode.value);
                    },
                  )),
              _buildMenuItem(
                icon: Icons.language_outlined,
                title: 'Language',
                subtitle: _langLabel(storage.selectedLanguage),
                showArrow: true,
                onTap: settings.changeLanguage,
              ),
              _buildMenuItem(
                icon: Icons.text_fields_outlined,
                title: 'Font Size',
                subtitle: 'Customize display options',
                showArrow: true,
                onTap: () {
                  // TODO: implement font size settings page
                },
              ),
              const SizedBox(height: 16),
              _buildSectionHeader('Information'),
              const SizedBox(height: 8),
              _buildMenuItem(
                icon: Icons.info_outline_rounded,
                title: 'About Us',
                showArrow: true,
                onTap: () {
                  // TODO: navigate to about page
                },
              ),
              _buildMenuItem(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                showArrow: true,
                onTap: () {
                  // TODO: navigate to privacy policy page
                },
              ),
              _buildMenuItem(
                icon: Icons.question_mark_rounded,
                title: 'FAQs',
                showArrow: true,
                onTap: () {
                  // TODO: navigate to FAQs page
                },
              ),
              const SizedBox(height: 16),
              _buildSectionHeader('Navigate'),
              const SizedBox(height: 8),
              _buildMenuItem(
                icon: Icons.home_outlined,
                title: 'Home',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.offAllNamed(Routes.HOME);
                },
              ),
              _buildMenuItem(
                icon: Icons.chat_outlined,
                title: 'AI Chat',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.AI_CHAT);
                },
              ),
              _buildMenuItem(
                icon: Icons.balance_outlined,
                title: 'Law Library',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.LAW_LIBRARY);
                },
              ),
              _buildMenuItem(
                icon: Icons.description_outlined,
                title: 'Documents',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.DOCUMENTS);
                },
              ),
              _buildMenuItem(
                icon: Icons.people_alt_outlined,
                title: 'Lawyer Directory',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.LAWYER_DIRECTORY);
                },
              ),
              _buildMenuItem(
                icon: Icons.calendar_month_outlined,
                title: 'Calendar',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.CALENDAR);
                },
              ),
              _buildMenuItem(
                icon: Icons.receipt_long_outlined,
                title: 'Billing',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.BILLING);
                },
              ),
              _buildMenuItem(
                icon: Icons.work_outline,
                title: 'Internships / Jobs',
                showArrow: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(Routes.INTERNSHIPS);
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    // Optional: clear session and go to login
                    await storage.clearAll();
                    Get.offAllNamed(Routes.LOGIN);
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

  Widget _buildProfileCard({
    required String name,
    required String role,
    required String email,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: AppColors.cardGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.network(
              'https://static.vecteezy.com/system/resources/previews/014/194/216/non_2x/avatar-icon-human-a-person-s-badge-social-media-profile-symbol-the-symbol-of-a-person-vector.jpg',
              height: 64,
              width: 64,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Wrap(
              direction: Axis.vertical,
              spacing: 4,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  role,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (email.isNotEmpty)
                  Text(
                    email,
                    style: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {
              Get.back();
              Get.toNamed(Routes.PROFILE);
            },
            icon: const Icon(Icons.person),
            color: AppColors.primaryBlue,
            tooltip: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: AppColors.shadowColor,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    bool showArrow = false,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: AppColors.shadowColor,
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
                      Text(title,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          )),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) trailing,
                if (showArrow)
                  Icon(Icons.arrow_forward_ios,
                      size: 16, color: AppColors.textTertiary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
