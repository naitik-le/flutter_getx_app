import 'package:flutter_getx_app/core/extensions/size_extensions.dart';

class AppConstants {
  AppConstants._();

  // API Configuration
  static const int connectTimeout = 15000; // 15s
  static const int receiveTimeout = 15000; // 15s
  static const int maxRetries = 3;

  // Local Storage Keys
  static const String themeKey = 'is_dark_mode';
  static const String tokenKey = 'auth_token';

  // Layout Spacing Design Tokens (base reference values)
  static const double spaceXS = 4.0;
  static const double spaceS = 8.0;
  static const double spaceSM = 12.0;
  static const double spaceM = 16.0;
  static const double spaceL = 24.0;
  static const double spaceXL = 32.0;

  // Responsive Spacing — use these in UI widgets
  static double get spaceXSr => spaceXS.h;
  static double get spaceSr => spaceS.h;
  static double get spaceSMr => spaceSM.h;
  static double get spaceMr => spaceM.h;
  static double get spaceLr => spaceL.h;
  static double get spaceXLr => spaceXL.h;

  // Layout Radius Design Tokens (base reference values)
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;

  // Responsive Radius — use these in UI widgets
  static double get radiusSr => radiusS.r;
  static double get radiusMr => radiusM.r;
  static double get radiusLr => radiusL.r;
  static double get radiusXLr => radiusXL.r;

  // Failure Messages
  static const String serverFailureMsg = 'Server occurred an error. Please try again later.';
  static const String networkFailureMsg = 'No Internet Connection. Please check your network status.';
  static const String unexpectedFailureMsg = 'Unexpected error occurred. Please try again.';
}
