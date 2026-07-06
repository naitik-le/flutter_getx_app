import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final dynamic title; // Can be a String or a Widget
  final bool isGradientTitle;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final double? elevation;
  final Color? backgroundColor;

  const AppAppBar({
    super.key,
    required this.title,
    this.isGradientTitle = false,
    this.leading,
    this.actions,
    this.centerTitle = false,
    this.elevation,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Widget titleWidget;
    if (title is String) {
      if (isGradientTitle) {
        titleWidget = ShaderMask(
          shaderCallback: (bounds) => (isDark ? AppColors.primaryGradientDark : AppColors.primaryGradient).createShader(bounds),
          child: AppText(title as String, type: AppTextType.h1, color: Colors.white, fontWeight: FontWeight.bold),
        );
      } else {
        titleWidget = AppText(title as String, type: AppTextType.h2, fontWeight: FontWeight.bold);
      }
    } else if (title is Widget) {
      titleWidget = title as Widget;
    } else {
      titleWidget = const SizedBox.shrink();
    }

    return AppBar(title: titleWidget, leading: leading, actions: actions, centerTitle: centerTitle, elevation: elevation, backgroundColor: backgroundColor);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
