import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/widgets/app_button.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';

class AppErrorState extends StatelessWidget {
  final String title;
  final String? error;
  final IconData icon;
  final VoidCallback? onRetry;
  final String retryText;

  const AppErrorState({
    super.key,
    this.title = 'Failed to load data',
    this.error,
    this.icon = Icons.error_outline_rounded,
    this.onRetry,
    this.retryText = 'Try Again',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppConstants.spaceLr),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(AppConstants.spaceMr),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 48.r,
                  color: AppColors.error,
                ),
              ),
              SizedBox(height: AppConstants.spaceLr),
              AppText(
                title,
                type: AppTextType.h2,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppConstants.spaceSr),
              AppText(
                error ?? 'An unexpected error occurred.',
                type: AppTextType.bodyMedium,
                textAlign: TextAlign.center,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
              if (onRetry != null) ...[
                SizedBox(height: AppConstants.spaceLr),
                SizedBox(
                  width: 160.w,
                  child: AppButton(
                    text: retryText,
                    onPressed: onRetry!,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
