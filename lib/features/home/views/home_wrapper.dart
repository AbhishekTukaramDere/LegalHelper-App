import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/widget/menu_drawer.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';

import '../../../widgets/role_bottom_nav.dart';
import '../controllers/home_nav_controller.dart';
import 'citizen_home_screen.dart';
import 'lawyer_home_screen.dart';
import 'student_home_screen.dart';
import '../../../core/constants/app_colors.dart';

class HomeWrapper extends StatelessWidget {
  const HomeWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final storage = Get.find<StorageService>();
    final nav = Get.put(HomeNavController(), permanent: true);

    Widget bodyByIndex(int idx) {
      switch (idx) {
        case 0:
          return const CitizenHomeScreen();
        case 1:
          return const StudentHomeScreen();
        case 2:
          return const LawyerHomeScreen();
        default:
          return const CitizenHomeScreen();
      }
    }

    return Obx(() {
      final body = bodyByIndex(nav.currentIndex.value);

      return Scaffold(
        drawer: const MenuDrawer(),
        appBar: AppBar(
          title: const Text('LegalHelper'),
          leading: Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openDrawer(),
              tooltip: 'Menu',
            ),
          ),
        ),
        body: body,
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'fab_wrapper',
          onPressed: () => Get.toNamed(Routes.AI_CHAT),
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.textWhite,
          icon: const Icon(Icons.psychology_outlined, size: 26),
          label: const Text(
            'Ask AI',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          elevation: 6,
          shape: const StadiumBorder(),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        bottomNavigationBar: RoleBottomNav(
          onTap: (idx) async {
            final role = nav.roleForIndex(idx);
            if (storage.setUserRole != null) {
              await storage.setUserRole(role);
            }
          },
        ),
        backgroundColor: AppColors.backgroundLight,
      );
    });
  }
}
