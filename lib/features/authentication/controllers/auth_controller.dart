// lib/features/authentication/controllers/auth_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/models/role_enum.dart';
import '../../../routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';

class AuthController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  // Text Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Observable variables
  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkAuthState();
  }

  // Check if user is already logged in
  Future<void> _checkAuthState() async {
    final currentUser = await _authRepository.getCurrentUser();
    if (currentUser != null) {
      // User is already signed in, navigate to home
      Get.offAllNamed(Routes.HOME);
    }
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  // Login
  Future<void> login() async {
    if (!_validateLogin()) return;

    try {
      isLoading.value = true;

      final user = await _authRepository.signIn(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      // Save additional user info to storage
      await _storageService.setUserId(user.uid);
      await _storageService.setUserEmail(user.email);
      if (user.displayName != null) {
        await _storageService.setDisplayName(user.displayName!);
      }

      Get.offAllNamed(Routes.HOME);

      Get.snackbar(
        'Success',
        'Welcome back, ${user.displayName ?? 'User'}!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Login Failed',
        e.toString().replaceAll('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Register
  Future<void> register() async {
    if (!_validateRegister()) return;

    try {
      isLoading.value = true;

      final roleString = _storageService.userRole;
      final role = UserRole.values.firstWhere(
        (e) => e.name == roleString,
        orElse: () => UserRole.citizen,
      );

      final user = await _authRepository.signUp(
        email: emailController.text.trim(),
        password: passwordController.text,
        displayName: nameController.text.trim(),
        role: role,
      );

      // Save additional user info to storage
      await _storageService.setUserId(user.uid);
      await _storageService.setUserEmail(user.email);
      await _storageService.setDisplayName(user.displayName ?? '');

      Get.offAllNamed(Routes.HOME);

      Get.snackbar(
        'Welcome!',
        'Your account has been created successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Registration Failed',
        e.toString().replaceAll('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Forgot Password
  Future<void> forgotPassword() async {
    if (emailController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your email address',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
      return;
    }

    if (!GetUtils.isEmail(emailController.text.trim())) {
      Get.snackbar(
        'Error',
        'Please enter a valid email address',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
      return;
    }

    try {
      isLoading.value = true;

      await _authRepository.resetPassword(emailController.text.trim());

      Get.snackbar(
        'Email Sent',
        'Password reset link has been sent to your email',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString().replaceAll('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Google Sign In (To be implemented)
  Future<void> signInWithGoogle() async {
    Get.snackbar(
      'Coming Soon',
      'Google Sign-In will be available soon!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }

  // Continue as Guest
  Future<void> continueAsGuest() async {
    await _storageService.setLoggedIn(false);
    await _storageService.setUserRole('citizen');
    Get.offAllNamed(Routes.HOME);
  }

  // Logout
  Future<void> logout() async {
    try {
      await _authRepository.signOut();
      Get.offAllNamed(Routes.LOGIN);

      Get.snackbar(
        'Logged Out',
        'You have been successfully logged out',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to log out: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    }
  }

  // Validate Login
  bool _validateLogin() {
    if (emailController.text.trim().isEmpty) {
      _showError('Please enter your email');
      return false;
    }
    if (!GetUtils.isEmail(emailController.text.trim())) {
      _showError('Please enter a valid email');
      return false;
    }
    if (passwordController.text.isEmpty) {
      _showError('Please enter your password');
      return false;
    }
    return true;
  }

  // Validate Register
  bool _validateRegister() {
    if (nameController.text.trim().isEmpty) {
      _showError('Please enter your name');
      return false;
    }
    if (emailController.text.trim().isEmpty) {
      _showError('Please enter your email');
      return false;
    }
    if (!GetUtils.isEmail(emailController.text.trim())) {
      _showError('Please enter a valid email');
      return false;
    }
    if (passwordController.text.isEmpty) {
      _showError('Please enter a password');
      return false;
    }
    if (passwordController.text.length < 6) {
      _showError('Password must be at least 6 characters');
      return false;
    }
    if (confirmPasswordController.text != passwordController.text) {
      _showError('Passwords do not match');
      return false;
    }
    return true;
  }

  // Helper method to show errors
  void _showError(String message) {
    Get.snackbar(
      'Validation Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: AppColors.textWhite,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
