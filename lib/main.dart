// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/features/role_selection/controllers/role_selection_controller.dart';
import 'core/services/firebase_initializer.dart';
import 'core/services/storage_service.dart';
import 'core/controllers/theme_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/translations/app_translations.dart';
import 'data/repositories/auth_repository.dart';
import 'routes/app_pages.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Initialize Firebase once
  await ensureFirebaseInitialized();

  // ✅ Initialize GetX services (async order matters)
  await Get.putAsync(() => StorageService().init());
  await Get.putAsync(() => AuthRepository().init());
  Get.put(ThemeController());

  // ✅ Initialize RoleSelectionController
  Get.put(RoleSelectionController());

  // ✅ Run App
  runApp(LegalHelperApp(
      isDarkMode: false)); // 👈 Set true if you want dark mode initially
}

class LegalHelperApp extends StatelessWidget {
  final bool isDarkMode;

  const LegalHelperApp({
    super.key,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(
      () => GetMaterialApp(
        title: 'NyaySetu - LegalHelper',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.themeMode,
        translations: AppTranslations(),
        locale: themeController.locale,
        fallbackLocale: const Locale('en', 'US'),
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    );
  }
}
