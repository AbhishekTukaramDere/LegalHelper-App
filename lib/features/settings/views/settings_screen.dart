import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/controllers/theme_controller.dart';
import '../controllers/settings_controller.dart';
import '../widgets/settings_tile.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.textWhite,
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _SectionHeader(title: 'Appearance'),
            Obx(() => SettingsTile(
                  icon: Icons.dark_mode,
                  title: 'Dark Mode',
                  subtitle: 'Enable dark theme',
                  trailing: Switch(
                    value: themeController.themeMode == ThemeMode.dark,
                    onChanged: (_) => themeController.toggleTheme(),
                    activeColor: AppColors.primaryBlue,
                  ),
                )),
            SettingsTile(
              icon: Icons.language,
              title: 'Language',
              subtitle: 'Change app language',
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                _showLanguageDialog(context, themeController);
              },
            ),
            const SizedBox(height: 16),
            _SectionHeader(title: 'Notifications'),
            Obx(
              () => SettingsTile(
                icon: Icons.notifications,
                title: 'Push Notifications',
                subtitle: 'Receive app notifications',
                trailing: Switch(
                  value: controller.notificationsEnabled.value,
                  onChanged: controller.toggleNotifications,
                  activeColor: AppColors.primaryBlue,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _SectionHeader(title: 'Security'),
            Obx(
              () => SettingsTile(
                icon: Icons.fingerprint,
                title: 'Biometric Login',
                subtitle: 'Use fingerprint/face ID',
                trailing: Switch(
                  value: controller.biometricEnabled.value,
                  onChanged: controller.toggleBiometric,
                  activeColor: AppColors.primaryBlue,
                ),
              ),
            ),
            SettingsTile(
              icon: Icons.lock,
              title: 'Change Password',
              subtitle: 'Update your password',
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            const SizedBox(height: 16),
            _SectionHeader(title: 'About'),
            SettingsTile(
              icon: Icons.info,
              title: 'About App',
              subtitle: 'Version 1.0.0',
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            SettingsTile(
              icon: Icons.privacy_tip,
              title: 'Privacy Policy',
              subtitle: 'Read our privacy policy',
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            SettingsTile(
              icon: Icons.description,
              title: 'Terms & Conditions',
              subtitle: 'Read terms of service',
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(
      BuildContext context, ThemeController themeController) {
    Get.defaultDialog(
      title: 'Select Language',
      backgroundColor: Theme.of(context).colorScheme.surface,
      titleStyle: TextStyle(color: Theme.of(context).colorScheme.onBackground),
      content: Column(
        children: [
          _LanguageTile(
            title: 'English',
            code: 'en',
            onTap: () {
              themeController.changeLanguage('en');
              Get.back();
              Get.snackbar(
                'Language Changed',
                'Language set to English',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
          _LanguageTile(
            title: 'हिंदी (Hindi)',
            code: 'hi',
            onTap: () {
              themeController.changeLanguage('hi');
              Get.back();
              Get.snackbar(
                'भाषा बदली',
                'भाषा हिंदी में सेट की गई',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
          _LanguageTile(
            title: 'मराठी (Marathi)',
            code: 'mr',
            onTap: () {
              themeController.changeLanguage('mr');
              Get.back();
              Get.snackbar(
                'भाषा बदलली',
                'भाषा मराठी सेट केली',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryBlue,
        ),
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String title;
  final String code;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.title,
    required this.code,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(color: Theme.of(context).colorScheme.onBackground),
      ),
      leading: Icon(Icons.language, color: AppColors.primaryBlue),
      onTap: onTap,
    );
  }
}
