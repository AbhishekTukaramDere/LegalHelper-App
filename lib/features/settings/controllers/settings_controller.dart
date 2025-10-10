import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/constants/app_colors.dart';

class SettingsController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();

  final isDarkMode = false.obs;
  final notificationsEnabled = true.obs;
  final biometricEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  void loadSettings() {
    isDarkMode.value = _storageService.isDarkMode;
    notificationsEnabled.value = _storageService.notificationsEnabled;
    biometricEnabled.value = _storageService.biometricEnabled;
  }

  Future<void> toggleDarkMode(bool value) async {
    isDarkMode.value = value;
    await _storageService.setDarkMode(value);

    // Change theme immediately and force rebuild
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);

    // Force complete UI rebuild
    Get.forceAppUpdate();

    Get.snackbar(
      'Theme Changed',
      value ? 'Dark mode enabled' : 'Light mode enabled',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primaryBlue,
      colorText: AppColors.textWhite,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> toggleNotifications(bool value) async {
    notificationsEnabled.value = value;
    await _storageService.setNotifications(value);

    Get.snackbar(
      'Notifications',
      value ? 'Notifications enabled' : 'Notifications disabled',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> toggleBiometric(bool value) async {
    biometricEnabled.value = value;
    await _storageService.setBiometric(value);

    Get.snackbar(
      'Biometric',
      value ? 'Biometric login enabled' : 'Biometric login disabled',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void changeLanguage() {
    Get.defaultDialog(
      title: 'Select Language',
      backgroundColor: Get.isDarkMode ? const Color(0xFF1E293B) : Colors.white,
      titleStyle: TextStyle(color: AppColors.textPrimary),
      content: Column(
        children: [
          _LanguageTile(
            title: 'English',
            code: 'en',
            onTap: () async {
              await _storageService.setLanguage('en');
              Get.back();
              Get.snackbar(
                'Language Changed',
                'Language set to English',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
          _LanguageTile(
            title: 'मराठी (Marathi)',
            code: 'mr',
            onTap: () async {
              await _storageService.setLanguage('mr');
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
        style: TextStyle(color: AppColors.textPrimary),
      ),
      leading: Icon(Icons.language, color: AppColors.primaryBlue),
      onTap: onTap,
    );
  }
}
