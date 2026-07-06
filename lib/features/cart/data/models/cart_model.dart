class CartItemModel {
  final int productId;
  int quantity;

  CartItemModel({
    required this.productId,
    required this.quantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: json['productId'] as int? ?? 0,
      quantity: json['quantity'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'quantity': quantity,
    };
  }
}

class CartModel {
  final int id;
  final int userId;
  final String date;
  final List<CartItemModel> products;

  CartModel({
    required this.id,
    required this.userId,
    required this.date,
    required this.products,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> productsJson = json['products'] as List? ?? [];
    final products = productsJson.map((e) => CartItemModel.fromJson(e as Map<String, dynamic>)).toList();
    return CartModel(
      id: json['id'] as int? ?? 0,
      userId: json['userId'] as int? ?? 0,
      date: json['date'] as String? ?? '',
      products: products,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'date': date,
      'products': products.map((e) => e.toJson()).toList(),
    };
  }
}
