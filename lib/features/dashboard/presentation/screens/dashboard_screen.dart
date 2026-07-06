import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/extensions/size_extensions.dart';
import 'package:flutter_getx_app/core/utils/size_config.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../../products/presentation/screens/products_screen.dart';
import '../../../cart/presentation/screens/cart_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final activeColor = isDark ? AppColors.primaryDarkTheme : AppColors.primary;
    final inactiveColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final bgColor = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    if (SizeConfig.isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            _buildSidebar(context, isDark),
            const VerticalDivider(width: 1, thickness: 1),
            Expanded(
              child: Obx(() => IndexedStack(index: controller.currentIndex.value, children: const [ProductsScreen(), CartScreen(), ProfileScreen()])),
            ),
          ],
        ),
      );
    }

    return Obx(
      () => Scaffold(
        body: IndexedStack(index: controller.currentIndex.value, children: const [ProductsScreen(), CartScreen(), ProfileScreen()]),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: (isDark ? AppColors.bgDark : AppColors.textSecondaryLight).withValues(alpha: isDark ? 0.2 : 0.1),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changeTabIndex,
            backgroundColor: bgColor,
            selectedItemColor: activeColor,
            unselectedItemColor: inactiveColor,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.sp),
            unselectedLabelStyle: TextStyle(fontSize: 12.sp),
            iconSize: 24.r,
            // Responsive icon size
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag_outlined, size: 24.r),
                activeIcon: Icon(Icons.shopping_bag, size: 24.r),
                label: 'Products',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined, size: 24.r),
                activeIcon: Icon(Icons.shopping_cart, size: 24.r),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline, size: 24.r),
                activeIcon: Icon(Icons.person, size: 24.r),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, bool isDark) {
    final activeColor = isDark ? AppColors.primaryDarkTheme : AppColors.primary;
    final inactiveColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final sidebarBgColor = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    return Container(
      width: SizeConfig.screenWidth / 4.5 /*80.w*/,
      color: sidebarBgColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header / App Logo
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceLr, vertical: AppConstants.spaceXLr),
            child: Row(
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => (isDark ? AppColors.primaryGradientDark : AppColors.primaryGradient).createShader(bounds),
                  child: const AppText('FakeStore', type: AppTextType.h1, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1),
          SizedBox(height: AppConstants.spaceMr),
          // Navigation Items
          Expanded(
            child: Obx(() {
              return ListView(
                padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceSMr),
                children: [
                  _buildSidebarItem(
                    icon: Icons.shopping_bag_outlined,
                    activeIcon: Icons.shopping_bag,
                    label: 'Products',
                    isSelected: controller.currentIndex.value == 0,
                    onTap: () => controller.changeTabIndex(0),
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
                  ),
                  SizedBox(height: AppConstants.spaceSr),
                  _buildSidebarItem(
                    icon: Icons.shopping_cart_outlined,
                    activeIcon: Icons.shopping_cart,
                    label: 'Cart',
                    isSelected: controller.currentIndex.value == 1,
                    onTap: () => controller.changeTabIndex(1),
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
                  ),
                  SizedBox(height: AppConstants.spaceSr),
                  _buildSidebarItem(
                    icon: Icons.person_outline,
                    activeIcon: Icons.person,
                    label: 'Profile',
                    isSelected: controller.currentIndex.value == 2,
                    onTap: () => controller.changeTabIndex(2),
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
                  ),
                ],
              );
            }),
          ),
          // Footer with theme toggle
          const Divider(height: 1, thickness: 1),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppConstants.spaceMr, vertical: AppConstants.spaceMr),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const AppText('Theme Mode', type: AppTextType.bodyMedium, fontWeight: FontWeight.w500),
                IconButton(
                  icon: Icon(Get.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                  onPressed: () {
                    Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? activeColor.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(AppConstants.radiusMr),
      ),
      child: ListTile(
        leading: Icon(isSelected ? activeIcon : icon, color: isSelected ? activeColor : inactiveColor),
        title: AppText(
          label,
          type: AppTextType.bodyMedium,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? activeColor : inactiveColor,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.radiusMr)),
        onTap: onTap,
      ),
    );
  }
}
