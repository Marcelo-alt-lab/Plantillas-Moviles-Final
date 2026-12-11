import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product.dart';

class Service {
  static String URL_BASE = "https://fakestoreapi.com/products";

  static Future<List<Product>> getProducts() async {

    final response = await http.get(Uri.parse(URL_BASE));

    if(response.statusCode == 200){
      final List list = json.decode(response.body);
      return list.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Error de conexion");
    }

  }

}
