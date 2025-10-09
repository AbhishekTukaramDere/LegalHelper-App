import 'package:get/get.dart';
import '../../../data/models/role_enum.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';

class RoleSelectionController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();

  final selectedRole = Rx<UserRole>(UserRole.citizen);

  void selectRole(UserRole role) {
    selectedRole.value = role;
  }

  Future<void> proceedToAuth() async {
    await _storageService.setUserRole(selectedRole.value.name);
    Get.toNamed(Routes.LOGIN);
  }
}
