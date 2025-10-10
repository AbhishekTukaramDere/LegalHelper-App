// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Core
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/translations/app_translations.dart';
import 'core/controllers/theme_controller.dart'; // Import the new controller

// Data & Routes
import 'data/repositories/auth_repository.dart';
import 'routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- Service Initialization ---
  // Initialize critical services before the app starts
  await Get.putAsync(() => StorageService().init());
  Get.put(AuthRepository());
  Get.put(ThemeController()); // Initialize our new controller

  runApp(const LegalHelperApp());
}

class LegalHelperApp extends StatelessWidget {
  const LegalHelperApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the controller
    final themeController = Get.find<ThemeController>();

    // Obx makes the widget rebuild automatically on changes
    return Obx(() => GetMaterialApp(
          title: 'NyaySetu - LegalHelper',
          debugShowCheckedModeBanner: false,

          // --- Dynamic Theme ---
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeController.themeMode, // Use the reactive value

          // --- Dynamic Translations ---
          translations: AppTranslations(),
          locale: themeController.locale, // Use the reactive value
          fallbackLocale: const Locale('en', 'US'),

          // --- Routing ---
          initialRoute: AppPages.INITIAL,
          getPages: AppPages.routes,
        ));
  }
}
