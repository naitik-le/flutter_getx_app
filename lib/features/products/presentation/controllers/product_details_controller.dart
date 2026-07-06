import 'package:flutter_getx_app/core/network/api_endpoints.dart';
import 'package:flutter_getx_app/core/network/dio_client.dart';
import 'package:get/get.dart';
import '../../data/models/product_model.dart';

class ProductDetailsController extends GetxController with StateMixin<ProductModel> {
  final DioClient _dioClient;
  late final int productId;

  ProductDetailsController(this._dioClient) {
    final String? idStr = Get.parameters['id'];
    productId = int.tryParse(idStr ?? '') ?? 0;

    // Check if initial product data was passed as an argument to enable instant Hero animation
    if (Get.arguments is ProductModel) {
      final initialProduct = Get.arguments as ProductModel;
      change(initialProduct, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchProductDetails();
  }

  Future<void> fetchProductDetails() async {
    if (productId <= 0) {
      change(null, status: RxStatus.error('Invalid product ID'));
      return;
    }

    final hasInitialData = state != null;
    if (!hasInitialData) {
      change(null, status: RxStatus.loading());
    }

    final result = await _dioClient.get('${ApiEndpoints.products}/$productId');
    result.when(
      onSuccess: (data) {
        if (data != null && data is Map<String, dynamic>) {
          final product = ProductModel.fromJson(data);
          change(product, status: RxStatus.success());
        } else {
          if (!hasInitialData) {
            change(null, status: RxStatus.error('Invalid product details received'));
          }
        }
      },
      onFailure: (failure) {
        if (!hasInitialData) {
          change(null, status: RxStatus.error(failure.message));
        } else {
          // Quietly log or alert if background sync fails
          Get.snackbar('Sync Error', 'Failed to refresh product details: ${failure.message}');
        }
      },
    );
  }
}
