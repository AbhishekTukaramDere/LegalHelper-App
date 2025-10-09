import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../services/storage_service.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final storageService = Get.find<StorageService>();

    return IconButton(
      onPressed: () async {
        final currentMode = Get.isDarkMode;
        await storageService.setDarkMode(!currentMode);
        Get.changeThemeMode(!currentMode ? ThemeMode.dark : ThemeMode.light);
      },
      icon: Icon(
        Get.isDarkMode ? Icons.light_mode : Icons.dark_mode,
        color: AppColors.textWhite,
      ),
      tooltip: Get.isDarkMode ? 'Light Mode' : 'Dark Mode',
    );
  }
}
