import 'package:flutter_getx_app/core/network/api_endpoints.dart';
import 'package:flutter_getx_app/core/network/dio_client.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_app/features/products/presentation/controllers/products_controller.dart';
import 'package:flutter_getx_app/features/products/data/models/product_model.dart';
import '../../data/models/cart_model.dart';

class CartController extends GetxController with StateMixin<List<CartItemModel>> {
  final DioClient _dioClient;
  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;

  CartController(this._dioClient);

  @override
  void onInit() {
    super.onInit();
    fetchCart();
  }

  Future<void> fetchCart() async {
    change(null, status: RxStatus.loading());
    final result = await _dioClient.get(ApiEndpoints.carts);
    result.when(
      onSuccess: (data) {
        if (data is List && data.isNotEmpty) {
          // Fetch first cart returned for user 1
          final cartData = CartModel.fromJson(data[0] as Map<String, dynamic>);
          cartItems.assignAll(cartData.products);
          change(cartItems, status: RxStatus.success());
        } else if (data is List && data.isEmpty) {
          change(cartItems, status: RxStatus.success());
        } else {
          change(null, status: RxStatus.error('Unexpected response format'));
        }
      },
      onFailure: (failure) {
        change(null, status: RxStatus.error(failure.message));
      },
    );
  }

  ProductModel? getProductDetails(int productId) {
    try {
      final productsController = Get.find<ProductsController>();
      return productsController.products.firstWhereOrNull((element) => element.id == productId);
    } catch (_) {
      return null;
    }
  }

  void addToCart(int productId, {int quantity = 1}) {
    final index = cartItems.indexWhere((e) => e.productId == productId);
    if (index != -1) {
      cartItems[index] = CartItemModel(productId: productId, quantity: cartItems[index].quantity + quantity);
    } else {
      cartItems.add(CartItemModel(productId: productId, quantity: quantity));
    }
    change(cartItems, status: RxStatus.success());
    Get.snackbar('Success', 'Item added to cart');
  }

  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }
    final index = cartItems.indexWhere((e) => e.productId == productId);
    if (index != -1) {
      cartItems[index] = CartItemModel(productId: productId, quantity: quantity);
      change(cartItems, status: RxStatus.success());
    }
  }

  void removeFromCart(int productId) {
    cartItems.removeWhere((e) => e.productId == productId);
    if (cartItems.isEmpty) {
      change(cartItems, status: RxStatus.empty());
    } else {
      change(cartItems, status: RxStatus.success());
    }
    Get.snackbar('Cart', 'Item removed from cart');
  }

  double get totalPrice {
    double total = 0.0;
    for (var item in cartItems) {
      final product = getProductDetails(item.productId);
      if (product != null) {
        total += product.price * item.quantity;
      }
    }
    return total;
  }
}
