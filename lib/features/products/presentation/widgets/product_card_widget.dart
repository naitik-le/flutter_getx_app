import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/router/route_names.dart';
import 'package:flutter_getx_app/core/widgets/app_container.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:get/get.dart';
import '../../data/models/product_model.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ProductCardWidget({super.key, required this.product, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        if (product.id != null) {
          Get.toNamed('${RouteNames.productDetails}/${product.id}', arguments: product);
        }
      },
      child: AppContainer(
        padding: EdgeInsets.zero,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Product Image Header
                Expanded(
                  flex: 5,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(AppConstants.radiusLr)),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Padding(
                      padding: EdgeInsets.all(AppConstants.spaceSr),
                      child: Hero(
                        tag: 'product-image-${product.id}',
                        child: CachedNetworkImage(
                          imageUrl: product.image,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Center(
                            child: SizedBox(
                              width: 24.h,
                              height: 24.h,
                              child: CircularProgressIndicator(strokeWidth: 2, color: isDark ? AppColors.primaryDarkTheme : AppColors.primary),
                            ),
                          ),
                          errorWidget: (context, url, error) => Icon(Icons.image_not_supported_outlined, size: 40.sp, color: AppColors.textSecondaryLight),
                        ),
                      ),
                    ),
                  ),
                ),
                // Divider/Border
                Container(height: 1.0, color: isDark ? AppColors.borderDark : AppColors.borderLight),
                // Details
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: EdgeInsets.all(AppConstants.spaceSr),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Category
                            AppText(
                              product.category.toUpperCase(),
                              type: AppTextType.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              color: isDark ? AppColors.primaryDarkTheme : AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(height: AppConstants.spaceXSr),
                            // Title
                            AppText(product.title, type: AppTextType.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis, fontWeight: FontWeight.bold),
                          ],
                        ),
                        // Price
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText('\$${product.price.toStringAsFixed(2)}', type: AppTextType.h3, fontWeight: FontWeight.bold),
                            Row(
                              children: [
                                if (onEdit != null)
                                  GestureDetector(
                                    onTap: onEdit,
                                    child: Icon(Icons.edit_outlined, size: 18.r, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                                  ),
                                if (onEdit != null && onDelete != null) SizedBox(width: AppConstants.spaceSr),
                                if (onDelete != null)
                                  GestureDetector(
                                    onTap: onDelete,
                                    child: Icon(Icons.delete_outline_rounded, size: 18.r, color: AppColors.error),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
