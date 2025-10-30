// lib/core/controllers/theme_controller.dart
import 'package:flutter/material.dart'; // Ensure this import is present
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:legal_helper/core/services/storage_service.dart';
// import 'package/get/get.dart';
// import 'package.legal_helper/core/services/storage_service.dart';
import 'package:legal_helper/core/constants/app_colors.dart'; // For snackbar colors

class ThemeController extends GetxController {
  final _storage = Get.find<StorageService>();
  // --- Theme Mode ---
  // .obs makes the variable reactive
  late final Rx<ThemeMode> _themeMode;
  ThemeMode get themeMode => _themeMode.value;

  // --- Locale ---
  late final Rx<Locale> _locale;
  Locale get locale => _locale.value;

  @override
  void onInit() {
    super.onInit();
    // Initialize from storage
    _themeMode = (_storage.isDarkMode ? ThemeMode.dark : ThemeMode.light).obs;
    _locale = _getLocaleFromCode(_storage.selectedLanguage).obs;
  }

  // --- Public Methods ---
  void toggleTheme() {
    _themeMode.value =
        _themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    _storage.setDarkMode(_themeMode.value == ThemeMode.dark);
    Get.changeThemeMode(_themeMode.value); // Instantly update the theme

    // Optional: Add snackbar for theme change confirmation
    Get.snackbar(
      'Theme Changed',
      _themeMode.value == ThemeMode.dark
          ? 'Dark mode enabled'
          : 'Light mode enabled',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primaryBlue,
      colorText: AppColors.textWhite,
      duration: const Duration(seconds: 2),
    );
  }

  void changeLanguage(String languageCode) {
    final newLocale = _getLocaleFromCode(languageCode);
    // Prevent unnecessary updates if the language is already selected
    if (_locale.value == newLocale) return;

    _locale.value = newLocale;
    _storage.setLanguage(languageCode); // Save preference
    Get.updateLocale(_locale.value); // Update GetX's locale

    // ✅ FORCE APP UPDATE - Add this to ensure UI rebuilds everywhere
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.forceAppUpdate();
    });

    // Optional: Confirmation snackbar
    Get.snackbar(
      'Language Changed', // You might want to translate this key too
      'App language set to ${_getLanguageName(languageCode)}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.success, // Use a success color
      colorText: AppColors.textWhite,
      duration: const Duration(seconds: 2),
    );
  }

  // --- Private Helpers ---
  Locale _getLocaleFromCode(String code) {
    switch (code) {
      case 'hi':
        return const Locale('hi', 'IN');
      case 'mr':
        return const Locale('mr', 'IN');
      default: // 'en' or any other fallback
        return const Locale('en', 'US');
    }
  }

  // Helper to get language name for snackbar
  String _getLanguageName(String code) {
    switch (code) {
      case 'hi':
        return 'Hindi';
      case 'mr':
        return 'Marathi';
      default:
        return 'English';
    }
  }
}
