import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/widgets/app_button.dart';
import 'package:get/get.dart';

class CheckoutButton extends StatelessWidget {
  final bool isDark;

  const CheckoutButton({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: 'Checkout',
      onPressed: () {
        Get.snackbar(
          'Checkout',
          'Checkout simulation complete. Local cart processed successfully.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
          colorText: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          borderColor: AppColors.success.withValues(alpha: 0.3),
          borderWidth: 1.0,
          margin: EdgeInsets.all(AppConstants.spaceMr),
          borderRadius: AppConstants.radiusMr,
        );
      },
    );
  }
}
