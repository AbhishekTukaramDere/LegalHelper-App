import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final StorageService _storageService = Get.find<StorageService>();

  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void onInit() {
    super.onInit();
    _initializeAnimation();
    _navigateToNext();
  }

  void _initializeAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeOut),
    );

    animationController.forward();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));

    // Check if first launch
    if (_storageService.isFirstLaunch) {
      Get.offAllNamed(Routes.ONBOARDING);
    }
    // Check if logged in
    else if (_storageService.isLoggedIn) {
      // Check if language is selected
      if (_storageService.selectedLanguage.isEmpty ||
          _storageService.selectedLanguage == 'en') {
        Get.offAllNamed(Routes.LANGUAGE_SELECTION);
      } else {
        Get.offAllNamed(Routes.HOME);
      }
    }
    // Not logged in, go to login
    else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
