import 'package:get/get.dart';
import '../../../core/services/storage_service.dart';

class HomeNavController extends GetxController {
  final RxInt currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final storage = Get.find<StorageService>();
    final role = storage.userRole;
    switch (role) {
      case 'citizen':
        currentIndex.value = 0;
        break;
      case 'student':
        currentIndex.value = 1;
        break;
      case 'lawyer':
        currentIndex.value = 2;
        break;
      default:
        currentIndex.value = 0;
    }
  }

  void setIndex(int idx) => currentIndex.value = idx;

  String roleForIndex(int idx) {
    switch (idx) {
      case 0:
        return 'citizen';
      case 1:
        return 'student';
      case 2:
        return 'lawyer';
      default:
        return 'citizen';
    }
  }
}
