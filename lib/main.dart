import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/translations/app_translations.dart';
import 'routes/app_pages.dart';

// ADD: AuthRepository global registration
import 'data/repositories/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize StorageService
  final storageService = await Get.putAsync(() => StorageService().init());

  // Register AuthRepository globally so AuthController can find it
  Get.put(AuthRepository());

  runApp(LegalHelperApp(
    isDarkMode: storageService.isDarkMode,
    locale: storageService.selectedLanguage,
  ));
}

class LegalHelperApp extends StatelessWidget {
  final bool isDarkMode;
  final String locale;

  const LegalHelperApp({
    super.key,
    required this.isDarkMode,
    required this.locale,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'NyaySetu - LegalHelper',
      debugShowCheckedModeBanner: false,

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.system,

      // Translations
      translations: AppTranslations(),
      locale: _getLocale(locale),
      fallbackLocale: const Locale('en', 'US'),

      // Routes
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }

  Locale _getLocale(String languageCode) {
    switch (languageCode) {
      case 'hi':
        return const Locale('hi', 'IN');
      case 'mr':
        return const Locale('mr', 'IN');
      default:
        return const Locale('en', 'US');
    }
  }
}
