import 'package:get/get.dart';

class HomeController extends GetxController {
  // Observable variables
  var selectedCategory = 0.obs;
  var currentRoleIndex = 0.obs;
  var searchQuery = ''.obs;

  // Role types
  final List<String> roles = ['Citizen', 'Student', 'Lawyer'];

  // Change category tab
  void changeCategory(int index) {
    selectedCategory.value = index;
  }

  // Change user role
  void changeRole(int index) {
    currentRoleIndex.value = index;
    // Here you can add logic to filter content based on role
  }

  // Get current role
  String get currentRole => roles[currentRoleIndex.value];

  // Search functionality
  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  // Navigate to AI chat
  void openAIChat() {
    // TODO: Implement navigation to AI chat screen
    Get.snackbar(
      'AI Assistant',
      'Opening AI chat...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Handle support button
  void openVoiceSupport() {
    // TODO: Implement voice support
    Get.snackbar(
      'Voice Support',
      'Voice support activated',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
