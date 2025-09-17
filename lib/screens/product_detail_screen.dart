import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (product.images.isNotEmpty)
              Image.network(product.images.first, height: 200, fit: BoxFit.cover),
            SizedBox(height: 12),
            Text(product.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("\$${product.price}", style: TextStyle(fontSize: 18, color: Colors.green)),
            SizedBox(height: 12),
            Text(product.description),
          ],
        ),
      ),
    );
  }
}
