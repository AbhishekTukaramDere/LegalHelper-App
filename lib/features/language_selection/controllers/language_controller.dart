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

  void selectLanguage(String language) {
    selectedLanguage.value = language;
  }

  Future<void> saveLanguageAndProceed() async {
    await _storageService.setLanguage(selectedLanguage.value);

    // Check if user is logged in
    if (_storageService.isLoggedIn) {
      Get.offAllNamed(Routes.HOME);
    } else {
      Get.offAllNamed(Routes.ROLE_SELECTION);
    }
  }
}
