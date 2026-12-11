import 'dart:convert';
import 'package:http/http.dart' as http;
import 'User.dart';

class Service {
  static String URL_BASE = "https://jsonplaceholder.typicode.com/users";

  static Future<User> queryUser(String id) async {
    final response = await http.get(Uri.parse("$URL_BASE/$id"));
    if (response.statusCode == 200) {
      return User.fromJson(json.decode(response.body));
    }
    throw Exception("Error en conexion (${response.statusCode})");
  }
}
