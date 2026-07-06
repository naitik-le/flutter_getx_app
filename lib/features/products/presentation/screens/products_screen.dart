import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/config/app_config.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/utils/size_config.dart';

import 'package:flutter_getx_app/core/widgets/app_bar.dart';
import 'package:flutter_getx_app/core/widgets/app_empty_state.dart';
import 'package:flutter_getx_app/core/widgets/app_error_state.dart';
import 'package:flutter_getx_app/core/widgets/app_loader.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:get/get.dart';
import '../controllers/products_controller.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/product_form_sheet.dart';

class ProductsScreen extends GetView<ProductsController> {
  const ProductsScreen({super.key});

  void _showFormSheet(BuildContext context, [dynamic product]) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductFormSheet(product: product),
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Get.dialog(
      AlertDialog(
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        title: const AppText('Delete Product', type: AppTextType.h3, fontWeight: FontWeight.bold),
        content: const AppText('Are you sure you want to delete this product? This action is simulated locally.', type: AppTextType.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: AppText('Cancel', type: AppTextType.label, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteProduct(id);
            },
            child: const AppText('Delete', type: AppTextType.label, color: AppColors.error, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppAppBar(
        title: AppConfig.appName,
        isGradientTitle: true,
        actions: SizeConfig.screenWidth >= 900
            ? null
            : [
                IconButton(
                  icon: Icon(Get.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                  onPressed: () {
                    Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
                  },
                ),
                SizedBox(width: AppConstants.spaceSr),
              ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final int crossAxisCount;
            final double childAspectRatio;

            if (width < 600) {
              crossAxisCount = 2;
              childAspectRatio = 0.65; // Adjust aspect ratio for product cards on mobile
            } else if (width < 1024) {
              crossAxisCount = 3;
              childAspectRatio = 0.8;
            } else {
              crossAxisCount = 4;
              childAspectRatio = 1.0;
            }

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceMr),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppConstants.spaceSr),
                  const AppText('Catalog', type: AppTextType.h2, fontWeight: FontWeight.w700),
                  SizedBox(height: AppConstants.spaceXSr),
                  AppText(
                    'Browse, create, update or delete products from the Fake Store catalog.',
                    type: AppTextType.bodySmall,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                  SizedBox(height: AppConstants.spaceMr),
                  Expanded(
                    child: controller.obx(
                      (state) => RefreshIndicator(
                        onRefresh: () => controller.fetchProducts(),
                        color: AppColors.primary,
                        child: GridView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: AppConstants.spaceMr,
                            mainAxisSpacing: AppConstants.spaceMr,
                            childAspectRatio: childAspectRatio,
                          ),
                          padding: EdgeInsets.only(bottom: AppConstants.spaceMr),
                          itemCount: state?.length ?? 0,
                          itemBuilder: (context, index) {
                            final product = state![index];
                            return ProductCardWidget(
                              product: product,
                              onEdit: () => _showFormSheet(context, product),
                              onDelete: () {
                                if (product.id != null) {
                                  _confirmDelete(context, product.id!);
                                }
                              },
                            );
                          },
                        ),
                      ),
                      onLoading: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: AppConstants.spaceMr,
                          mainAxisSpacing: AppConstants.spaceMr,
                          childAspectRatio: childAspectRatio,
                        ),
                        itemCount: SizeConfig.isMobile ? 6 : 12,
                        itemBuilder: (context, index) => AppSkeleton(width: double.infinity, height: double.infinity, borderRadius: AppConstants.radiusLr),
                      ),
                      onEmpty: const AppEmptyState(title: 'No products found.', icon: Icons.inventory_2_outlined),
                      onError: (error) => AppErrorState(title: 'Failed to load data', error: error, onRetry: () => controller.fetchProducts()),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormSheet(context),
        backgroundColor: isDark ? AppColors.primaryDarkTheme : AppColors.primary,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50.r)),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
