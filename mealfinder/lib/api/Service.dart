import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Meal.dart';

class Service {
  static String URL_BASE = "https://www.themealdb.com/api/json/v1/1/search.php?s";

  static Future<List<Meal>> searchMeal(String query) async {

    final response = await http.get(Uri.parse("$URL_BASE=$query"));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List list = decoded is List ? decoded : (decoded['meals'] ?? []);
      return list.map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception("Error de conexion");
    }

  }
}
