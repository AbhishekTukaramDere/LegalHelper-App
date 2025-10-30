import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/core/services/storage_service.dart';

class SettingsController extends GetxController {
  final StorageService storageService = Get.find<StorageService>();

  final isDarkMode = false.obs;
  final notificationsEnabled = true.obs;
  final biometricEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  void loadSettings() {
    isDarkMode.value = storageService.isDarkMode;
    notificationsEnabled.value = storageService.notificationsEnabled;
    biometricEnabled.value = storageService.biometricEnabled;
  }

  Future<void> toggleDarkMode(bool value) async {
    isDarkMode.value = value;
    await storageService.setDarkMode(value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    Get.forceAppUpdate();
    Get.snackbar(
      'Theme Changed',
      value ? 'Dark mode enabled' : 'Light mode enabled',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primaryBlue,
      colorText: AppColors.textWhite,
      duration: Duration(seconds: 2),
    );
  }

  Future<void> toggleNotifications(bool value) async {
    notificationsEnabled.value = value;
    await storageService.setNotifications(value);
    Get.snackbar(
      'Notifications',
      value ? 'Notifications enabled' : 'Notifications disabled',
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
    );
  }

  Future<void> toggleBiometric(bool value) async {
    biometricEnabled.value = value;
    await storageService.setBiometric(value);
    Get.snackbar(
      'Biometric',
      value ? 'Biometric login enabled' : 'Biometric login disabled',
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
    );
  }

  // Pass BuildContext context here for UI dependent code
  void changeLanguage(BuildContext context) {
    Get.defaultDialog(
      title: 'Select Language',
      backgroundColor: Get.isDarkMode ? Color(0xFF1E293B) : Colors.white,
      titleStyle: TextStyle(color: Theme.of(context).colorScheme.onBackground),
      content: Column(
        children: [
          LanguageTile(
            title: 'English',
            code: 'en',
            onTap: () async {
              await storageService.setLanguage('en');
              Get.back();
              Get.snackbar('Language Changed', 'Language set to English',
                  snackPosition: SnackPosition.BOTTOM);
            },
          ),
          LanguageTile(
            title: 'Marathi',
            code: 'mr',
            onTap: () async {
              await storageService.setLanguage('mr');
              Get.back();
              Get.snackbar('Language Changed', 'Language set to Marathi',
                  snackPosition: SnackPosition.BOTTOM);
            },
          ),
          // Add more languages as needed
        ],
      ),
    );
  }
}

class LanguageTile extends StatelessWidget {
  final String title;
  final String code;
  final VoidCallback onTap;

  const LanguageTile({
    required this.title,
    required this.code,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title,
          style: TextStyle(color: Theme.of(context).colorScheme.onBackground)),
      leading: Icon(Icons.language, color: AppColors.primaryBlue),
      onTap: onTap,
    );
  }
}
