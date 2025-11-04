// lib/features/profile/controllers/profile_controller.dart
import 'package:get/get.dart';
import 'package:legal_helper/data/models/user_model.dart';
import 'package:legal_helper/data/repositories/auth_repository.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';

class ProfileController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  // 1. Inject AuthRepository to get full user data
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  // 2. Store the full user model
  final Rxn<UserModel> user = Rxn<UserModel>();

  // 3. Keep isLoading for UI feedback
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  // 4. Update loadUserProfile to fetch from Firestore
  Future<void> loadUserProfile() async {
    isLoading.value = true;
    try {
      // Fetch the full user model from the repository
      user.value = await _authRepository.getCurrentUser();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  // 5. Logout function remains the same
  Future<void> logout() async {
    Get.defaultDialog(
      title: 'Logout',
      middleText: 'Are you sure you want to logout?',
      textConfirm: 'Yes',
      textCancel: 'No',
      confirmTextColor: AppColors.textWhite,
      onConfirm: () async {
        // We still use _storageService to clear local data
        await _storageService.clearAllOnLogout();
        // We also sign out from Firebase
        await _authRepository.signOut();
        Get.back();
        Get.offAllNamed(Routes.LOGIN);
      },
    );
  }
}
