import 'package:get/get.dart';
import '../network/dio_client.dart';
import '../../features/dashboard/presentation/controllers/dashboard_controller.dart';
import '../../features/products/presentation/controllers/products_controller.dart';
import '../../features/cart/presentation/controllers/cart_controller.dart';
import '../../features/profile/presentation/controllers/profile_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<ProductsController>(() => ProductsController(Get.find<DioClient>()));
    Get.lazyPut<CartController>(() => CartController(Get.find<DioClient>()));
    Get.lazyPut<ProfileController>(() => ProfileController(Get.find<DioClient>()));
  }
}
