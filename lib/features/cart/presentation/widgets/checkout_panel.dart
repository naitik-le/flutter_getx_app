import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/utils/size_config.dart';
import 'package:flutter_getx_app/core/widgets/app_container.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:flutter_getx_app/features/cart/presentation/controllers/cart_controller.dart';
import 'package:flutter_getx_app/features/cart/presentation/widgets/summary_row.dart';
import 'package:get/get.dart';

import 'checkout_button.dart';

class CheckoutPanel extends GetView<CartController> {
  final bool isDark;
  final bool addTopRadius;

  const CheckoutPanel({required this.isDark, this.addTopRadius = false});

  @override
  Widget build(BuildContext context) {
    final isDesktop = SizeConfig.isDesktop;

    // Desktop: card-style panel
    if (isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText('Order Summary', type: AppTextType.h3, fontWeight: FontWeight.bold),
          SizedBox(height: AppConstants.spaceMr),

          // Summary card
          AppContainer(
            child: Column(
              children: [
                SummaryRow(label: 'Subtotal', isDark: isDark),
                Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight, height: AppConstants.spaceLr),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppText('Total', type: AppTextType.bodyLarge, fontWeight: FontWeight.bold),
                    Obx(
                      () => AppText(
                        '\$${controller.totalPrice.toStringAsFixed(2)}',
                        type: AppTextType.h2,
                        color: isDark ? AppColors.primaryDarkTheme : AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: AppConstants.spaceMr),
          CheckoutButton(isDark: isDark),
        ],
      );
    }

    // Mobile/Tablet: bottom panel
    return Container(
      padding: EdgeInsets.all(AppConstants.spaceMr),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: addTopRadius ? BorderRadius.vertical(top: Radius.circular(AppConstants.radiusXLr)) : BorderRadius.zero,
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : Colors.grey).withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AppText('Total Price:', type: AppTextType.bodyLarge, fontWeight: FontWeight.bold),
              Obx(
                () => AppText(
                  '\$${controller.totalPrice.toStringAsFixed(2)}',
                  type: AppTextType.h2,
                  color: isDark ? AppColors.primaryDarkTheme : AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: AppConstants.spaceMr),
          CheckoutButton(isDark: isDark),
        ],
      ),
    );
  }
}
