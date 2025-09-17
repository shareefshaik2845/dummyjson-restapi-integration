import 'dimensions.dart';
import 'review.dart';
import 'meta.dart';

class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final String brand;
  final String sku;
  final int weight;
  final Dimensions? dimensions;
  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;
  final List<Review> reviews;
  final String returnPolicy;
  final int minimumOrderQuantity;
  final Meta? meta;
  final List<String> images;
  final String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    required this.brand,
    required this.sku,
    required this.weight,
    this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.reviews,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    this.meta,
    required this.images,
    required this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: (json['id'] ?? 0).toInt(),
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        category: json['category'] ?? '',
        price: (json['price'] ?? 0).toDouble(),
        discountPercentage: (json['discountPercentage'] ?? 0).toDouble(),
        rating: (json['rating'] ?? 0).toDouble(),
        stock: (json['stock'] ?? 0).toInt(),
        tags: (json['tags'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
        brand: json['brand'] ?? '',
        sku: json['sku'] ?? '',
        weight: (json['weight'] ?? 0).toInt(),
        dimensions: json['dimensions'] != null ? Dimensions.fromJson(json['dimensions']) : null,
        warrantyInformation: json['warrantyInformation'] ?? '',
        shippingInformation: json['shippingInformation'] ?? '',
        availabilityStatus: json['availabilityStatus'] ?? '',
        reviews: (json['reviews'] as List<dynamic>?)?.map((e) => Review.fromJson(e)).toList() ?? [],
        returnPolicy: json['returnPolicy'] ?? '',
        minimumOrderQuantity: (json['minimumOrderQuantity'] ?? 0).toInt(),
        meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
        images: (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
        thumbnail: json['thumbnail'] ?? '',
      );
}
