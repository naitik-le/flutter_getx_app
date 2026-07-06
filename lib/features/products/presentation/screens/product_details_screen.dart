import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/utils/size_config.dart';
import 'package:flutter_getx_app/core/widgets/app_bar.dart';
import 'package:flutter_getx_app/core/widgets/app_button.dart';
import 'package:flutter_getx_app/core/widgets/app_container.dart';
import 'package:flutter_getx_app/core/widgets/app_error_state.dart';
import 'package:flutter_getx_app/core/widgets/app_loader.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:flutter_getx_app/features/cart/presentation/controllers/cart_controller.dart';
import 'package:get/get.dart';
import '../controllers/product_details_controller.dart';

class ProductDetailsScreen extends GetView<ProductDetailsController> {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cartController = Get.find<CartController>();

    return Scaffold(
      appBar: const AppAppBar(title: 'Product Details', centerTitle: true),
      body: controller.obx(
        (product) {
          if (product == null) {
            return const Center(child: AppText('No product data found.'));
          }

          final ratingVal = product.rating?.rate ?? 0.0;
          final ratingCount = product.rating?.count ?? 0;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.all(AppConstants.spaceLr),
                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 800),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Product Image Banner
                          AppContainer(
                            padding: EdgeInsets.all(AppConstants.spaceLr),
                            backgroundColor: Colors.white,
                            borderRadius: AppConstants.radiusXL,
                            child: Center(
                              child: Hero(
                                tag: 'product-image-${product.id}',
                                child: CachedNetworkImage(
                                  imageUrl: product.image,
                                  height: SizeConfig.isMobile ? 260.h : 360.h,
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => const AppLoader(),
                                  errorWidget: (context, url, error) =>
                                      Icon(Icons.image_not_supported_outlined, size: 80.sp, color: AppColors.textSecondaryLight),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: AppConstants.spaceLr),

                          // Category Badge
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceSMr, vertical: AppConstants.spaceXSr),
                            decoration: BoxDecoration(
                              color: (isDark ? AppColors.primaryDarkTheme : AppColors.primary).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(50.r),
                            ),
                            child: AppText(
                              product.category.toUpperCase(),
                              type: AppTextType.label,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppColors.primaryDarkTheme : AppColors.primary,
                            ),
                          ),
                          SizedBox(height: AppConstants.spaceSr),

                          // Product Title
                          AppText(product.title, type: AppTextType.h2, fontWeight: FontWeight.bold),
                          SizedBox(height: AppConstants.spaceSr),

                          // Rating and reviews
                          Row(
                            children: [
                              ...List.generate(5, (index) {
                                final isFullStar = index < ratingVal.floor();
                                final isHalfStar = !isFullStar && index < ratingVal;
                                return Icon(
                                  isFullStar ? Icons.star_rounded : (isHalfStar ? Icons.star_half_rounded : Icons.star_outline_rounded),
                                  color: Colors.amber,
                                  size: 22.r,
                                );
                              }),
                              SizedBox(width: AppConstants.spaceSr),
                              AppText(ratingVal.toStringAsFixed(1), type: AppTextType.bodyMedium, fontWeight: FontWeight.bold),
                              SizedBox(width: AppConstants.spaceSr),
                              AppText(
                                '($ratingCount reviews)',
                                type: AppTextType.bodySmall,
                                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                              ),
                            ],
                          ),
                          SizedBox(height: AppConstants.spaceMr),

                          // Price details
                          AppText(
                            '\$${product.price.toStringAsFixed(2)}',
                            type: AppTextType.display,
                            fontWeight: FontWeight.bold,
                            color: isDark ? AppColors.primaryDarkTheme : AppColors.primary,
                          ),
                          SizedBox(height: AppConstants.spaceMr),

                          // Divider
                          Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight, thickness: 1, height: 1),
                          SizedBox(height: AppConstants.spaceMr),

                          // Description Section
                          const AppText('Description', type: AppTextType.h3, fontWeight: FontWeight.bold),
                          SizedBox(height: AppConstants.spaceSr),
                          AppText(
                            product.description,
                            type: AppTextType.bodyMedium,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            height: 1.5,
                          ),
                          SizedBox(height: AppConstants.spaceXLr),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom sticky cart actions panel
              Obx(() {
                final cartItem = cartController.cartItems.firstWhereOrNull((e) => e.productId == product.id);
                final currentQty = cartItem?.quantity ?? 0;

                return Container(
                  padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceLr, vertical: AppConstants.spaceMr),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                    border: Border(top: BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight, width: 1.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Center(
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 800),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    'Total Price',
                                    type: AppTextType.bodySmall,
                                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                  ),
                                  SizedBox(height: AppConstants.spaceXSr),
                                  AppText(
                                    '\$${(product.price * (currentQty > 0 ? currentQty : 1)).toStringAsFixed(2)}',
                                    type: AppTextType.h2,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: AppConstants.spaceMr),
                            Expanded(
                              flex: 3,
                              child: currentQty > 0
                                  ? CounterWidget(
                                      value: currentQty,
                                      onIncrement: () => cartController.updateQuantity(product.id!, currentQty + 1),
                                      onDecrement: () => cartController.updateQuantity(product.id!, currentQty - 1),
                                      isFullWidth: true,
                                    )
                                  : AppButton(
                                      text: 'Add to Cart',
                                      icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 20),
                                      onPressed: () {
                                        if (product.id != null) {
                                          cartController.addToCart(product.id!);
                                        }
                                      },
                                      isFullWidth: true,
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
        onLoading: const Center(child: AppLoader(size: 40)),
        onError: (error) => Center(
          child: AppErrorState(title: 'Failed to load details', error: error ?? 'Unexpected error occurred', onRetry: () => controller.fetchProductDetails()),
        ),
      ),
    );
  }
}
