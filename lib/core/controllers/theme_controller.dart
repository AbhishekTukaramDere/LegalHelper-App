import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/services/storage_service.dart';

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
    _themeMode.value = _themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    _storage.setDarkMode(_themeMode.value == ThemeMode.dark);
    Get.changeThemeMode(_themeMode.value); // Instantly update the theme
  }
  
  void changeLanguage(String languageCode) {
    _locale.value = _getLocaleFromCode(languageCode);
    _storage.setLanguage(languageCode);
    Get.updateLocale(_locale.value); // Instantly update the locale
  }

  // --- Private Helper ---
  Locale _getLocaleFromCode(String code) {
    switch (code) {
      case 'hi':
        return const Locale('hi', 'IN');
      case 'mr':
        return const Locale('mr', 'IN');
      default:
        return const Locale('en', 'US');
    }
  }
}
