import 'package:flutter_getx_app/core/network/dio_client.dart';
import 'package:get/get.dart';
import '../controllers/product_details_controller.dart';

class ProductDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductDetailsController>(
      () => ProductDetailsController(Get.find<DioClient>()),
    );
  }
}
