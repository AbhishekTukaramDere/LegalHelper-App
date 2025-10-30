import 'package:get/get.dart';
import 'package:legal_helper/data/models/user_model.dart';
import '../../../data/models/role_enum.dart';
import '../../../core/services/storage_service.dart';
import '../../../data/repositories/auth_repository.dart'; // Import AuthRepository
import '../../../routes/app_routes.dart';

class RoleSelectionController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  // Add AuthRepository to update Firestore
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final selectedRole = Rx<UserRole>(UserRole.citizen);

  @override
  void onInit() {
    super.onInit();
    // Set default role from storage if it exists
    final currentRole = _storageService.userRole;
    selectedRole.value = UserRole.values.firstWhere(
      (e) => e.name == currentRole,
      orElse: () => UserRole.citizen,
    );
  }

  void selectRole(UserRole role) {
    selectedRole.value = role;
  }

  // Renamed from proceedToAuth to saveRoleAndProceed
  Future<void> saveRoleAndProceed() async {
    try {
      // 1. Update local storage
      await _storageService.setUserRole(selectedRole.value.name);

      // 2. Update Firestore
      final currentUser = _authRepository.currentFirebaseUser;
      if (currentUser != null) {
        // Get the full user model
        final userModel = await _authRepository.getCurrentUser();
        if (userModel != null) {
          // Create an updated user model with the new role
          final updatedUser = UserModel(
            uid: userModel.uid,
            email: userModel.email,
            displayName: userModel.displayName,
            role: selectedRole.value, // Set the new role
            createdAt: userModel.createdAt,
            updatedAt: DateTime.now(), // Update the timestamp
            phoneNumber: userModel.phoneNumber,
            photoUrl: userModel.photoUrl,
            selectedLanguage: userModel.selectedLanguage,
          );
          // Save the updated profile to Firestore
          await _authRepository.updateProfile(updatedUser);
        }
      }

      // 3. Navigate to Home
      // Use offAllNamed to clear the auth stack and make Home the new root
      final role =
          _storageService.userRole; // Or controller.selectedRole.value.name
      if (role == 'citizen') {
        Get.offAllNamed(Routes.CITIZEN_HOME);
      } else if (role == 'student') {
        Get.offAllNamed(Routes.STUDENT_HOME);
      } else {
        Get.offAllNamed(Routes.LAWYER_HOME);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to update role: ${e.toString()}');
    }
  }
}
