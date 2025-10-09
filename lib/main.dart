import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize Services
  final storageService = await Get.putAsync(() => StorageService().init());

  runApp(LegalHelperApp(isDarkMode: storageService.isDarkMode));
}

class LegalHelperApp extends StatelessWidget {
  final bool isDarkMode;

  const LegalHelperApp({Key? key, required this.isDarkMode}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'NyaySetu - LegalHelper',
      debugShowCheckedModeBanner: false,

      // ✨ Theme Configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.system,

      // Routes
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}
