import 'package:get/get.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/products/presentation/bindings/product_details_binding.dart';
import '../../features/products/presentation/screens/product_details_screen.dart';
import '../di/dashboard_binding.dart';
import 'route_names.dart';

class AppRouter {
  AppRouter._();

  static final List<GetPage> routes = [
    GetPage(
      name: RouteNames.initial,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: '${RouteNames.productDetails}/:id',
      page: () => const ProductDetailsScreen(),
      binding: ProductDetailsBinding(),
    ),
  ];
}
