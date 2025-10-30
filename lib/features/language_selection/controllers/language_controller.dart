import 'dart:ui';

import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';

class LanguageController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();

  final selectedLanguage = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    selectedLanguage.value = _storageService.selectedLanguage;
  }

  void selectLanguage(String code) {
    selectedLanguage.value = code;
  }

  Future<void> saveLanguageAndProceed() async {
    await _storageService.setLanguage(selectedLanguage.value);
    await _storageService.setFirstLaunchComplete();
    Get.updateLocale(_getLocale(selectedLanguage.value));
    // Changed from ROLE_SELECTION to LOGIN
    Get.offAllNamed(Routes.LOGIN);
  }

  /// Translates language code to Locale.
  Locale _getLocale(String code) {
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
