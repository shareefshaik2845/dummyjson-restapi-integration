import 'cart_product.dart';

class Cart {
  final int id;
  final List<CartProduct> products;

  Cart({required this.id, required this.products});

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
        id: (json['id'] ?? 0).toInt(),
        products: (json['products'] as List<dynamic>?)?.map((e) => CartProduct.fromJson(e)).toList() ?? [],
      );
}
