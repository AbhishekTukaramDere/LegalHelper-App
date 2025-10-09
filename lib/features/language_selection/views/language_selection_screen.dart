import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../../../core/services/storage_service.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Language')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LanguageTile('English', 'en'),
            _LanguageTile('हिंदी', 'hi'),
            _LanguageTile('मराठी', 'mr'),
          ],
        ),
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String title;
  final String code;

  const _LanguageTile(this.title, this.code);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontSize: 20)),
      onTap: () async {
        final storage = Get.find<StorageService>();
        await storage.setLanguage(code);
        Get.offAllNamed(Routes.HOME);
      },
    );
  }
}
