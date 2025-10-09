import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';

class CitizenHomeController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();

  final selectedTab = 0.obs;
  final userName = 'Citizen'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  void _loadUserData() {
    final name = _storageService.read<String>('user_name');
    if (name != null) {
      userName.value = name;
    }
  }

  void changeTab(int index) {
    selectedTab.value = index;

    switch (index) {
      case 0:
        // Home - already here
        break;
      case 1:
        Get.toNamed(Routes.PROFILE);
        break;
      case 2:
        Get.toNamed(Routes.SETTINGS);
        break;
    }
  }

  void onSearch(String query) {
    if (query.isEmpty) return;
    Get.snackbar('Search', 'Searching for: $query');
  }

  void onVoiceSearch() {
    Get.snackbar('Voice Search', 'Voice search activated');
  }
}
