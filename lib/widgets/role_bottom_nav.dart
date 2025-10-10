import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/app_colors.dart';
import '../features/home/controllers/home_nav_controller.dart';

class RoleBottomNav extends StatelessWidget {
  final ValueChanged<int> onTap;
  const RoleBottomNav({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(HomeNavController(), permanent: true);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.cardLight,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Obx(() => Row(
              children: [
                _item(
                  icon: Icons.person_outline,
                  label: 'Citizen',
                  selected: c.currentIndex.value == 0,
                  onTap: () {
                    c.setIndex(0);
                    onTap(0);
                  },
                ),
                _item(
                  icon: Icons.school_outlined,
                  label: 'Student',
                  selected: c.currentIndex.value == 1,
                  onTap: () {
                    c.setIndex(1);
                    onTap(1);
                  },
                ),
                _item(
                  icon: Icons.gavel_outlined,
                  label: 'Lawyer',
                  selected: c.currentIndex.value == 2,
                  onTap: () {
                    c.setIndex(2);
                    onTap(2);
                  },
                ),
              ],
            )),
      ),
    );
  }

  Widget _item({
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryBlue.withOpacity(0.06) : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: selected ? AppColors.primaryBlue : AppColors.textSecondary,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.primaryBlue : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
