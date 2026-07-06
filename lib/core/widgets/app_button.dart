import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/enums/app_enums.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../constants/app_text_styles.dart';
import '../extensions/size_extensions.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final Widget? icon;
  final Gradient? gradient;
  final Color? backgroundColor;

  const AppButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
    this.gradient,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bool isEnabled = onPressed != null && !isLoading;

    final resolvedGradient = backgroundColor == null ? (gradient ?? (isDark ? AppColors.primaryGradientDark : AppColors.primaryGradient)) : null;

    Widget buttonContent = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 20.r,
            height: 20.r,
            child: CircularProgressIndicator(strokeWidth: 2, valueColor: const AlwaysStoppedAnimation<Color>(Colors.white)),
          ),
          SizedBox(width: 12.w),
        ] else if (icon != null) ...[
          icon!,
          SizedBox(width: AppConstants.spaceSr),
        ],
        Text(
          text,
          style: AppTextStyles.button.copyWith(color: AppColors.surfaceLight, fontSize: AppTextStyles.button.fontSize?.sp),
        ),
      ],
    );

    return Opacity(
      opacity: isEnabled ? 1.0 : 0.6,
      child: Container(
        width: isFullWidth ? double.infinity : null,
        height: 52.h,
        decoration: BoxDecoration(
          gradient: resolvedGradient,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusLr),
          boxShadow: isEnabled && backgroundColor == null
              ? [BoxShadow(color: (isDark ? AppColors.primaryDarkTheme : AppColors.primary).withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isEnabled ? onPressed : null,
            borderRadius: BorderRadius.circular(AppConstants.radiusLr),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceLr),
              child: Center(child: buttonContent),
            ),
          ),
        ),
      ),
    );
  }
}

// Counter Controller
class CounterWidget extends StatelessWidget {
  final int value;
  final bool isLoading;
  final bool isFullWidth;
  final Gradient? gradient;
  final Color? backgroundColor;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  const CounterWidget({
    super.key,
    required this.value,
    this.isLoading = false,
    this.isFullWidth = true,
    this.gradient,
    this.backgroundColor,
    this.onIncrement,
    this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bool canIncrement = onIncrement != null && !isLoading;
    final bool canDecrement = value > 1 && onDecrement != null && !isLoading;

    final resolvedGradient = backgroundColor == null ? (gradient ?? (isDark ? AppColors.primaryGradientDark : AppColors.primaryGradient)) : null;

    final shadowColor = isDark ? AppColors.primaryDarkTheme : AppColors.primary;

    return Container(
      width: isFullWidth ? double.infinity : null,
      decoration: BoxDecoration(
        gradient: resolvedGradient,
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusLr),
        boxShadow: backgroundColor == null ? [BoxShadow(color: shadowColor.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))] : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CounterButton(icon: Icons.remove, enabled: canDecrement, onTap: onDecrement, radius: AppConstants.radiusLr, side: Side.left),
            Flexible(
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 20.r,
                        height: 20.r,
                        child: const CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(AppColors.surfaceLight)),
                      )
                    : AppText('$value', type: AppTextType.h3, color: AppColors.surfaceLight),
              ),
            ),
            CounterButton(icon: Icons.add, enabled: canIncrement, onTap: onIncrement, radius: AppConstants.radiusLr, side: Side.right),
          ],
        ),
      ),
    );
  }
}

class CounterButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback? onTap;
  final double radius;
  final Side side;

  const CounterButton({super.key, required this.icon, required this.enabled, required this.onTap, required this.radius, required this.side});

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.horizontal(
      left: side == Side.left ? Radius.circular(radius) : Radius.zero,
      right: side == Side.right ? Radius.circular(radius) : Radius.zero,
    );

    return Opacity(
      opacity: enabled ? 1.0 : 0.4,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: borderRadius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceSMr, vertical: AppConstants.spaceSr),
          child: Icon(icon, color: AppColors.surfaceLight, size: 20.r),
        ),
      ),
    );
  }
}
