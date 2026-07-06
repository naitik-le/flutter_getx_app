import 'package:flutter_getx_app/core/network/api_endpoints.dart';
import 'package:flutter_getx_app/core/network/dio_client.dart';
import 'package:get/get.dart';
import '../../data/models/product_model.dart';

class ProductsController extends GetxController with StateMixin<List<ProductModel>> {
  final DioClient _dioClient;
  final RxList<ProductModel> products = <ProductModel>[].obs;

  ProductsController(this._dioClient);

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    change(null, status: RxStatus.loading());
    final result = await _dioClient.get(ApiEndpoints.products);
    result.when(
      onSuccess: (data) {
        if (data is List) {
          final list = data.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();
          products.assignAll(list);
          change(products, status: RxStatus.success());
        } else {
          change(null, status: RxStatus.error('Unexpected response format'));
        }
      },
      onFailure: (failure) {
        change(null, status: RxStatus.error(failure.message));
      },
    );
  }

  Future<void> addProduct(ProductModel product) async {
    final result = await _dioClient.post(
      ApiEndpoints.products,
      data: product.toJson(),
    );
    result.when(
      onSuccess: (data) {
        final returnedProduct = ProductModel.fromJson(data as Map<String, dynamic>);
        
        // Simulate real ID generation if API returns same ID (FakeStoreAPI always returns ID 21)
        final int newId = products.isNotEmpty ? (products.map((e) => e.id ?? 0).reduce((a, b) => a > b ? a : b) + 1) : 21;
        final finalProduct = returnedProduct.copyWith(id: newId);

        products.insert(0, finalProduct);
        change(products, status: RxStatus.success());
        Get.back(); // close form sheet
        Get.snackbar('Success', 'Product added successfully');
      },
      onFailure: (failure) {
        Get.snackbar('Error', 'Failed to add product: ${failure.message}');
      },
    );
  }

  Future<void> updateProduct(ProductModel product) async {
    if (product.id == null) return;
    final result = await _dioClient.put(
      '${ApiEndpoints.products}/${product.id}',
      data: product.toJson(),
    );
    result.when(
      onSuccess: (_) {
        final index = products.indexWhere((element) => element.id == product.id);
        if (index != -1) {
          products[index] = product;
          change(products, status: RxStatus.success());
        }
        Get.back(); // close form sheet
        Get.snackbar('Success', 'Product updated successfully');
      },
      onFailure: (failure) {
        Get.snackbar('Error', 'Failed to update product: ${failure.message}');
      },
    );
  }

  Future<void> deleteProduct(int id) async {
    final result = await _dioClient.delete('${ApiEndpoints.products}/$id');
    result.when(
      onSuccess: (_) {
        products.removeWhere((element) => element.id == id);
        change(products, status: RxStatus.success());
        Get.snackbar('Success', 'Product deleted successfully');
      },
      onFailure: (failure) {
        Get.snackbar('Error', 'Failed to delete product: ${failure.message}');
      },
    );
  }
}
