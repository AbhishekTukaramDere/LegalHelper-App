import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../controllers/theme_controller.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(() => IconButton(
          onPressed: () {
            themeController.toggleTheme();
          },
          icon: Icon(
            themeController.themeMode == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode,
            color: AppColors.textWhite,
          ),
          tooltip: themeController.themeMode == ThemeMode.dark
              ? 'Light Mode'
              : 'Dark Mode',
        ));
  }
}
