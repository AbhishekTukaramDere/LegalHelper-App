import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    // Wait 3 seconds for splash animation
    await Future.delayed(const Duration(seconds: 3));

    // Check navigation logic
    if (_storageService.isFirstLaunch) {
      // First time opening app → Go to language selection
      Get.offAllNamed(Routes.LANGUAGE_SELECTION);
    } else if (!_storageService.isLoggedIn) {
      // Not logged in → Go to login
      Get.offAllNamed(Routes.LOGIN);
    } else {
      // Already logged in → Go to home
      Get.offAllNamed(Routes.HOME);
    }
  }
}
