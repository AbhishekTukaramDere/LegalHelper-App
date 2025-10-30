import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/core/constants/app_strings.dart';
import 'package:legal_helper/data/models/role_enum.dart';
import '../controllers/role_selection_controller.dart';

class RoleSelectionScreen extends GetView<RoleSelectionController> {
  const RoleSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textWhite),
          onPressed: () {
            Get.back();
          },
          tooltip: 'Back',
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  AppStrings.appName,
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite),
                ),
                const SizedBox(height: 8),
                Text(
                  AppStrings.tagline,
                  style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textWhite.withOpacity(0.9)),
                ),
                const SizedBox(height: 60),
                Expanded(
                  child: SingleChildScrollView(
                    child: Obx(() => Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoleCard(
                              role: UserRole.citizen,
                              icon: Icons.person,
                              color: AppColors.citizenColor,
                              isSelected: controller.selectedRole.value ==
                                  UserRole.citizen,
                              onTap: () =>
                                  controller.selectRole(UserRole.citizen),
                            ),
                            const SizedBox(height: 20),
                            RoleCard(
                              role: UserRole.lawyer,
                              icon: Icons.gavel,
                              color: AppColors.lawyerColor,
                              isSelected: controller.selectedRole.value ==
                                  UserRole.lawyer,
                              onTap: () =>
                                  controller.selectRole(UserRole.lawyer),
                            ),
                            const SizedBox(height: 20),
                            RoleCard(
                              role: UserRole.student,
                              icon: Icons.school,
                              color: AppColors.studentColor,
                              isSelected: controller.selectedRole.value ==
                                  UserRole.student,
                              onTap: () =>
                                  controller.selectRole(UserRole.student),
                            ),
                          ],
                        )),
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: Obx(() => ElevatedButton(
                        onPressed: controller.selectedRole.value != null
                            ? controller.saveRoleAndProceed
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: controller.selectedRole.value != null
                              ? AppColors.textWhite
                              : AppColors.textWhite.withOpacity(0.5),
                          foregroundColor: AppColors.primaryBlue,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      )),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RoleCard extends StatelessWidget {
  final UserRole role;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const RoleCard({
    Key? key,
    required this.role,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.textWhite
              : AppColors.textWhite.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : AppColors.textWhite.withOpacity(0.5),
            width: isSelected ? 4 : 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(0, 0),
                  )
                ]
              : null,
        ),
        child: Row(
          children: [
            AnimatedScale(
              scale: isSelected ? 1.1 : 1.0,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color:
                      isSelected ? color : AppColors.textWhite.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: isSelected
                      ? AppColors.textWhite
                      : AppColors.textWhite.withOpacity(0.7),
                  size: 32,
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                role.displayName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? color : AppColors.textWhite,
                  shadows: isSelected
                      ? [
                          Shadow(
                            color: color.withOpacity(0.6),
                            offset: const Offset(2, 2),
                            blurRadius: 4,
                          )
                        ]
                      : null,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: color,
                size: 32,
              ),
          ],
        ),
      ),
    );
  }
}
