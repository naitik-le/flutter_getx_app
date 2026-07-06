import 'dart:math';
import '../utils/size_config.dart';

/// Responsive size extensions on [num].
///
/// Usage:
/// ```dart
/// SizedBox(height: 8.h)    // height-proportional
/// SizedBox(width: 16.w)    // width-proportional
/// BorderRadius.circular(12.r) // radius (min of w/h scale)
/// TextStyle(fontSize: 14.sp)  // scaled font size
/// ```
extension SizeExtension on num {
  /// Height-proportional value.
  double get h => this * SizeConfig.scaleHeight;

  /// Width-proportional value.
  double get w => this * SizeConfig.scaleWidth;

  /// Radius — uses the minimum of width/height scale so circles
  /// stay circular on any aspect ratio.
  double get r => this * min(SizeConfig.scaleWidth, SizeConfig.scaleHeight);

  /// Scaled font size — same logic as [r] for consistent text scaling.
  double get sp => this * min(SizeConfig.scaleWidth, SizeConfig.scaleHeight);
}
