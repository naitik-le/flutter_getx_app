import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/constants/app_images.dart';
import 'package:flutter_getx_app/core/utils/size_config.dart';
import 'package:flutter_getx_app/core/widgets/app_bar.dart';
import 'package:flutter_getx_app/core/widgets/app_empty_state.dart';
import 'package:flutter_getx_app/core/widgets/app_error_state.dart';
import 'package:flutter_getx_app/core/widgets/app_loader.dart';
import 'package:flutter_getx_app/features/cart/presentation/widgets/cart_item_list.dart';
import 'package:flutter_getx_app/features/cart/presentation/widgets/checkout_panel.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartScreen extends GetView<CartController> {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = SizeConfig.isDesktop;

    return Scaffold(
      appBar: const AppAppBar(title: 'My Cart'),
      body: SafeArea(
        child: controller.obx(
          (state) {
            if (state == null || state.isEmpty) {
              return const AppEmptyState(title: 'Your cart is empty.', icon: Icons.shopping_cart_outlined);
            }

            // Desktop/Web: two-column layout
            if (isDesktop) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left: product list
                  Expanded(flex: 5, child: CartItemList(isDark: isDark)),

                  // Divider
                  VerticalDivider(width: 1, thickness: 1, endIndent: AppConstants.spaceXLr, color: isDark ? AppColors.borderDark : AppColors.borderLight),

                  // Right: checkout panel — sticky sidebar
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: EdgeInsets.all(AppConstants.spaceLr),
                      child: CheckoutPanel(isDark: isDark),
                    ),
                  ),
                ],
              );
            }

            // Mobile/Tablet: stacked layout
            return Column(
              children: [
                Expanded(child: CartItemList(isDark: isDark)),
                CheckoutPanel(isDark: isDark, addTopRadius: true),
              ],
            );
          },
          onLoading: const AppLoader(),
          onEmpty: AppEmptyState(title: 'Your cart is empty.', image: AppImages.emptyCart),
          onError: (error) => AppErrorState(
            title: 'Failed to load cart',
            error: error ?? 'Unexpected error occurred',
            onRetry: () => controller.fetchCart(),
            retryText: 'Retry',
          ),
        ),
      ),
    );
  }
}
