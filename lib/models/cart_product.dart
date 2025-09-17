class CartProduct {
  final int id;
  final String title;
  final double price;
  final int quantity;
  final double total;
  final double discountPercentage;
  final double discountedTotal;
  final String thumbnail;

  CartProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
    required this.total,
    required this.discountPercentage,
    required this.discountedTotal,
    required this.thumbnail,
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) => CartProduct(
        id: (json['id'] ?? 0).toInt(),
        title: json['title'] ?? '',
        price: (json['price'] ?? 0).toDouble(),
        quantity: (json['quantity'] ?? 0).toInt(),
        total: (json['total'] ?? 0).toDouble(),
        discountPercentage: (json['discountPercentage'] ?? 0).toDouble(),
        discountedTotal: (json['discountedTotal'] ?? 0).toDouble(),
        thumbnail: json['thumbnail'] ?? '',
      );
}
