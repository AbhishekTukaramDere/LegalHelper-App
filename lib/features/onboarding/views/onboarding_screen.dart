import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../../../core/services/storage_service.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to NyaySetu'),
        actions: [
          TextButton(
            onPressed: () async {
              final storage = Get.find<StorageService>();
              await storage.setFirstLaunchComplete();
              Get.offAllNamed(Routes.LOGIN);
            },
            child: const Text('Skip'),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.balance, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              'Onboarding Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final storage = Get.find<StorageService>();
                await storage.setFirstLaunchComplete();
                Get.offAllNamed(Routes.LOGIN);
              },
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}
