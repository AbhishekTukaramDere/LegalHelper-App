import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  late final SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  // --- App Lifecycle ---
  bool get isFirstLaunch => _prefs.getBool('is_first_launch') ?? true;
  Future<void> setFirstLaunchComplete() =>
      _prefs.setBool('is_first_launch', false);

  // --- Settings ---
  String get selectedLanguage => _prefs.getString('selected_language') ?? 'en';
  Future<void> setLanguage(String language) =>
      _prefs.setString('selected_language', language);

  bool get isDarkMode => _prefs.getBool('dark_mode') ?? false;
  Future<void> setDarkMode(bool value) => _prefs.setBool('dark_mode', value);

  bool get notificationsEnabled => _prefs.getBool('notifications') ?? true;
  Future<void> setNotifications(bool value) =>
      _prefs.setBool('notifications', value);

  bool get biometricEnabled => _prefs.getBool('biometric') ?? false;
  Future<void> setBiometric(bool value) => _prefs.setBool('biometric', value);

  // --- Authentication & User Data ---
  bool get isLoggedIn => _prefs.getBool('is_logged_in') ?? false;
  Future<void> setLoggedIn(bool value) => _prefs.setBool('is_logged_in', value);

  String get userRole => _prefs.getString('user_role') ?? 'citizen';
  Future<void> setUserRole(String role) => _prefs.setString('user_role', role);

  // --- Data Management ---
  Future<void> clearAllOnLogout() async {
    // Save the theme mode before clearing
    final bool darkMode = isDarkMode;

    await _prefs.clear();

    // Restore persistent settings after clearing
    await setFirstLaunchComplete(); // It's not the first launch anymore
    await setDarkMode(darkMode); // Persist the user's theme choice
  }

  // --- Generic Methods (Use with caution) ---
  Future<bool> write(String key, dynamic value) {
    if (value is String) return _prefs.setString(key, value);
    if (value is bool) return _prefs.setBool(key, value);
    if (value is int) return _prefs.setInt(key, value);
    if (value is double) return _prefs.setDouble(key, value);
    if (value is List<String>) return _prefs.setStringList(key, value);
    // Consider logging an error for unsupported types
    return Future.value(false);
  }

  T? read<T>(String key) {
    // This generic read is okay, but prefer the specific getters above
    return _prefs.get(key) as T?;
  }

  Future<bool> remove(String key) => _prefs.remove(key);

  Future<void> saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  // Add this method:
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
