import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {
  static final Uri _smartphonesUri =
      Uri.parse('https://dummyjson.com/products/category/smartphones');
  static final Uri _laptopsUri =
      Uri.parse('https://dummyjson.com/products/category/laptops');

  // Fetches technology products by combining smartphones and laptops.
  Future<List<Product>> fetchProducts() async {
    try {
      final responses = await Future.wait([
        http.get(_smartphonesUri).timeout(const Duration(seconds: 15)),
        http.get(_laptopsUri).timeout(const Duration(seconds: 15)),
      ]);

      final smartphonesResponse = responses[0];
      final laptopsResponse = responses[1];

      if (smartphonesResponse.statusCode != 200) {
        throw Exception(
          'Smartphones API returned error code: ${smartphonesResponse.statusCode}',
        );
      }

      if (laptopsResponse.statusCode != 200) {
        throw Exception(
          'Laptops API returned error code: ${laptopsResponse.statusCode}',
        );
      }

      final smartphones = _parseProductsFromResponse(smartphonesResponse.body);
      final laptops = _parseProductsFromResponse(laptopsResponse.body);

      return [...smartphones, ...laptops];
    } catch (e) {
      throw Exception('Failed to load technology products: $e');
    }
  }

  // Parses `products` array from a category response body.
  List<Product> _parseProductsFromResponse(String body) {
    final Map<String, dynamic> data = jsonDecode(body) as Map<String, dynamic>;
    final List<dynamic> productsJson = data['products'] as List<dynamic>? ?? [];

    return productsJson
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
