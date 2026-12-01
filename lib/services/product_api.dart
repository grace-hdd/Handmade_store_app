import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

/// Loads products from the internet.
class ProductApi {
  final http.Client client;

  ProductApi({http.Client? client}) : client = client ?? http.Client();

  Future<List<Product>> fetchProducts() async {
    final response =
        await client.get(Uri.parse('https://raw.githubusercontent.com/grace-hdd/Handmade_store_app/main/products.json'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load products (${response.statusCode})');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['products'] as List<dynamic>;
    return list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
