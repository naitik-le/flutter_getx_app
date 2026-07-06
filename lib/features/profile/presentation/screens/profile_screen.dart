import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/widgets/app_bar.dart';
import 'package:flutter_getx_app/core/widgets/app_button.dart';
import 'package:flutter_getx_app/core/widgets/app_container.dart';
import 'package:flutter_getx_app/core/widgets/app_empty_state.dart';
import 'package:flutter_getx_app/core/widgets/app_error_state.dart';
import 'package:flutter_getx_app/core/widgets/app_loader.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: const AppAppBar(title: 'Profile'),
      body: SafeArea(
        child: controller.obx(
          (user) {
            if (user == null) {
              return const AppEmptyState(title: 'No profile data found.', icon: Icons.person_off_outlined);
            }

            final initials =
                '${user.name.firstname.isNotEmpty ? user.name.firstname.substring(0, 1) : ""}${user.name.lastname.isNotEmpty ? user.name.lastname.substring(0, 1) : ""}'
                    .toUpperCase();

            return SingleChildScrollView(
              padding: EdgeInsets.all(AppConstants.spaceLr),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 600),
                  padding: EdgeInsets.only(top: AppConstants.spaceLr),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Header Section / Avatar & Name
                      Container(
                        width: 100.r,
                        height: 100.r,
                        decoration: BoxDecoration(
                          gradient: isDark ? AppColors.primaryGradientDark : AppColors.primaryGradient,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? AppColors.primaryDarkTheme : AppColors.primary).withValues(alpha: 0.3),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            initials,
                            style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ),
                      SizedBox(height: AppConstants.spaceLr),
                      AppText(user.name.fullName, type: AppTextType.h2, fontWeight: FontWeight.bold),
                      SizedBox(height: AppConstants.spaceXSr),
                      AppText('@${user.username}', type: AppTextType.bodyMedium, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                      SizedBox(height: AppConstants.spaceLr),

                      // Info Details Section
                      AppContainer(
                        padding: EdgeInsets.all(AppConstants.spaceMr),
                        child: Column(
                          children: [
                            _buildInfoTile(icon: Icons.email_outlined, label: 'Email Address', value: user.email, isDark: isDark),
                            _buildDivider(isDark),
                            _buildInfoTile(icon: Icons.phone_outlined, label: 'Phone Number', value: user.phone, isDark: isDark),
                            _buildDivider(isDark),
                            _buildInfoTile(icon: Icons.home_outlined, label: 'Street Address', value: user.address.fullAddress, isDark: isDark),
                          ],
                        ),
                      ),
                      SizedBox(height: AppConstants.spaceLr),

                      // Action buttons
                      AppButton(
                        text: 'Edit Profile',
                        onPressed: () {
                          Get.snackbar(
                            'Edit Profile',
                            'Profile editing is not available in the demo mode.',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
                            colorText: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
          onLoading: const AppLoader(),
          onError: (error) => AppErrorState(title: 'Failed to load profile', error: error, onRetry: () => controller.fetchProfile()),
        ),
      ),
    );
  }

  Widget _buildInfoTile({required IconData icon, required String label, required String value, required bool isDark}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppConstants.spaceSr),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(AppConstants.spaceSr),
            decoration: BoxDecoration(
              color: (isDark ? AppColors.primaryDarkTheme : AppColors.primary).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppConstants.radiusSr),
            ),
            child: Icon(icon, size: 20.r, color: isDark ? AppColors.primaryDarkTheme : AppColors.primary),
          ),
          SizedBox(width: AppConstants.spaceMr),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(label, type: AppTextType.bodySmall, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                SizedBox(height: AppConstants.spaceXSr),
                AppText(value, type: AppTextType.bodyLarge, fontWeight: FontWeight.w600),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(height: 1, thickness: 1, color: isDark ? AppColors.borderDark : AppColors.borderLight);
  }
}
