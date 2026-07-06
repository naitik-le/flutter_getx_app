import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/utils/size_config.dart';
import 'package:flutter_getx_app/core/widgets/app_button.dart';
import 'package:flutter_getx_app/core/widgets/app_container.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:flutter_getx_app/features/cart/presentation/controllers/cart_controller.dart';
import 'package:get/get.dart';

class CartItemList extends GetView<CartController> {
  final bool isDark;

  const CartItemList({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final state = controller.cartItems;
      return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceMr, vertical: AppConstants.spaceSr),
        itemCount: state.length,
        itemBuilder: (context, index) {
          final item = state[index];
          final product = controller.getProductDetails(item.productId);

          if (product == null) {
            return Padding(
              padding: EdgeInsets.only(bottom: AppConstants.spaceMr),
              child: AppContainer(
                child: Row(
                  children: [
                    const Icon(Icons.inventory_2_outlined),
                    SizedBox(width: AppConstants.spaceMr),
                    const AppText('Loading item details...', type: AppTextType.bodyMedium),
                  ],
                ),
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.only(bottom: AppConstants.spaceMr),
            child: AppContainer(
              padding: EdgeInsets.all(AppConstants.spaceSr),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  Container(
                    width: 80.h,
                    height: 80.h,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppConstants.radiusSr)),
                    clipBehavior: Clip.antiAlias,
                    child: Padding(
                      padding: EdgeInsets.all(AppConstants.spaceXS),
                      child: CachedNetworkImage(
                        imageUrl: product.image,
                        fit: BoxFit.contain,
                        placeholder: (context, url) => Center(
                          child: SizedBox(
                            width: 20.r,
                            height: 20.r,
                            child: CircularProgressIndicator(strokeWidth: 2, color: isDark ? AppColors.primaryDarkTheme : AppColors.primary),
                          ),
                        ),
                        errorWidget: (context, url, error) => Icon(Icons.broken_image, size: 30.r, color: AppColors.textSecondaryLight),
                      ),
                    ),
                  ),
                  SizedBox(width: AppConstants.spaceMr),
                  // Info details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title + remove
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: AppText(
                                product.title,
                                type: AppTextType.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => controller.removeFromCart(item.productId),
                              child: Icon(Icons.close_rounded, size: 20.r, color: AppColors.error),
                            ),
                          ],
                        ),
                        SizedBox(height: AppConstants.spaceXSr),

                        // Category
                        AppText(
                          product.category.toUpperCase(),
                          type: AppTextType.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                        SizedBox(height: AppConstants.spaceSr),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Price
                            Flexible(
                              child: AppText('\$${(product.price * item.quantity).toStringAsFixed(2)}', type: AppTextType.h3, fontWeight: FontWeight.bold),
                            ),
                            // Counter
                            Flexible(
                              child: SizedBox(
                                width: SizeConfig.isMobile ? 120.w : 180,
                                child: CounterWidget(
                                  value: item.quantity,
                                  isFullWidth: true,
                                  onIncrement: () => controller.updateQuantity(item.productId, item.quantity + 1),
                                  onDecrement: () => controller.updateQuantity(item.productId, item.quantity - 1),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
