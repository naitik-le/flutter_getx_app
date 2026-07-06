import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary brand colors
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF4F46E5);

  // Secondary brand colors
  static const Color secondary = Color(0xFF8B5CF6); // Violet
  static const Color secondaryLight = Color(0xFFA78BFA);
  static const Color secondaryDark = Color(0xFF7C3AED);

  // Accent / Status colors
  static const Color accent = Color(0xFFEC4899); // Pink
  static const Color success = Color(0xFF10B981); // Emerald
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFEF4444); // Rose
  static const Color info = Color(0xFF3B82F6); // Blue

  // Light Mode colors
  static const Color bgLight = Color(0xFFF8FAFC);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color borderLight = Color(0xFFE2E8F0);

  // Dark Mode colors (Dark Neon Palette)
  static const Color bgDark = Color(0xFF17181F);
  static const Color surfaceDark = Color(0xFF1E1F28);
  static const Color textPrimaryDark = Color(0xFFEEEDF0);
  static const Color textSecondaryDark = Color(0xFF8F909A);
  static const Color borderDark = Color(0xFF252632);

  // Neon Dark Mode brand colors
  static const Color primaryDarkTheme = Color(0xFF6C72CB);
  static const Color secondaryDarkTheme = Color(0xFFCB69C1);

  // Gradient definitions
  static const Gradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient primaryGradientDark = LinearGradient(
    colors: [primaryDarkTheme, secondaryDarkTheme],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient accentGradient = LinearGradient(
    colors: [secondary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
