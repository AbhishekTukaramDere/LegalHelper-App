import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// class StorageService extends GetxService {
//   late SharedPreferences _prefs;

//   Future<StorageService> init() async {
//     _prefs = await SharedPreferences.getInstance();
//     return this;
//   }

//   // Check if first launch
//   bool get isFirstLaunch => _prefs.getBool('is_first_launch') ?? true;

//   Future<void> setFirstLaunchComplete() async {
//     await _prefs.setBool('is_first_launch', false);
//   }

//   // Language
//   String get selectedLanguage => _prefs.getString('selected_language') ?? 'en';

//   Future<void> setLanguage(String language) async {
//     await _prefs.setString('selected_language', language);
//   }

//   // Authentication
//   bool get isLoggedIn => _prefs.getBool('is_logged_in') ?? false;

//   Future<void> setLoggedIn(bool value) async {
//     await _prefs.setBool('is_logged_in', value);
//   }

//   // User Role
//   String get userRole => _prefs.getString('user_role') ?? 'citizen';

//   Future<void> setUserRole(String role) async {
//     await _prefs.setString('user_role', role);
//   }

//   // Clear all data on logout
//   Future<void> clearAll() async {
//     await _prefs.clear();
//     // Keep first launch flag
//     await _prefs.setBool('is_first_launch', false);
//   }

//   // Generic methods
//   Future<bool> write(String key, dynamic value) async {
//     if (value is String) {
//       return await _prefs.setString(key, value);
//     } else if (value is bool) {
//       return await _prefs.setBool(key, value);
//     } else if (value is int) {
//       return await _prefs.setInt(key, value);
//     } else if (value is double) {
//       return await _prefs.setDouble(key, value);
//     } else if (value is List<String>) {
//       return await _prefs.setStringList(key, value);
//     }
//     return false;
//   }

//   T? read<T>(String key) {
//     return _prefs.get(key) as T?;
//   }

//   Future<bool> remove(String key) async {
//     return await _prefs.remove(key);
//   }
// }

class StorageService extends GetxService {
  late SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  // Check if first launch
  bool get isFirstLaunch => _prefs.getBool('is_first_launch') ?? true;

  Future<void> setFirstLaunchComplete() async {
    await _prefs.setBool('is_first_launch', false);
  }

  // Language
  String get selectedLanguage => _prefs.getString('selected_language') ?? 'en';

  Future<void> setLanguage(String language) async {
    await _prefs.setString('selected_language', language);
  }

  // Authentication
  bool get isLoggedIn => _prefs.getBool('is_logged_in') ?? false;

  Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool('is_logged_in', value);
  }

  // User Role
  String get userRole => _prefs.getString('user_role') ?? 'citizen';

  Future<void> setUserRole(String role) async {
    await _prefs.setString('user_role', role);
  }

  // ✨ NEW: Theme Mode
  bool get isDarkMode => _prefs.getBool('dark_mode') ?? false;

  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool('dark_mode', value);
  }

  // ✨ NEW: Notifications
  bool get notificationsEnabled => _prefs.getBool('notifications') ?? true;

  Future<void> setNotifications(bool value) async {
    await _prefs.setBool('notifications', value);
  }

  // ✨ NEW: Biometric
  bool get biometricEnabled => _prefs.getBool('biometric') ?? false;

  Future<void> setBiometric(bool value) async {
    await _prefs.setBool('biometric', value);
  }

  // Clear all data on logout
  Future<void> clearAll() async {
    await _prefs.clear();
    // Keep first launch flag
    await _prefs.setBool('is_first_launch', false);
  }

  // Generic methods
  Future<bool> write(String key, dynamic value) async {
    if (value is String) {
      return await _prefs.setString(key, value);
    } else if (value is bool) {
      return await _prefs.setBool(key, value);
    } else if (value is int) {
      return await _prefs.setInt(key, value);
    } else if (value is double) {
      return await _prefs.setDouble(key, value);
    } else if (value is List<String>) {
      return await _prefs.setStringList(key, value);
    }
    return false;
  }

  T? read<T>(String key) {
    return _prefs.get(key) as T?;
  }

  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }
}

  Future<void> setUserRole(String role) async {
    await _box.write('user_role', role);
  }
