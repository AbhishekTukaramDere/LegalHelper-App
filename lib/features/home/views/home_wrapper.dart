import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';
import '../../../data/models/role_enum.dart';
import 'citizen_home_screen.dart';
import 'lawyer_home_screen.dart';
import 'student_home_screen.dart';

class HomeWrapper extends StatelessWidget {
  const HomeWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final storageService = Get.find<StorageService>();
    final roleString = storageService.userRole;

    final role = UserRole.values.firstWhere(
      (e) => e.name == roleString,
      orElse: () => UserRole.citizen,
    );

    switch (role) {
      case UserRole.lawyer:
        return const LawyerHomeScreen();
      case UserRole.student:
        return const StudentHomeScreen();
      case UserRole.citizen:
      default:
        return const CitizenHomeScreen();
    }
  }
}
