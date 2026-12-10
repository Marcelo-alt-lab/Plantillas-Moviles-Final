import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Recipe.dart';

class Service {
  static String ULR_BASE = "https://dummyjson.com/recipes";

  static Future<Recipe> queryRecipe(int id) async {
    final response = await http.get(Uri.parse("$ULR_BASE/$id"));

    if(response.statusCode == 200) {
      return Recipe.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error de Conexion");
    }

  }

}
