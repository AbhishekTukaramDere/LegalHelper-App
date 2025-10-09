import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/app_theme.dart';
import 'features/home/controllers/home_controller.dart';
import 'features/home/views/home_page.dart';

void main() {
  runApp(const LegalHelperApp());
}

class LegalHelperApp extends StatelessWidget {
  const LegalHelperApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'LegalHelper',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialBinding: BindingsBuilder(() {
        Get.put(HomeController());
      }),
      home: const HomePage(),
    );
  }
}
