import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';

class ProfileController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  
  final userName = 'User'.obs;
  final userEmail = 'user@example.com'.obs;
  final userRole = 'Citizen'.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  Future<void> loadUserProfile() async {
    isLoading.value = true;
    try {
      final name = _storageService.read<String>('user_name');
      final email = _storageService.read<String>('user_email');
      final role = _storageService.userRole;
      
      if (name != null) userName.value = name;
      if (email != null) userEmail.value = email;
      userRole.value = role;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    Get.defaultDialog(
      title: 'Logout',
      middleText: 'Are you sure you want to logout?',
      textConfirm: 'Yes',
      textCancel: 'No',
      confirmTextColor: AppColors.textWhite,
      onConfirm: () async {
        await _storageService.clearAll();
        Get.back();
        Get.offAllNamed(Routes.LOGIN);
      },
    );
  }
}
