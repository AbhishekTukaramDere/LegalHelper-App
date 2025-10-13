import 'package:get/get.dart';
import '../../core/services/storage_service.dart';
import '../models/user_model.dart';
import '../models/role_enum.dart';

class AuthRepository extends GetxService {
  final StorageService _storageService = Get.find<StorageService>();

  Future<UserModel> signUp({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  }) async {
    // Mock implementation
    await Future.delayed(const Duration(seconds: 1));

    final user = UserModel(
      uid: DateTime.now().toString(),
      email: email,
      displayName: displayName,
      role: role,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await _storageService.setLoggedIn(true);
    return user;
  }

  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    // Mock implementation
    await Future.delayed(const Duration(seconds: 1));

    final user = UserModel(
      uid: DateTime.now().toString(),
      email: email,
      displayName: 'User',
      role: UserRole.citizen,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await _storageService.setLoggedIn(true);
    return user;
  }

  Future<void> signOut() async {
    await _storageService.clearAll();
  }

  Future<UserModel?> getCurrentUser() async {
    if (!_storageService.isLoggedIn) return null;

    return UserModel(
      uid: '1',
      email: 'user@example.com',
      displayName: 'Test User',
      role: UserRole.citizen,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  Future<void> updateProfile(UserModel user) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
