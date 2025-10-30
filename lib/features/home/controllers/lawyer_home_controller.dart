import 'dart:async';
import 'package:get/get.dart';
import 'package:legal_helper/data/repositories/auth_repository.dart';
import '../../../core/services/storage_service.dart';
import '../../../data/repositories/case_repository.dart';
import '../../../data/repositories/appointment_repository.dart';
import '../../../routes/app_routes.dart';

class LawyerHomeController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final selectedTab = 0.obs;
  final userName = 'Lawyer'.obs;

  final activeCaseCount = 5.obs;
  final upcomingAppointmentCount = 3.obs;
  final isLoadingStats = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  @override
  void onClose() {
    super.onClose();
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
