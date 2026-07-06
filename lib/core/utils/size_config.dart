import 'package:flutter/material.dart';

/// A responsive sizing utility that scales UI values proportionally
/// based on the device screen size relative to a design reference size.
///
/// Initialize once in the root widget via [SizeConfig.init(context)].
///
/// Design reference: iPhone 13 mini (375 × 812).
class SizeConfig {
  SizeConfig._();

  // Design reference dimensions
  static const double _designWidth = 375.0;
  static const double _designHeight = 812.0;

  // Device screen dimensions
  static late double screenWidth;
  static late double screenHeight;

  // Scale factors
  static late double scaleWidth;
  static late double scaleHeight;

  /// Initialize with the current [BuildContext].
  /// Call this once inside a [Builder] at the root of the widget tree.
  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    screenWidth = mediaQuery.size.width;
    screenHeight = mediaQuery.size.height;

    scaleWidth = screenWidth / _designWidth;
    scaleHeight = screenHeight / _designHeight;
  }

  // ── Device Type Helpers ──────────────────────────────────────────

  /// Mobile: width < 600
  static bool get isMobile => screenWidth < 600;

  /// Tablet: 600 <= width < 900
  static bool get isTablet => screenWidth >= 600 && screenWidth < 1025;

  /// Desktop: width >= 900
  static bool get isDesktop => screenWidth >= 1025;
}
