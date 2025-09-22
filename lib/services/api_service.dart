import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/cart.dart';

class ApiService {
  static const _base = 'https://dummyjson.com';

  Future<List<Product>> fetchProducts() async {
    final res = await http.get(Uri.parse('$_base/products'));
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final products = data['products'] as List; 
      return products.map((p) => Product.fromJson(p)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<List<Cart>> fetchCarts() async {
    final res = await http.get(Uri.parse('$_base/carts'));
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final carts = data['carts'] as List;
      return carts.map((c) => Cart.fromJson(c)).toList();
    } else {
      throw Exception('Failed to load carts');
    }
  }
}
