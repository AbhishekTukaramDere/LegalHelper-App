import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppColors {
  AppColors._();

  static const Color white = Colors.white;
  static const Color white70 = Color(0xB3FFFFFF);
  static const Color white24 = Color(0x3DFFFFFF);
  static const Color lightBlueAccent = Colors.lightBlueAccent;

  // Get current theme mode
  static bool get isDarkMode => Get.isDarkMode;

  // Primary Brand Colors (Same for both themes)
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1E40AF);
  static const Color accent = Color(0xFF60A5FA);
  static const Color primaryGold = Color(0xFFD4AF37);

  // Dynamic Background Colors
  static Color get backgroundLight =>
      isDarkMode ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);

  static Color get backgroundDark =>
      isDarkMode ? const Color(0xFF000000) : const Color(0xFF1E293B);

  static Color get cardLight =>
      isDarkMode ? const Color(0xFF1E293B) : Colors.white;

  static Color get cardDark =>
      isDarkMode ? const Color(0xFF0F172A) : const Color(0xFF1E293B);

  // Dynamic Text Colors
  static Color get textPrimary =>
      isDarkMode ? Colors.white : const Color(0xFF0F172A);

  static Color get textSecondary =>
      isDarkMode ? const Color(0xFFCBD5E1) : const Color(0xFF64748B);

  static Color get textTertiary =>
      isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF94A3B8);

  static const Color textWhite = Colors.white;

  // Status Colors (Same for both themes)
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Role Colors (Same for both themes)
  static const Color citizenColor = Color(0xFF8B5CF6);
  static const Color lawyerColor = Color(0xFFEF4444);
  static const Color studentColor = Color(0xFF10B981);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get cardGradient => LinearGradient(
        colors: isDarkMode
            ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
            : [const Color(0xFFFFFFFF), const Color(0xFFF8FAFC)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );

  // Divider Colors
  static Color get dividerColor =>
      isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

  // Border Colors
  static Color get borderColor =>
      isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

  // Shadow Colors
  static Color get shadowColor => isDarkMode
      ? Colors.black.withOpacity(0.3)
      : Colors.black.withOpacity(0.1);
}
