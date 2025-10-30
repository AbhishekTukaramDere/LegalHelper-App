import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/language_controller.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LanguageController());

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 40),
            Text('select_language'.tr,
                style:
                    const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('choose_language'.tr,
                style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.secondary)),
            const SizedBox(height: 32),
            Obx(() => _LanguageOption(
                  title: 'English',
                  code: 'en',
                  selected: controller.selectedLanguage.value == 'en',
                  onTap: () => controller.selectLanguage('en'),
                )),
            const SizedBox(height: 16),
            Obx(() => _LanguageOption(
                  title: 'हिंदी',
                  code: 'hi',
                  selected: controller.selectedLanguage.value == 'hi',
                  onTap: () => controller.selectLanguage('hi'),
                )),
            const SizedBox(height: 16),
            Obx(() => _LanguageOption(
                  title: 'मराठी',
                  code: 'mr',
                  selected: controller.selectedLanguage.value == 'mr',
                  onTap: () => controller.selectLanguage('mr'),
                )),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: controller.saveLanguageAndProceed,
              child: Text('continue'.tr),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String title;
  final String code;
  final bool selected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.title,
    required this.code,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border:
              Border.all(color: selected ? AppColors.primaryBlue : Colors.grey),
          borderRadius: BorderRadius.circular(12),
          color: selected ? AppColors.primaryBlue.withOpacity(0.1) : null,
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected ? AppColors.primaryBlue : Colors.grey),
            const SizedBox(width: 12),
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    color: selected ? AppColors.primaryBlue : Colors.black)),
          ],
        ),
      ),
    );
  }
}
