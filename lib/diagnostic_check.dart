import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Core imports
import 'core/constants/app_colors.dart';
import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'core/services/storage_service.dart';

// Feature imports - check each one
import 'features/splash/controllers/splash_controller.dart';
import 'features/onboarding/controllers/onboarding_controller.dart';
import 'features/language_selection/controllers/language_controller.dart';
import 'features/role_selection/controllers/role_selection_controller.dart';
import 'features/authentication/controllers/auth_controller.dart';
import 'features/home/controllers/citizen_home_controller.dart';
import 'features/home/controllers/lawyer_home_controller.dart';
import 'features/home/controllers/student_home_controller.dart';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: const Text('Diagnostic Check')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 100),
            SizedBox(height: 20),
            Text(
              'All imports successful! ✅',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ),
  ));
}
