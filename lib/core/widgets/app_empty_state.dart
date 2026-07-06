import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';

class AppEmptyState extends StatelessWidget {
  final String title;
  final String? description;
  final IconData icon;
  final String? image;
  final Widget? actionButton;

  const AppEmptyState({super.key, required this.title, this.description, this.image, this.icon = Icons.inventory_2_outlined, this.actionButton});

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
              image != null && image?.isNotEmpty == true
                  ? ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 200.r, maxHeight: 200.r),
                      child: Image.asset(image!, fit: BoxFit.contain),
                    )
                  : Container(
                      padding: EdgeInsets.all(AppConstants.spaceMr),
                      decoration: BoxDecoration(
                        color: (isDark ? AppColors.primaryDarkTheme : AppColors.primary).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 48.r, color: isDark ? AppColors.primaryDarkTheme : AppColors.primary),
                    ),
              SizedBox(height: AppConstants.spaceLr),
              AppText(title, type: AppTextType.h2, fontWeight: FontWeight.bold, textAlign: TextAlign.center),
              if (description != null) ...[
                SizedBox(height: AppConstants.spaceSr),
                AppText(
                  description!,
                  type: AppTextType.bodyMedium,
                  textAlign: TextAlign.center,
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
              ],
              if (actionButton != null) ...[SizedBox(height: AppConstants.spaceLr), actionButton!],
            ],
          ),
        ),
      ),
    );
  }
}
