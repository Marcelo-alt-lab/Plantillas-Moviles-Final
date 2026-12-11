import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product.dart';

class Service {
  static String URL_BASE = "https://dummyjson.com/products";

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(URL_BASE));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List list = decoded['products'] ?? [];
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception("Error en conexion (${response.statusCode})");
  }
}
