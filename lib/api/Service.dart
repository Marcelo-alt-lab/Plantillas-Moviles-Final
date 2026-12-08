import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Cocktail.dart';

class Service {
  static String URL_BASE =
      "https://www.thecocktaildb.com/api/json/v1/1/search.php?s=";

  static Future<List<Cocktail>> queryCocktail(String name) async {
    final response = await http.get(Uri.parse("$URL_BASE$name"));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['drinks'] ?? [];
      return list.map((e) => Cocktail.fromJson(e)).toList();
    }
    throw Exception("Error de Conexión");
  }
}
