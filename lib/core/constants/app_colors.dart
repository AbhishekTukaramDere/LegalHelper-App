// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AppColors {
//   AppColors._();

//   // Static colors (never change)
//   static const Color white = Colors.white;
//   static const Color white70 = Color(0xB3FFFFFF);
//   static const Color white24 = Color(0x3DFFFFFF);
//   static const Color lightBlueAccent = Colors.lightBlueAccent;

//   // Primary Brand Colors
//   static const Color primaryBlue = Color(0xFF2563EB);
//   static const Color primaryDark = Color(0xFF1E40AF);
//   static const Color accent = Color(0xFF60A5FA);
//   static const Color primaryGold = Color(0xFFD4AF37);

//   // Dynamic Background Colors
//   static Color get backgroundLight =>
//       Get.isDarkMode ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);

//   static Color get backgroundDark =>
//       Get.isDarkMode ? const Color(0xFF000000) : const Color(0xFF1E293B);

//   static Color get cardLight =>
//       Get.isDarkMode ? const Color(0xFF1E293B) : Colors.white;

//   static Color get cardDark =>
//       Get.isDarkMode ? const Color(0xFF0F172A) : const Color(0xFF1E293B);

//   // Dynamic Text Colors
//   static Color get textPrimary =>
//       Get.isDarkMode ? Colors.white : const Color(0xFF0F172A);

//   static Color get textSecondary =>
//       Get.isDarkMode ? const Color(0xFFCBD5E1) : const Color(0xFF64748B);

//   static Color get textTertiary =>
//       Get.isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF94A3B8);

//   static const Color textWhite = Colors.white;

//   // Status Colors
//   static const Color success = Color(0xFF10B981);
//   static const Color warning = Color(0xFFF59E0B);
//   static const Color error = Color(0xFFEF4444);
//   static const Color info = Color(0xFF3B82F6);

//   // Role Colors
//   static const Color citizenColor = Color(0xFF8B5CF6);
//   static const Color lawyerColor = Color(0xFFEF4444);
//   static const Color studentColor = Color(0xFF10B981);

//   // Gradients
//   static const LinearGradient primaryGradient = LinearGradient(
//     colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );

//   static LinearGradient get cardGradient => LinearGradient(
//         colors: Get.isDarkMode
//             ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
//             : [const Color(0xFFFFFFFF), const Color(0xFFF8FAFC)],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       );

//   // Divider Colors
//   static Color get dividerColor =>
//       Get.isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

//   // Border Colors
//   static Color get borderColor =>
//       Get.isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

//   // Shadow Colors
//   static Color get shadowColor => Get.isDarkMode
//       ? Colors.black.withValues(alpha: 0.3)
//       : Colors.black.withValues(alpha: 0.1);
// }

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Static colors (never change)
  static const Color white = Colors.white;
  static const Color white70 = Color(0xB3FFFFFF);
  static const Color white24 = Color(0x3DFFFFFF);
  static const Color lightBlueAccent = Colors.lightBlueAccent;

  // Primary Brand Colors
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1E40AF);
  static const Color accent = Color(0xFF60A5FA);
  static const Color primaryGold = Color(0xFFD4AF37);

  // Static Background Colors for ThemeData definition only
  static const Color backgroundLightLight = Color(0xFFF8FAFC);
  static const Color backgroundLightDark = Color(0xFF0F172A);

  static const Color cardLightLight = Colors.white;
  static const Color cardLightDark = Color(0xFF1E293B);

  // Static Text Colors for ThemeData definition only
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textPrimaryDark = Colors.white;

  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);

  static const Color textTertiary = Color(0xFF94A3B8);

  static const Color textWhite = Colors.white;

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Role Colors
  static const Color citizenColor = Color(0xFF8B5CF6);
  static const Color lawyerColor = Color(0xFFEF4444);
  static const Color studentColor = Color(0xFF10B981);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Divider Colors for ThemeData only
  static const Color dividerLight = Color(0xFFE2E8F0);
  static const Color dividerDark = Color(0xFF334155);

  // Border Colors for ThemeData only
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color borderDark = Color(0xFF334155);

  // Shadow Colors for ThemeData only
  // For shadows, you may want to define them in ThemeData or BoxShadow directly
}
