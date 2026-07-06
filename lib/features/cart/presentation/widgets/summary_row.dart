import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:flutter_getx_app/features/cart/presentation/controllers/cart_controller.dart';
import 'package:get/get.dart';

class SummaryRow extends GetView<CartController> {
  final String label;
  final bool isDark;

  const SummaryRow({required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(label, type: AppTextType.bodyMedium, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
        Obx(() => AppText('\$${controller.totalPrice.toStringAsFixed(2)}', type: AppTextType.bodyMedium, fontWeight: FontWeight.w500)),
      ],
    );
  }
}