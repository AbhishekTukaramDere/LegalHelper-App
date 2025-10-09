import 'package:get/get.dart';

class LanguageController extends GetxController {
  final selectedLanguage = 'en'.obs;

  void selectLanguage(String language) {
    selectedLanguage.value = language;
  }
}
