import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../data/models/user_model.dart';

class ProfileController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final user = Rxn<UserModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  Future<void> loadUserProfile() async {
    isLoading.value = true;
    try {
      final currentUser = await _authRepository.getCurrentUser();
      user.value = currentUser;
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
        await _authRepository.signOut();
        Get.back();
        Get.offAllNamed(Routes.LOGIN);
      },
    );
  }
}
