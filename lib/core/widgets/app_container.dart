import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../extensions/size_extensions.dart';

class AppContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Color? backgroundColor;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final Gradient? gradient;

  const AppContainer({
    Key? key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius = 16.0,
    this.backgroundColor,
    this.border,
    this.boxShadow,
    this.gradient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final defaultBgColor = backgroundColor ?? (isDark ? AppColors.surfaceDark : AppColors.surfaceLight);
    final defaultBorder = border ?? Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight, width: 1.0);

    final defaultBoxShadow =
        boxShadow ?? [BoxShadow(color: (isDark ? Colors.black : Colors.grey).withValues(alpha: isDark ? 0.4 : 0.05), blurRadius: 10.r, offset: Offset(0, 4.h))];

    return Container(
      width: width,
      height: height,
      padding: padding ?? EdgeInsets.all(AppConstants.spaceMr),
      margin: margin,
      decoration: BoxDecoration(
        color: gradient == null ? defaultBgColor : null,
        gradient: gradient,
        border: defaultBorder,
        borderRadius: BorderRadius.circular(borderRadius.r),
        boxShadow: defaultBoxShadow,
      ),
      child: child,
    );
  }
}
